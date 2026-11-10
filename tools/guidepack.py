#!/usr/bin/env python3
"""Formato comprimido de las guías de Tempo Suite ("TSZ1").

El cuerpo de cada guía (desde el primer "step") se guarda comprimido con un LZ77 sencillo que
solo usa caracteres imprimibles, para que vaya dentro de una cadena larga de Lua sin escapes:

  - el texto normal va tal cual (las guías no usan "^" ni "$");
  - "^" L B1 B2      copia L+5 bytes (5..91) que empiezan B bytes antes del final de la ventana;
  - "$" L1 L2 B1 B2  igual, con longitud de dos cifras (5..7573).

L y B son cifras en base 87 (ALPHA: imprimibles menos "^", "$", "]" y las letras r/x, para que
al juntarse con el texto no formen palabras sueltas). La ventana son los últimos 7569 bytes ya "volcados": el
descompresor junta las piezas en bloques de 512 bytes y solo copia de bloques ya cerrados, así no
tiene que recomponer la cadena entera a cada paso. Guides/Pack.lua es el descompresor del addon
y hace exactamente lo mismo que unpack() de aquí.

Uso como herramienta:
  python3 tools/guidepack.py pack      reescribe Guides/Content/*/*/*.lua comprimidas
  python3 tools/guidepack.py unpack    las devuelve a texto normal (para revisarlas o editarlas)
  python3 tools/guidepack.py check     comprueba que todas se descomprimen igual
"""
import glob
import os
import re
import sys

ALPHA = bytes(c for c in range(33, 127) if c not in b"^$]rRxX")
BASE = len(ALPHA)            # 87
IDX = {c: i for i, c in enumerate(ALPHA)}
MIN = 5
MAXLEN_SHORT = MIN + BASE - 1          # 91
MAXLEN_LONG = MIN + BASE * BASE - 1    # 7573
WINDOW = BASE * BASE                   # 7569
BLOCK = 512
ESC_SHORT, ESC_LONG = ord("^"), ord("$")
CHAIN = 48                             # candidatos por posición (más = algo mejor y más lento)

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CONTENT = os.path.join(ROOT, "Guides", "Content")


def _digits(n, width):
    out = []
    for _ in range(width):
        out.append(ALPHA[n % BASE])
        n //= BASE
    return bytes(reversed(out))


def pack(data: bytes) -> bytes:
    if b"^" in data or b"$" in data:
        raise ValueError("el texto tiene ^ o $ (reservados para el formato comprimido)")
    n = len(data)
    out = bytearray()
    heads = {}                 # prefijo de 5 bytes -> posiciones (la última al final)
    flushed = 0                # bytes ya volcados a la ventana
    blen = 0                   # bytes en el bloque abierto
    lit_start = 0
    i = 0

    def insert(pos):
        if pos + MIN <= n:
            key = data[pos:pos + MIN]
            lst = heads.get(key)
            if lst is None:
                heads[key] = [pos]
            else:
                lst.append(pos)
                if len(lst) > CHAIN * 4:
                    del lst[:len(lst) - CHAIN]

    while i < n:
        # la ventana que verá el descompresor si aquí empieza una copia:
        # primero se vuelca el texto normal pendiente (y se cierra el bloque si llega a 512)
        lit_len = i - lit_start
        fl = i if (lit_len > 0 and blen + lit_len >= BLOCK) else flushed
        best_len, best_src = 0, 0
        if i + MIN <= n:
            lst = heads.get(data[i:i + MIN])
            if lst:
                lo = fl - WINDOW
                for src in reversed(lst[-CHAIN:]):
                    if src < lo:
                        break
                    if src + MIN > fl:
                        continue
                    limit = min(fl - src, n - i, MAXLEN_LONG)
                    if limit <= best_len:
                        continue
                    k = MIN
                    # comparar a trozos y luego afinar
                    while k + 16 <= limit and data[src + k:src + k + 16] == data[i + k:i + k + 16]:
                        k += 16
                    while k < limit and data[src + k] == data[i + k]:
                        k += 1
                    if k > best_len:
                        best_len, best_src = k, src
                        if k == limit:
                            break
        if best_len >= MIN:
            if lit_len > 0:
                out += data[lit_start:i]
                blen += lit_len
                if blen >= BLOCK:
                    flushed, blen = i, 0
            back = flushed - best_src
            assert flushed == fl and 1 <= back <= WINDOW and back >= best_len
            if best_len <= MAXLEN_SHORT:
                out.append(ESC_SHORT)
                out += _digits(best_len - MIN, 1)
            else:
                out.append(ESC_LONG)
                out += _digits(best_len - MIN, 2)
            out += _digits(back - 1, 2)
            for p in range(i, i + best_len):
                insert(p)
            i += best_len
            blen += best_len
            if blen >= BLOCK:
                flushed, blen = i, 0
            lit_start = i
        else:
            insert(i)
            i += 1
    if lit_start < n:
        out += data[lit_start:n]
    return bytes(out)


