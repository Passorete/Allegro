-- GearAdvisor - Core/Character.lua
-- Detección de clase, raza, especialización y construcción del "contexto"
-- (pesos finales, topes y estado actual del personaje) para puntuar objetos.
local _, TS = ...; local ns = TS.GA
local API = ns.API

local contextCache = {}

function ns:InvalidateContext()
	ns.Wipe(contextCache)
	ns:Fire("CONTEXT_CHANGED")
end

function ns.PlayerClass()
	local _, classFile, classID = UnitClass("player")
	return classFile, classID
end

function ns.PlayerRace()
	local _, raceFile = UnitRace("player")
	return raceFile
end

function ns.PlayerLevel()
	return UnitLevel("player") or 1
end

function ns.SpecKeyFromID(id, classFile)
	if not id then return nil end
	local list = ns.CLASS_SPECS[ns.FLAVOR] and ns.CLASS_SPECS[ns.FLAVOR][classFile]
	if not list then return nil end
	for _, key in ipairs(list) do
		local def = ns.SPECS[key]
		if def and def.id == id then return key end
	end
	return nil
end

-- Para especializaciones nuevas cuyo ID aún no conocemos (futuros parches)
function ns.GuessSpec(classFile, role, primaryStat)
	local list = ns.CLASS_SPECS[ns.FLAVOR] and ns.CLASS_SPECS[ns.FLAVOR][classFile]
	if not list then return nil end
	local primaryMap = { [1] = "STR", [2] = "AGI", [4] = "INT" }
	local p = primaryMap[primaryStat or 0]
	for _, key in ipairs(list) do
		local def = ns.SPECS[key]
		if def.role == role and (not p or def.primary == p) then return key end
	end
	for _, key in ipairs(list) do
		if ns.SPECS[key].role == role then return key end
	end
	return list[1]
end

-- Puntos gastados en una pestaña de talentos.
-- Método oficial (Blizzard_InspectUI/TalentFrameBase en Classic Era 1.15.9 y Forever 1.60.1):
--   specId, name, description, icon, role, primaryStat, pointsSpent = C_SpecializationInfo.GetSpecializationInfo(i, isInspect, isPet, target, sex, group)
-- GetTalentTabInfo solo existe como envoltorio "obsoleto" (no se carga en Forever ni sin el CVar loadDeprecationFallbacks).
function ns.GetTalentTabPoints(tab)
	-- Forever: árbol moderno (C_Traits), un grupo por pestaña clásica
	local Tal = ns.Talents
	if Tal and Tal.ReadTraits and not Tal.reader then
		local tree = Tal:ReadTraits()
		if tree and tree[tab] then return tree[tab].spent or 0 end
	end
	local CSI = _G.C_SpecializationInfo
	if CSI and CSI.GetSpecializationInfo then
		local group = API.GetActiveSpecGroup and ns.Safe(API.GetActiveSpecGroup) or nil
		local r = { ns.Safe(CSI.GetSpecializationInfo, tab, false, false, nil, nil, group) }
		if type(r[7]) == "number" then return r[7] end
	end
	if API.GetSpecializationInfo then
		local group = API.GetActiveSpecGroup and ns.Safe(API.GetActiveSpecGroup) or nil
		local r = { ns.Safe(API.GetSpecializationInfo, tab, false, false, nil, nil, group) }
		local points = r[7]
		if type(points) == "number" then return points end
	end
	if GetTalentTabInfo then
		local a, b, c, _, e = ns.Safe(GetTalentTabInfo, tab)
		if type(a) == "number" and type(b) == "string" then
			return tonumber(e) or 0 -- envoltorio moderno: id, nombre, descripción, icono, puntos...
		end
		return tonumber(c) or 0 -- firma antigua: nombre, icono, puntos...
	end
	return 0
end

local function numTalentTabs()
	local _, _, classID = UnitClass("player")
	local n = classID and API.GetNumSpecializationsForClassID and ns.Safe(API.GetNumSpecializationsForClassID, classID)
	if type(n) == "number" and n > 0 then return n end
	n = GetNumTalentTabs and ns.Safe(GetNumTalentTabs)
	if type(n) == "number" and n > 0 then return n end
	return 3
end

local function inBearForm()
	if not GetShapeshiftFormID then return false end
	local id = ns.Safe(GetShapeshiftFormID)
	return id == 5 or id == 8
end