def unpack(s: bytes) -> bytes:
    out = []
    blk, blen = [], 0
    win = b""
    pos, n = 0, len(s)
    rx = re.compile(rb"[\^$]")

    def push(piece):
        nonlocal blen, win
        blk.append(piece)
        out.append(piece)
        blen += len(piece)
        if blen >= BLOCK:
            win = (win + b"".join(blk))[-WINDOW:]
            blk.clear()
            blen = 0

    while pos < n:
        m = rx.search(s, pos)
        e = m.start() if m else n
        if e > pos:
            push(s[pos:e])
        if not m:
            break
        if s[e] == ESC_SHORT:
            length = IDX[s[e + 1]] + MIN
            b1, b2 = s[e + 2], s[e + 3]
            pos = e + 4
        else:
            length = IDX[s[e + 1]] * BASE + IDX[s[e + 2]] + MIN
            b1, b2 = s[e + 3], s[e + 4]
            pos = e + 5
        back = IDX[b1] * BASE + IDX[b2] + 1
        wl = len(win)
        push(win[wl - back:wl - back + length])
    return b"".join(out)


# ---------------------------------------------------------------------------
# Archivos de guía: TS.Guide:Register([[texto]])  <->  TS.Guide:Add([[cabecera]], [[comprimido]])
# ---------------------------------------------------------------------------
PLAIN_RX = re.compile(rb"TS\.Guide:Register\(\[\[(.*?)\]\]\)", re.S)
PACKED_RX = re.compile(rb"TS\.Guide:Add\(\[=\[\n(.*?)\]=\], \[=\[\n(.*?)\]=\]\)", re.S)
STEP_RX = re.compile(rb"^\s*step(\s|<|$)")


def split_header(text: bytes):
    """Cabecera = líneas antes del primer "step" (como Guide.lua ParseHeader)."""
    pos = 0
    for line in text.split(b"\n"):
        if STEP_RX.match(line):
            return text[:pos], text[pos:]
        pos += len(line) + 1
    return text, b""


def pack_file(src: bytes) -> bytes:
    def repl(m):
        head, body = split_header(m.group(1))
        packed = pack(body)
        for chunk in (head, packed):
            if b"]=]" in chunk:
                raise ValueError("']=]' dentro de una guía")
        return b"TS.Guide:Add([=[\n" + head + b"]=], [=[\n" + packed + b"]=])"
    return PLAIN_RX.sub(repl, src)


def unpack_file(src: bytes) -> bytes:
    def repl(m):
        return b"TS.Guide:Register([[" + m.group(1) + unpack(m.group(2)) + b"]])"
    return PACKED_RX.sub(repl, src)


def guide_files():
    return sorted(glob.glob(os.path.join(CONTENT, "*", "*", "*.lua")))


def main():
    cmd = sys.argv[1] if len(sys.argv) > 1 else ""
    if cmd not in ("pack", "unpack", "check"):
        raise SystemExit(__doc__)
    before = after = 0
    for path in guide_files():
        with open(path, "rb") as f:
            src = f.read()
        before += len(src)
        if cmd == "pack":
            dst = pack_file(src)
            if unpack_file(dst) != src:
                raise SystemExit("la ida y vuelta no coincide en " + path)
        elif cmd == "unpack":
            dst = unpack_file(src)
        else:
            dst = src
            if PLAIN_RX.search(src):
                raise SystemExit("sin comprimir: " + path)
            for m in PACKED_RX.finditer(src):
                body = unpack(m.group(2))
                if pack(body) != m.group(2):
                    raise SystemExit("no se recomprime igual: " + path)
        after += len(dst)
        if dst != src:
            with open(path, "wb") as f:
                f.write(dst)
    print(f"{cmd}: {len(guide_files())} archivos, {before / 1048576:.1f} MB -> {after / 1048576:.1f} MB")


if __name__ == "__main__":
    main()