-- Ajusta la especialización clásica según el rol (druida feral, CdlM en WotLK)
local function adjustForRole(key, classFile)
	local role = ns.charDB and ns.charDB.roleOverride or "AUTO"
	if key == "DRUID_FERAL" then
		if role == "TANK" or (role == "AUTO" and inBearForm()) then return "DRUID_GUARDIAN" end
	elseif classFile == "DEATHKNIGHT" and role == "TANK" then
		return "DEATHKNIGHT_BLOOD"
	elseif key == "DEATHKNIGHT_BLOOD" and role == "DAMAGER" then
		return "DEATHKNIGHT_FROST"
	end
	return key
end

-- Devuelve: clave de especialización, origen ("manual", "api", "talents", "default")
function ns:DetectSpec()
	local classFile = ns.PlayerClass()
	local list = ns.CLASS_SPECS[ns.FLAVOR] and ns.CLASS_SPECS[ns.FLAVOR][classFile]
	local over = ns.charDB and ns.charDB.specOverride
	if over and over ~= "AUTO" and ns.SPECS[over] then
		for _, k in ipairs(list or {}) do
			if k == over then return over, "manual" end
		end
	end

	if ns.AtLeast("MISTS") then
		if not ns.dynamicSpecsDone then ns.dynamicSpecsDone = true; ns.Safe(ns.RegisterDynamicSpecs, ns) end
		local idx = API.GetSpecialization and ns.Safe(API.GetSpecialization)
		if idx and idx > 0 and API.GetSpecializationInfo then
			local id, name, _, icon, role, primaryStat = ns.Safe(API.GetSpecializationInfo, idx)
			local key = ns.SpecKeyFromID(id, classFile)
			if key then
				if ns.charDB then ns.charDB.lastSpec = key end
				return key, "api", name, icon
			end
			if role then
				key = ns.GuessSpec(classFile, role, primaryStat)
				if key then return key, "guess", name, icon end
			end
		end
	else
		-- Árbol con más puntos; si no hay puntos, el árbol "principal" (Cata lo elige a nivel 10)
		local best, bestPts = nil, 0
		for i = 1, numTalentTabs() do
			local pts = ns.GetTalentTabPoints(i)
			if pts > bestPts then best, bestPts = i, pts end
		end
		local tab = best
		local last = not tab and ns.charDB and ns.charDB.lastSpec
		if last and ns.SPECS[last] then
			-- sin puntos a la vista (al entrar tardan en cargarse): la última que se vio
			for _, k in ipairs(list or {}) do
				if k == last then return adjustForRole(last, classFile), "talents" end
			end
		end
		if not tab then
			local primary = API.GetSpecialization and ns.Safe(API.GetSpecialization)
			if not primary and GetPrimaryTalentTree then primary = ns.Safe(GetPrimaryTalentTree) end
			if type(primary) == "number" and primary > 0 then tab = primary end
		end
		local map = ns.CLASSIC_TAB_TO_SPEC[classFile]
		if tab and map and map[tab] then
			-- se guarda: al entrar, los talentos pueden tardar en cargarse
			if ns.charDB and best then ns.charDB.lastSpec = map[tab] end
			return adjustForRole(map[tab], classFile), "talents"
		end
	end
	return adjustForRole(ns.DEFAULT_SPEC[classFile] or (list and list[1]), classFile), "default"
end

-- Nivel de armadura que debería llevar la clase a un nivel dado
function ns.ExpectedArmor(classFile, level)
	local t = ns.CLASS_ARMOR[classFile]
	if not t then return nil end
	if ns.FLAVOR == "RETAIL" then return t[2] end
	if (level or 1) >= 40 then return t[2] end
	return t[1]
end

-- ¿Penaliza el juego llevar otro tipo de armadura? (Especialización en armadura)
function ns.HasArmorSpecialization(level)
	if ns.FLAVOR == "RETAIL" then return true end
	if ns.FLAVOR == "CATA" or ns.FLAVOR == "MISTS" then return (level or 1) >= 50 end
	return false
end

function ns.CanDualWield(def, classFile)
	if def.weapon == "DW" or def.weapon == "DW2H" then return true end
	if classFile == "ROGUE" or classFile == "DEMONHUNTER" then return true end
	if not ns.AtLeast("MISTS") then
		if classFile == "WARRIOR" or classFile == "HUNTER" or classFile == "DEATHKNIGHT" then return true end
	end
	if classFile == "MONK" and def.role ~= "HEALER" then return true end
	return false
end

---------------------------------------------------------------------------
-- Valores actuales del personaje para los topes.
-- Fórmulas y constantes tomadas del código oficial de la hoja de personaje de
-- cada versión (Blizzard_CharacterFrame / Camelot PaperDollFrameStats, nov 2026):
--   golpe   = GetCombatRatingBonus(CR_HIT_*) + GetHitModifier()/GetSpellHitModifier()
--   pericia = GetExpertisePercent()  (reduce la esquiva del enemigo)
--   defensa = UnitDefenseSkill (Forever) / UnitDefense (Classic): base + modificador
---------------------------------------------------------------------------
-- Índice necesario para 1 % al nivel máximo (respaldo si el personaje aún no tiene ese índice)
local RATING_PER_PCT = {
	TBC = { melee = 15.77, ranged = 15.77, spell = 12.62, exp = 15.77 },
	WRATH = { melee = 32.79, ranged = 32.79, spell = 26.23, exp = 32.79 },
	CATA = { melee = 120.11, ranged = 120.11, spell = 102.45, exp = 120.11 },
	MISTS = { melee = 340, ranged = 340, spell = 340, exp = 340 },
}

-- Número seguro: en Midnight algunos valores de combate son "secretos" y no se pueden operar
local function num(v)
	if v == nil or ns.IsSecret(v) then return 0 end
	return tonumber(v) or 0
end

local function hitModifier(kind)
	local fn
	if kind == "spell" then fn = GetSpellHitModifier
	elseif kind == "ranged" then fn = GetRangedHitModifier or GetHitModifier
	else fn = GetHitModifier end
	local v = fn and num(ns.Safe(fn)) or 0
	if v < 0 or v > 40 then v = 0 end
	return v
end

local function sumEquipped(stat)
	local total = 0
	for slot = 1, 19 do
		if slot ~= 4 and slot ~= 19 then
			local data = ns:GetEquipped(slot)
			if data and data.stats[stat] then total = total + data.stats[stat] end
		end
	end
	return total
end

-- Índice por 1 % de un índice de combate: primero lo que dice el propio juego
local function ratingPerPct(cr, kind)
	local rating, bonus = API.CombatRating(cr), API.CombatRatingBonus(cr)
	if kind == "exp" and ns.FLAVOR ~= "MISTS" then bonus = bonus * 0.25 end -- TBC-Cata: puntos de pericia
	if rating > 0 and bonus > 0 then return rating / bonus end
	if API.RatingBonusForValue then
		local b = num(ns.Safe(API.RatingBonusForValue, cr, 1000))
		if kind == "exp" and ns.FLAVOR ~= "MISTS" then b = b * 0.25 end
		if b > 0 then return 1000 / b end
	end
	local t = RATING_PER_PCT[ns.FLAVOR]
	return t and t[kind] or 1
end

-- Tope de golpe cuerpo a cuerpo de Classic Era / Forever según la habilidad con el arma
-- (defensa del jefe = (nivel+3)*5; 0,2 %/punto si la diferencia > 10, si no 0,1 %/punto;
-- en Classic Era se ignora además el primer 1 % de golpe si la diferencia es > 10)
local function vanillaMeleeCap(skill, level, suppression)
	if not skill or skill <= 0 then return nil end
	local diff = (level + 3) * 5 - skill
	if diff <= 0 then return 5 end
	if diff > 10 then return 5 + diff * 0.2 + (suppression and 1 or 0) end
	return 5 + diff * 0.1
end

-- Topes mientras subes de nivel (Classic Era y Forever), en %, contra monstruos de tu nivel
local LEVELING_CAP = { melee = 5, ranged = 5, spell = 4, exp = 5, expParry = 10 }

local function overcapFor(ctx, kind)
	if kind == "melee" then
		-- En doble empuñadura los golpes blancos siguen fallando por encima del tope de habilidades
		local oh = ns:GetEquipped(17)
		if ctx.def.cap == "melee" and oh and oh.isWeapon then return 0.5 end
		return 0.05
	elseif kind == "spell" then
		return 0.02
	elseif kind == "exp" then
		return ctx.def.role == "TANK" and 0.5 or 0.03 -- tanques: siguen quitando paradas
	elseif kind == "def" then
		return 0.35 -- más allá de la inmunidad a críticos la defensa sigue dando evasión
	end
	return 0.05
end

local function buildCaps(ctx)
	local caps = {}
	local flavorCaps = ns.CAPS[ns.FLAVOR]
	local def = ctx.def
	if not flavorCaps or not def.cap then return caps end
	-- (4.8) Subiendo en Classic Era / Forever: topes contra monstruos de tu nivel (5 % de golpe cuerpo a
	-- cuerpo y a distancia, 4 % con hechizos; 5 % de esquivas y otro 5 % de paradas, porque en solitario
	-- atacas de frente). En las demás versiones, solo al nivel máximo.
	local leveling = not ctx.isMax
	if leveling and not ns.IsVanillaLike() then return caps end
	local racialHit = (ctx.racial and ctx.racial.hitPct) or 0
	local level = ctx.level or 60
	local hitLike = ns.HitLikeStats(ctx)

	local function addHit(kind)
		local c = flavorCaps[kind] or flavorCaps.melee
		if not c then return end
		local cr = (kind == "spell" and ns.CR.HIT_SPELL) or (kind == "ranged" and ns.CR.HIT_RANGED) or ns.CR.HIT_MELEE
		local entry = { stat = c.stat, note = c.note, kind = kind, overcap = overcapFor(ctx, kind) }
		local apiPct = API.CombatRatingBonus(cr) + hitModifier(kind)
		local capPct = c.pct
		if leveling then
			capPct = LEVELING_CAP[kind] or LEVELING_CAP.melee
			entry.note = string.format(ns.L.CAP_LEVELING, ns.Fmt(capPct, 0))
		elseif kind ~= "spell" and (ns.FLAVOR == "VANILLA" or ns.FLAVOR == "FOREVER") then
			local skill = API.GetWeaponSkill(kind == "ranged" and 18 or 16)
			local dyn = vanillaMeleeCap(skill, level, ns.FLAVOR == "VANILLA")
			if dyn then
				capPct = dyn
				entry.note = string.format(ns.L.CAP_FROM_SKILL, ns.Fmt(dyn, 1), skill)
			end
		end
		if c.unit == "pct" then
			entry.perPct = 1
			entry.cap = capPct
			-- Las raciales pasivas (Draenei, Enano en Forever) ya vienen dentro de GetHitModifier
			entry.have = apiPct > 0 and apiPct or (sumEquipped(c.stat) + racialHit)
			-- Doble empuñadura: los golpes blancos fallan un 19 % más, así que el golpe
			-- conserva la mitad de su valor hasta tope + 19 % (27 % en Forever) y casi nada después
			if kind == "melee" then
				local oh = ns:GetEquipped(17)
				if oh and oh.isWeapon then
					entry.cap2 = entry.cap + 19
					entry.note = (entry.note or "") .. " " .. ns.L.CAP_DW_WHITE
				end
			end
		else
			local per = ratingPerPct(cr, kind)
			entry.perPct = per
			entry.cap = capPct * per
			if apiPct > 0 then
				entry.have = apiPct * per
			else
				entry.have = sumEquipped(c.stat) + racialHit * per
			end
		end
		-- Lanzadores de Cata/MoP: el espíritu (y la pericia en MoP) también cuentan como golpe
		if kind == "spell" then
			entry.pool = {}
			for s in pairs(hitLike) do
				if s ~= c.stat and (ctx.weights[s] or 0) > 0 and (s == "SPI" or s == "EXP") then entry.pool[#entry.pool + 1] = s end
			end
		end
		entry.displayCap, entry.displayHave = capPct, entry.have / entry.perPct
		entry.unitText = "%"
		caps[#caps + 1] = entry
	end

	if def.cap == "melee" or def.cap == "tank" then addHit("melee")
	elseif def.cap == "ranged" then addHit("ranged")
	elseif def.cap == "spell" then addHit("spell") end

	-- Pericia: tope de esquiva (y de parada para tanques), en %
	local ce = flavorCaps.exp
	if ce and (def.cap == "melee" or def.cap == "tank" or (def.cap == "ranged" and ns.FLAVOR == "MISTS")) then
		local entry = { stat = ce.stat, note = ce.note, kind = "exp", overcap = overcapFor(ctx, "exp") }
		local havePct
		if GetExpertisePercent then havePct = num(ns.Safe(GetExpertisePercent)) end
		if (not havePct or havePct == 0) and API.GetExpertise then
			local e = num(ns.Safe(API.GetExpertise))
			if ns.FLAVOR == "MISTS" or ns.FLAVOR == "FOREVER" then havePct = e else havePct = e * 0.25 end
		end
		local capPct = ce.pct or 6.5
		if leveling then
			capPct = LEVELING_CAP.exp
			entry.note = string.format(ns.L.CAP_LEVELING_EXP, ns.Fmt(capPct, 0), ns.Fmt(LEVELING_CAP.expParry, 0))
		end
		local per = (ce.unit == "pct") and 1 or ratingPerPct(ns.CR.EXPERTISE, "exp")
		entry.perPct = per
		entry.cap = capPct * per
		entry.have = (havePct and havePct > 0) and (havePct * per) or (sumEquipped(ce.stat) + 0)
		if leveling then
			entry.cap2 = LEVELING_CAP.expParry * per -- las paradas, a medio valor
			entry.overcap = 0.5
		elseif def.role == "TANK" and ce.parryPct then
			entry.cap2 = ce.parryPct * per
		end
		entry.displayCap, entry.displayHave, entry.unitText = capPct, entry.have / per, "%"
		caps[#caps + 1] = entry
	end

	-- Defensa (tanques en Classic Era / Forever / TBC / WotLK): inmunidad a críticos.
	-- En Forever también cuenta para el oso (Icy Veins: 440 de defensa).
	local cd = flavorCaps.def
	if cd and not leveling and def.role == "TANK" and (def.key ~= "DRUID_GUARDIAN" or ns.FLAVOR == "FOREVER") then
		local rps = cd.ratingPerSkill or 1
		local maxSkill = level * 5
		local base, mod = 0, 0
		if API.UnitDefense then base, mod = ns.Safe(API.UnitDefense, "player") end
		base, mod = num(base), num(mod)
		local bonusSkill
		if base > 0 then bonusSkill = math.max(0, base + mod - maxSkill) else bonusSkill = sumEquipped("DEF") / rps end
		caps[#caps + 1] = {
			stat = "DEF", note = cd.note, kind = "def", overcap = overcapFor(ctx, "def"),
			cap = math.max(0, cd.skill - maxSkill) * rps,
			have = bonusSkill * rps,
			displayCap = cd.skill, displayHave = maxSkill + bonusSkill, unitText = "",
		}
	end
	return caps
end

-- Rendimientos decrecientes de Retail medidos con la propia API del juego:
-- eficiencia = (bonus de los próximos puntos de índice) / (bonus de esos puntos sin DR)
local DR_RATINGS = { CRIT = "CRIT_MELEE", HASTE = "HASTE_MELEE", MASTERY = "MASTERY", VERS = "VERSATILITY" }
local lastDR -- último cálculo fuera de combate (en combate los índices pueden ser secretos)
local function retailDR(ctx)
	if ns.FLAVOR ~= "RETAIL" or not ctx.isCurrentLevel or not API.RatingBonusForValue then return nil end
	if API.InCombat() and lastDR then return lastDR end
	local eff = {}
	for stat, crName in pairs(DR_RATINGS) do
		local cr = ns.CR[crName]
		local r = API.CombatRating(cr)
		if r > 0 then
			local d = math.max(40, r * 0.05)
			local now = num(ns.Safe(API.RatingBonusForValue, cr, r))
			local nxt = num(ns.Safe(API.RatingBonusForValue, cr, r + d))
			local lin = num(ns.Safe(API.RatingBonusForValue, cr, d))
			if lin > 0 and nxt >= now then
				eff[stat] = ns.Clamp((nxt - now) / lin, 0.3, 1)
			end
		end
	end
	if next(eff) == nil and lastDR then return lastDR end
	lastDR = eff
	return eff
end
ns._retailDR = retailDR

---------------------------------------------------------------------------
-- Contexto de puntuación
---------------------------------------------------------------------------
local LEVELING_HIT = { "HIT", "SPELLHIT", "HITPCT", "SPELLHITPCT", "EXP", "EXPPCT" }
local LEVELING_HIT_MUL = 0.8                    -- golpe y pericia al subir (Classic Era / Forever, con tope)
local RESIST_STATS = { "FIRERES", "FROSTRES", "NATURERES", "SHADOWRES", "ARCANERES", "HOLYRES" }
local RESIST_PER_STA, RESIST_PER_STA_MAX = 0.09, 0.04 -- valor de 1 punto de resistencia en Aguante
local TANK_BLEND_FROM, TANK_BLEND_SPAN = 15, 35 -- mezcla del perfil de subida de los tanques
local LEVELING_PCT = { "CRITPCT", "HITPCT", "EXPPCT", "HASTEPCT", "SPELLCRITPCT", "SPELLHITPCT", "WEAPONSKILL" }
local AGI_PER_CRIT = { WARRIOR = 20, PALADIN = 20, SHAMAN = 20, DRUID = 20, ROGUE = 29, HUNTER = 53 }
-- Intelecto extra al subir (fracción del peso principal): el cazador vive del maná de sus disparos,
-- el paladín de sus sellos y sentencias; el chamán de mejora ya lo valora mucho al 60
local MANA_HYBRID = { HUNTER = 0.25, PALADIN = 0.2, SHAMAN = 0.08 }

-- Agilidad por cada 1 % de crítico de tu personaje, según el juego (nil si no lo dice o el dato no es creíble)
local function MeasuredAgiPerCrit()
	local fn = _G.GetCritChanceFromAgility
	if type(fn) ~= "function" or type(_G.UnitStat) ~= "function" then return nil end
	local _, agi = ns.Safe(_G.UnitStat, "player", 2)
	local crit = num(ns.Safe(fn, "player"))
	agi = num(agi)
	if agi < 30 or crit <= 0.1 then return nil end
	local r = agi / crit
	if r < 2 or r > 60 then return nil end
	return r
end
ns.MeasuredAgiPerCrit = MeasuredAgiPerCrit

local function refWeight(w, def)
	return w[def.primary] or w.AP or w.SP or w.HEAL or w.STR or w.AGI or w.INT or 1
end

function ns:GetContext(specKey, level)
	local classFile = ns.PlayerClass()
	local raceFile = ns.PlayerRace()
	local realLevel = ns.PlayerLevel()
	local detected, detectedSource = ns:DetectSpec()
	local specSource = specKey and (specKey == detected and detectedSource or "manual") or detectedSource
	specKey = specKey or detected
	level = level or realLevel
	local cacheKey = tostring(specKey) .. ":" .. tostring(level)
	if contextCache[cacheKey] then return contextCache[cacheKey] end

	local def = ns.GetSpecDef(specKey)
	if not def then return nil end
	local maxLevel = API.GetMaxLevel()
	local ctx = {
		specKey = specKey, def = def, classFile = classFile, raceFile = raceFile,
		level = level, maxLevel = maxLevel, isMax = level >= maxLevel,
		isCurrentLevel = (level == realLevel), flavor = ns.FLAVOR, specSource = specSource,
	}

	-- Pesos: personalizados (importados) o los de la guía
	local custom = ns.db and ns.db.useCustom ~= false and ns.db.customWeights
		and ns.db.customWeights[ns.FLAVOR] and ns.db.customWeights[ns.FLAVOR][specKey]
	local w = custom and ns.CopyTable(custom) or ns.GetBaseWeights(specKey) or { [def.primary] = 1 }
	ctx.customWeights = custom and true or false

	-- Algunas especializaciones juegan distinto al subir de nivel (tanque que sube como DPS)
	local lev = not ctx.isMax and not custom and ns.LEVELING_WEIGHTS and ns.LEVELING_WEIGHTS[ns.FLAVOR]
	if lev and lev[specKey] then
		w = ns.CopyTable(lev[specKey])
		ctx.levelingWeights = true
		-- (4.8.2) Tanques: el perfil de subida (pegar en solitario) se mezcla con el de tanque del nivel
		-- máximo según subes, porque quien sube con talentos de protección tanquea mazmorras: 14 % a
		-- nivel 20, 43 % a nivel 30 (la Fuerza aún delante del Aguante, como dicen las guías de subida),
		-- 71 % a nivel 40 y todo desde el 50.
		local maxW = def.role == "TANK" and ns.GetBaseWeights(specKey)
		local t = math.max(0, math.min(1, (level - TANK_BLEND_FROM) / TANK_BLEND_SPAN))
		if maxW and t > 0 then
			local scale = (w.STA or 1) / (maxW.STA or 1) -- misma escala: el Aguante manda en los dos
			local mixed = {}
			for k, v in pairs(w) do mixed[k] = (1 - t) * v end
			for k, v in pairs(maxW) do mixed[k] = (mixed[k] or 0) + t * v * scale end
			-- La armadura no se mezcla: su valor depende del nivel de quien te pega (reducción =
			-- A / (A + 400 + 85 × nivel)); el de subida sale de esa fórmula (~0,04 de Aguante por punto
			-- entre los niveles 30 y 59) y el del 60 está calculado contra jefes de nivel 63.
			mixed.ARMOR = w.ARMOR
			w = mixed
			ctx.tankBlend = t
		end
	end

	-- Subiendo de nivel: el golpe importa menos, el aguante y el espíritu más
	if not ctx.isMax and not custom then
		local ref = refWeight(w, def)
		-- Lanzadores y sanadores: la referencia es su poder con hechizos o de sanación, no el Intelecto
		-- (con el Intelecto los añadidos de subida salían casi a cero)
		if def.primary == "INT" then ref = math.max(ref, w.SP or 0, w.HEAL or 0) end
		-- (4.4) Classic Era y Forever: crítico, golpe, pericia, celeridad y habilidad con armas se miden en %,
		-- y lo que vale un 1 % crece con tu daño total (arma, rango de los hechizos, poder). Sus pesos son los
		-- del nivel máximo: a nivel 30 un 1 % de crítico vale unas tres veces menos poder que al 60. Se
		-- escalan con el nivel, y la Agilidad pierde la parte de crítico que daba (20 de Agilidad = 1 % de
		-- crítico; 29 el pícaro y 53 el cazador). Los perfiles de subida de los tanques ya lo traen.
		if ns.IsVanillaLike() and not (ctx.levelingWeights and def.role == "TANK") then
			local f = math.max(0.3, math.min(1, (level / maxLevel) ^ 1.5))
			local critBefore = w.CRITPCT
			for _, st in ipairs(LEVELING_PCT) do
				if w[st] then w[st] = w[st] * f end
			end
			if critBefore and w.AGI and AGI_PER_CRIT[classFile] then
				-- La parte de crítico de la Agilidad: la del 60 se quita y se pone la de tu nivel. Si el
				-- juego dice cuánto crítico te da tu Agilidad, se usa esa conversión (a niveles bajos hace
				-- falta menos Agilidad por cada 1 %); si no, la del 60.
				local per60 = AGI_PER_CRIT[classFile]
				local perNow = ctx.isCurrentLevel and MeasuredAgiPerCrit() or per60
				ctx.agiPerCrit = perNow
				w.AGI = math.max(w.AGI * 0.25, w.AGI - critBefore / per60 + w.CRITPCT / perNow)
			end
			-- El maná manda mientras subes (cuánto aguantas sin parar a beber): más Intelecto
			if def.primary == "INT" then
				w.INT = (w.INT or 0) + 0.15 * ref
			elseif MANA_HYBRID[classFile] and def.role ~= "TANK" then
				w.INT = (w.INT or 0) + MANA_HYBRID[classFile] * ref
			end
		end
		if ns.FLAVOR ~= "RETAIL" then
			-- (4.8) Classic Era / Forever: contra monstruos de tu nivel el tope es bajo (5 % / 4 %) y ya se
			-- aplica (ver buildCaps); hasta él, 1 % de golpe vale casi lo que 1 % de crítico. En las demás
			-- versiones no hay tope mientras subes: se sigue dejando a la mitad.
			local hitMul = ns.IsVanillaLike() and LEVELING_HIT_MUL or 0.5
			for _, s in ipairs(LEVELING_HIT) do
				if w[s] then w[s] = w[s] * hitMul end
			end
			if def.role ~= "TANK" then w.STA = (w.STA or 0) + 0.25 * ref end
			if def.primary == "INT" and not ns.AtLeast("CATA") then
				w.SPI = (w.SPI or 0) + 0.12 * ref
			end
		else
			w.STA = (w.STA or 0.03) * 2
		end
	end

	-- (4.8.2) Resistencias (Classic Era / Forever y versiones con resistencias en los objetos): cada punto quita de
	-- media 0,75 / (5 × nivel del atacante) del daño de su escuela. Con un 10 % del daño recibido de esa escuela y
	-- una vida de ~60 × nivel, un punto vale 0,10 × 0,15 × 60 / 10 = 0,09 de lo que vale 1 de Aguante (no depende
	-- del nivel). Al máximo, contra jefes de nivel 63 y con mucha más vida, ~0,04. Sin peso de Aguante, nada.
	if ns.FLAVOR ~= "RETAIL" and not custom and (w.STA or 0) > 0 then
		local per = (ctx.isMax and RESIST_PER_STA_MAX or RESIST_PER_STA) * w.STA
		for _, k in ipairs(RESIST_STATS) do
			if w[k] == nil then w[k] = per end
		end
	end

	-- Raciales
	ctx.racial = ns.GetRacial(raceFile)
	if ctx.racial and ctx.racial.mods then
		for stat, m in pairs(ctx.racial.mods) do
			if w[stat] then w[stat] = w[stat] * m end
		end
	end
	if ns.FLAVOR == "TBC" and not w.WEAPONSKILL and (w.AP or w.RAP) and def.role ~= "HEALER" then
		w.WEAPONSKILL = 6
	end
	ctx.weights = w

	-- Rendimientos decrecientes reales (Retail): los pesos importados de una simulación ya los incluyen
	if not custom then
		local eff = retailDR(ctx)
		if eff then
			ctx.dr = eff
			for stat, e in pairs(eff) do
				if w[stat] then w[stat] = w[stat] * e end
			end
		end
	end

	-- Fiabilidad de los pesos: importados > guías > provisionales
	if custom then
		ctx.weightSource = "custom"
	elseif ns.FLAVOR == "FOREVER" or ns.FLAVOR_APPROX or def.dynamic then
		ctx.weightSource = "provisional"
	else
		ctx.weightSource = "guide"
	end

	-- Topes (solo al nivel máximo y para el nivel real del personaje)
	ctx.caps = ctx.isCurrentLevel and buildCaps(ctx) or {}
	ctx.capByStat = {}
	for _, c in ipairs(ctx.caps) do ctx.capByStat[c.stat] = c end

	ctx.expectedArmor = ns.ExpectedArmor(classFile, level)
	ctx.armorSpec = ns.HasArmorSpecialization(level)
	ctx.canDW = ns.CanDualWield(def, classFile)

	-- Estadística principal total (penalización de especialización en armadura)
	local statIndex = ({ STR = 1, AGI = 2, STA = 3, INT = 4, SPI = 5 })[def.primary]
	if statIndex and UnitStat and ctx.isCurrentLevel then
		local _, effective = ns.Safe(UnitStat, "player", statIndex)
		if ns.IsSecret(effective) then effective = nil end
		ctx.primaryTotal = tonumber(effective) or 0
	else
		ctx.primaryTotal = 0
	end

	-- Peso de referencia de una gema (versiones con ranuras)
	ctx.topSecondary = 0
	for stat, v in pairs(w) do
		if ns.SECONDARY_STATS[stat] and v > ctx.topSecondary then ctx.topSecondary = v end
	end

	contextCache[cacheKey] = ctx
	return ctx
end

-- Estadísticas que funcionan como "golpe" (se valoran por su tope, no por reparto)
function ns.HitLikeStats(ctx)
	local set = {}
	if not ctx or not ctx.def.cap or ns.FLAVOR == "RETAIL" then return set end
	set.HIT, set.HITPCT, set.SPELLHIT, set.SPELLHITPCT = true, true, true, true
	if ctx.def.cap ~= "spell" then
		set.EXP, set.EXPPCT = true, true
	elseif ns.FLAVOR == "MISTS" then
		set.EXP = true -- en MoP la pericia cuenta como golpe con hechizos
	end
	local w = ctx.weights
	if ctx.def.cap == "spell" and (ns.FLAVOR == "MISTS" or ns.FLAVOR == "CATA") and w.SPI and w.HIT and w.SPI >= 0.8 * w.HIT then
		set.SPI = true -- Sombras/Equilibrio/Elemental convierten espíritu en golpe
	end
	return set
end

-- ¿La especialización es física? (los bonos raciales de armas solo cuentan para ellas)
function ns.IsPhysicalSpec(ctx)
	local p = ctx.def.primary
	return p == "STR" or p == "AGI" or (ctx.weights.AP or 0) > 0 or ctx.def.role == "TANK"
end

-- Especializaciones nuevas que el juego devuelve y aún no están en los datos del addon
-- (p. ej. una futura especialización): se registran con pesos genéricos por rol.
local PRIMARY_BY_INDEX = { [1] = "STR", [2] = "AGI", [4] = "INT" }
function ns:RegisterDynamicSpecs()
	if not ns.AtLeast("MISTS") or not API.GetSpecializationInfo then return end
	local classFile, classID = ns.PlayerClass()
	local list = ns.CLASS_SPECS[ns.FLAVOR] and ns.CLASS_SPECS[ns.FLAVOR][classFile]
	if not list then return end
	local n = (classID and API.GetNumSpecializationsForClassID and ns.Safe(API.GetNumSpecializationsForClassID, classID))
		or (API.GetNumSpecializations and ns.Safe(API.GetNumSpecializations)) or 0
	for i = 1, tonumber(n) or 0 do
		local id, name, _, _, role, primaryStat = ns.Safe(API.GetSpecializationInfo, i)
		if type(id) == "number" and id > 0 and not ns.SpecKeyFromID(id, classFile) then
			local key = "DYN_" .. id
			if not ns.SPECS[key] then
				ns.SPECS[key] = {
					class = classFile, role = role or "DAMAGER", primary = PRIMARY_BY_INDEX[primaryStat or 0] or "STR",
					weapon = "ANY", id = id, slug = string.lower(tostring(name or key)):gsub("%s+", "-"),
					es = name or key, en = name or key, dynamic = true,
				}
				list[#list + 1] = key
			end
		end
	end
end

-- Lista de especializaciones de la clase del jugador en esta versión
function ns:GetClassSpecs()
	local classFile = ns.PlayerClass()
	return (ns.CLASS_SPECS[ns.FLAVOR] and ns.CLASS_SPECS[ns.FLAVOR][classFile]) or {}
end
