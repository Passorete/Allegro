-- Tempo Suite · guía de subida de nivel. Licencia: Guides/Content/LICENSE.txt
local _, TS = ...
if TS.Guide.lang ~= "es" then return end
local faction = UnitFactionGroup("player")
if faction == "Horde" then return end
TS.Guide:Add([=[

#classic
#tbc
<< Alliance Mage
#name 12-18 Costa Oscura Mago AoE
#version 1
#group Alianza Mago
#defaultfor Alliance Mage
#next 18-21 Montañas Crestagrana Mago AoE
]=], [=[
step
#completewith next
.goto Darkshore,36.77,44.28
.vendor >> Puedes comprar comida de nivel 5 extremadamente barata de Laird (vendedor de pescado)
step
>>Sube al piso superior
.goto Darkshore,36.98,44.14
.target Wizbang Cranktoggle
>>Habla con |c#fManiveo Zumbang|r
.accept 983 >>Acepta la misión La caja mecánica 827
step
>>Salta al 1.er piso
.goto Darkshore,37.04,44.13
.home >> Establece tu Piedra de hogar en Auberdine
step
.goto Darkshore,37.32,43.64
.target Barithras Moonshade
>>Habla con |c#fBarithras Sombra Lunar^)#~47^6#nuev^!"Elas setas^6".68,43.38^&!hSentinel Glynda Nal'Shea^.!HCentinela Glynda Nal'Shea^(#~4811^2#nEl cristal rojo^4".8.84,43.41^&!hTharnariun Treetender^.!HTharnariun Espinarbolado^(#~2118^2#nTierras apestadas^4".9.37,43.49^&!hTerenthis^.!HTerenthis^*#~4^5#nexten^"#_de la amenaza^4".6.62,45.5^'"LGwennyth Bly'Leggon^0(WGwennyth Bly'Leggonde^(!|352^3!mVarad^5%`6.34,45.58
.fp^')D >> Consigu^!!Dru^",pvuelo de^-)D^+.,Bear
>> Mata Reptadores a lo largo^#!Fcosta
.^%.+ 983,1^4!86.38,50.88
>> Despoj^!!dcriatura marina
.^%.+ 3524,1^"!8#sticky^1.->> Busca un Oso cardo rabioso. Atrae a uno y usa^!!Usperanz^!'\^(#fen tus bolsas (orbe mor^!,O.^%.+^!*;^6#Y9.01,53.70^!#4irígete a^!-Qproximidades del camp^!2wo fúrbolg^'!+ 98^'"clabel^&%=$","8^/+O47,57.92^'!+^!*;^8#Y61,54.29,150,0^1#P10,44.42^a%8^3"WReadAndy
>> Guarda x5 Carne de zancudo pa^!/Mspués
.collect 5469,5,2178^8#Y66,46.26
.turnin^#7'Entreg^@6w^%-+100^32-^/6i41^7!;^&."^F-Tturnin^%-#Entreg^1,s^;-v^&2868^32-^<,e73,44.06,40,0
>>Corre hacia los Muelles^/!55.7^!1E70^&-wCerellean Whiteclaw^02irellean Zarpablanc^)2<96^37#Un amor etern^#,`^3)=Thundr^!58^"*"trill^#)ude^")[ oscura en el mar^()T1001^&)E^@@(3.70,42.45,60^"2%^""zst^""pm^""i y s^%<@agua en el cruc^5;81.8^!'u33^!"'z clic en^!)`abe^"+ola tortug^%/} bajo el agu^))U4681^9(5^'&8^!*!^""pTrill^#)ude regreso^!-E^%)[^g3m^#%b^##k ^7%P^!!&^97S^I='^#!o^#<K^1!a^/<2^;=E^'<T38 >> ^2-1limpi^'%4infección^?;~^:;D^&-|4^4!d^9:c^/;W^';(5 >> ^K:v^&+'76^!!e^0<D^#'u Tejeviento^#<!^%'l^%31^0)t9.83,56.11^14&74^!9e6,0^*5`5,1^*5`5,2^=%h8^D%C5^63j^S#Z6^5D.maestro perdi^%(?^#JKlas escalera^2!S0^!("55^/E1Elissa Starbreez^+)9la^,D_Elissa Brisa Estel^+F565^53.T^!,?de Althalaxx^6(=11,41.16^')Worbold Steelhand^/)8orbold Man^"Cfcer^)HJ982^3)4Profundo océano, mar inmens^%4*^">`^&3h^1M39,40.1^"1=^+-k^/(y^).f^#)7^1-0^1(z^',f^#(yWindweav^(,G4762^3)4El Río Fonroc^')B95^3DwBashal'Aran^'"Y5^3H;Las herramienta^!/jlos Altonat^%4*^">`Threshers^&4#>> Nad^"/~^/;k, matand^!/_^+/y^43.^0(q93,29.33^"<#^0(q23,28.79
^#%u^%7i1er barco por^#6`jero^%7hasco, luego v^"EC parte trase^!@S^#W7más^"6edel barco^*-S2^%!)#requires^("-^-&m40.30,27.69^"<#^0*q63,27.45
^#%u^%7i2do barco por^#6`jero^%7hasco, luego v^"EC parte trase^!@S^#W7más^"6edel barco^*-S2^5-D41.96,28^"Sq^"&#^#?&^40g^0>e^(?.^4#{^/![323^7"G4,31.4^'E14723^3!7C^+N# varad^*S4Felwood,27.70,10.0^/,PAsterion^)2c^!*F^1!q^**/^#+EAsterio^)*%^45t^)*/^("FFelwood,29.13,12.34^&4ZGrellines.^!N1ójalos^"FWobtener sus Pendient^*(;955^+(*Felwood,27.70,10.0^/,PAsterion^)2c5^!5t^0!p^**/^#+EAsterio^)*%6^V%+60,12.5^'M{sátiro^9#1el Sell^*)Q56^h"P6^_!c7^D%+^?M4^#Aucualquier tip^%3qchaluna^=#1colmillo^,.3^'+m^=M3^(AuOsos C^)P5s que veas. Ten al menos un 50% de mana y elimín^!"trápi^%m0ant^"G}que te apliquen Rabia animal (perjuici^,ZA3^6SH50.77,25.43
>>Usa el Tub^!#1ensayo vacío^!!Qtienes^+Vq^)Hm76^E"B+^#T-los huevos pequeñ^#!Td^!\Ce^#"psubir cocina^"0(adelante.^%T.TODAS^"YVlumas ligera^"!Sc^!`2^5d&47^!:u8.63
>> ^!=>^"JCEl C^#e{Roj^!0_las montaña^)"Q481^'K0^"5G^&""^31k59.73^/<kTysha^!njbl^-nc^.B0^!!& Filolun^*Sh5^8q(í^"t>Ameth^1*o^"!fanaya^/!U2.29,60.46^!U/^%*?Anaia^"PCalba. Patrulla^%6fmedi^"**meth^#+S^',p63,1
.unitscan ANAYA DAWNRUNNER^*!mghost^';2^.!T2.66,61.9^"U0^%*?los fantasm^>)yreliqui^*"%95^,&}^&,S5^!s"0.6^!-L^,OBtablill^"6+sue^,,u3^+5W^&,S5.66,39.11^0!oantorcha ver^!,> el gazeb^+!G7^4"56.71,35.5^!)M^M!k^%(hhidewindow^(=t^##Z^,=y^4&D^~(<^&1y^!9=^5:y^5&o^1S33,60.82
>>Termin^!&lmatar^/.bR^%.Ky^"YKnseguir^.bs^/-(^9bN>>^(pAT^*_)^1K%14,62.12^)?T2^3wG^+_)^)>}>>^(pAT^*_)^1\P02,70.79^)?T^3H*^:?0hs >> Usa^1}j^!)kir a^>}P^&Z,2^TZ!^!WG^3#9^7W,^FWt9^6uz^3l)^"!'^7T"7^eSc^&Wk2^3"`^;QS.vendor^"fEmpra unas Especias suav^"9_^%S4^"5H^"9Vngas sufic^!A}^"#w^"6ar todos^!8%^"7/^"!'^0'Y^!IF.66
>>Verifica^#9Wngas 10 punto^!8)^"6a, o no podr^!6V^!!Sr o e^""Zr^(!M^'=Llanndarian Nightsong^/>>lanndarian Ar^!1bnoch^){2217^3%nGuis^!1M^&(Q^&"k^!!T^0&b^.!<^5#t40^TW`^"U!^2)U^<Tc^(W.^4&f^.Uj^CVL^79/orrup^!)*^%TQBosque Negr^5h:7.44,41.84^'"Prchaeologist Holle^20sArqueóloga Holle^)!e72^3(SEl prospector^!<qist^7h<7.71,43.36^0v&^%6QGlynda Nal'She^)6<481^5SwEl c^#A3roj^'y7^&7(Glynda Nal'She^(i?81^4S9A^#qmcasc^,Ph^+!68^"w,
>> Rellen^*DBAgua V^"D-^"8Vpo^&/2lun^*pY812,^!9mRellen^!DBCuenco V^"D-^"8Vpo^&/2lun^!pY^"4*12347,1,47^!='^Fsu6.83,43.91^0,(bebi^"5jnivel 15^!.*ald^%5Z>>Vuelve^!F0^!s%^,9%18.10,18.48^gvB^%-7^!+L^1'y^1|o^18j9,44.9^'=mGubber Blump^/3tubber Blump^()a1^6stRico^!7~sc^5)"^(wi^pw+^"9b^1fO^29E^',M^!Yt^0'w^48)^',M^!8@^0'w^38) << Gnom^47447.32,48.7^!Bb^)?>^!zB^*-T^&.!^!,y^0"2^-,`^(-'^4akLos trozos^!D}in^!Vjr^2K,MoonstalkersF$"(Uj^'ISMoonstalker;Moonstalker Runt^4!Y4.18,36.2^'%L^&Vl^BWf7^3"5^4ZB^*Q566,34.98
>>Equip^!=Unuev^!!lita^+?%Muest^"=Kgrano^*0u^#0dBarrica^%jec^!vVal sureste haci^"!Cad^!vTl cubil (no luches co^!k9l^!<Qemigos^!YI^'0Q^&W'^.")2.60^!+M5,45^!NN^%NHa Mad^!vTl cubil^"Z_cuidado y^"<i^!%@rías pueden derrib^!jPdurante 2 segundos^%[.enemigos^#=yser^%/D6 y v^#/(^!&Yntarlo si te cuest^/DY51.48^!mu6^+Fi9^2F?^(!>nuez^*!.^#0dBarric^/DY51.80,33.5^(FV1234^&0@^5!Kfruta^*!.^+"5. Un^%%! aparecerá ^#\h de ti, y^"B&^![Dcab^![;^!%}o^!'O-^"%N^)Ba^"\;rrer^1&T85,3^!HV^*!e^&[(^&`i^#6vde pu^"Bg^"<ollen^!6itu inv^!#Nio cerc^%6\hoguera. Esto hará^"Ba^!CAlos Furlbogs cercanos se^"#_an amistosos.^&&2l S^"gU^!%aaparece^"B&^!&}camp^!b!^!M)^+'ereded^!:sl fuego. Inicia^!4yáximo rang^&%e^!%M^!#ndifícil^"+U^#!Ecan^&Cnca^%Qk^!Pe^!:pué^!>G^!MFlo^1&T38,33^!0-^)f,^I<954.98,32.79,3^!o0Diríget^#wQc^!.Pa^!+D^%})^9>B5^"Z:4.8^!{bQuédat^!!W^&wMsup^!2L^%})ueva. Si no hay Oronj^%Yqal final^!"Ylado sup^!2L, entonce^!w0a y^#d8ue u^"TLabajo^!y7l primero azul^#%Ebo^&%Gc^!.Pdebería haber re^"#5ido^#IPu^!|thay^!'1^!!qdo la Oronj^#Yq^)W`47^"SO^%WZ47^5vm54.97,24.89^./uBalthule Golpesombr^+9i5^6TtT^!)hde Althalaxx^&6)^&!BShadowstrike^'gS66^5I1T^!)hde Althalaxx^%,0^&2.s Fanátic^#JGa Fa^"TC Oscura^(7Ta^1wJapiros^1&L36,26^!H3^(eO^,sy^h!l6^6TtT^!)hde Althalaxx^&6)^&!BShadowstrike^'gS67^5I1T^!)hde Althalaxx^-`)^+81^.!s3.11^!FY6^)`/^3"#^8a*^3qnTurtles^&=~Repta^"/W arrecif^!,to larg^%3{costa, no ^!3Isví^%q#^#%,ar est^'!ty no mat^!s:^#6w4^"6fes o^"pk^!klncim^"fgtuy^)b_1^9t11.38,24.19,25,0^/!31.29,24.53^&#-100^5?MLa Caja Mecánica 323^'D/00^5>va caja mecánica 525^%>Coftcore^%>6Turtles^!4Hja algunos múrloc^(0lvivos, vas a mor^!wk^!>sell^!DPa^'\#^)%i^4B920.60^)'i^!2y^K'Vhard^1!W^3B820.60^)'i^!2y^L'V^%![.deathskip >> Muere y resuci^!<s^>dt^*YE^4@N^9VM^LY:^#V)^5j<^SUg^(jZ^;i:^TjM9^60!^KhO^(ZG^>Y4^UZ<^4M_^:J_^.!2^"L,3.64^00Vrithras S^!05 Lunar^)0047^8)~^#6/^!2?Setas^(/Nrithra^#.Chad^(/14^4P#Onu^7e023,44.2^.{3el carte^!<Nse busca fue^"FA^!\ls^*Q5740^3!USE BUSCA: ¡Viscoso!^#!:isQuestC^)12^tY4^%07^6p#^/Vt^#,Gend^(4Ybowl^-Zv9.10^!,"^(Wu^iV8^5"S^?TO^!+l^FUC^0EdMurkde^!>O^/W#Patriarca^)Vf^!Fcencu^!H/s y Matriarcas^#NIs^!qYs cómodo^<VWPelambres.^!cParten^!H8i^".Wcon^"}=c^!}6grisáceos.^)=486^5U| Sire^*UbMatriarch^1EeMurkde^3.:60,80.50^!P6^"8s^!}<c^!}6grisáceo^=VYCuer^!H(bellud^-V0^&Eh^.223.55,7^!U0^-"iOnu^*m&^"(P^0!J^!.3^%*'Onu^(.V4^6;?Espa^!i?l Maest^%4:^@KW43.69,76.64^0iWagua^+i:iyani^!"% << Human^)SIos rest^0CM35.97,70.9^*7n^3ul^4(p^)*d^7#T6.52,76.55
>>^!"iej^!P#^'M} murloc, aléja^"QJ^'O>^%-[entr^!HWUna vez^!'.^"}Us^!O#, muév^!Jwl cent^!Q}l^(M~^""[invocar a ^#,V
>> Si tienes suerte, ^#,V ya^!?Qrá allí a ^!@=30 metr^!6O^&D<^#aC^&Y%(si^!@Aien murió^%?oél antes)^)+M4740^'W+^%-P^"T|ngrejos^4DJ^+)UT^%6S cangrej^!D@gran calidad^4C%^C%q2.7^!*17^'AH4730^N%0^1%q^+_ilos Oráculos lanzan descarg^"J-relámpag^!6O 90 de daño y se curan al 100 %^!(Nol^!36san^#Vdsi^!Nqn^!!h55 % de vida. Us^#Z[be^">Bt^#4#de aquí^%Iwrtar^!wFíne^!!Mv^#EB>>Siempre d^#)Wuna ^!b!de escape.^!<PCazamareas no son^"%|tanto, pero ojo^!!Usu habi^!%K^!!-enen^"_hoco^"!s
>>I^"d@ guardar^!:spocione^!!~^'!H^!%{^!I5a^#aB,^!>Jcialment^":tgrand^0D"31^!#c3.72^)#W1^MKV>>El caparaz^#@Bt^#4#^"&*is^!&'r^"#Blíne^!!Mv^4EB31.22,85.5^)Kg32^MKV^")o^"5O desde su cuello, t^()U^#F:2^'OGescondido^#O.l terreno (solo necesi^!-js^"b) 3^'OG^!%;^#[Crlo)^2""8,87.39^)!b3^N*E^01L72,83.6^'osProspector Remtravel^*4Jel^!4>Prospector Tripirrem^(45729^44'^!\@ospect^!PLspistad^5F(5.72,83.69
>>E^)Oaes MUY^(bjHaz^#4Dotro jug^!PNsi^"bu^!d:^%c8^(!G^"&tol^(MQ^a#o^#%z731,1^39A^;"e>>Escol^"j)^1#C^%S2que^'#e pille el ag^#matodo (^)sZ^&&nn golpe^!p-^!&Kaggre^!&@^%tEr^"Lq^!i(^%mGcon Bol^"/"Fuego
>>^&#d es muy blando, así^!4y^#p3 quitarle el ag^%ma^!.o^!+,^%&U
>>C^"cE^"QKoggs^%itn,^"/2 polimorf^"i)no está atacando^(deatac^!i(^!!U^#cFle^!c@ golpeado. P^'!w^&j/l mag^+ou^%q(^%j|DESPUÉS ^#sUdispar^"2pb^#4=^!o0 a^)&_^!3& no^#(A^5__^!&m^"j/a, simple^"0lsáltala -^%(pexig^!0ken^(2%y también depende much^%7v^"9q^)8T^!&}^1>mGlaive$#oE9^#l@Zancud^#?Wlan^!kqAsegúr^#A[^""Val menos 1 pluma liger^#>&^%u>^(z8705^&jw^@E#$"8H3^4g+herylune^#/<te at^!@Ya^!8tPoderes Subyac^!"}. Es^!'C^%&_gratuit^"-h^!'Baja tas^!';caída^'z85352,1,968^(i)^4SCLos Poderes Subyac^!"}^"!'^#BU^##{^0HC30,87.12^!pN^"g`^4K7 y elimin^"Ag^&1P^+}Lalta^"}D^#G7^)uu4^.%"^#f*^%#_E^2&G5^!8/4^(aa^'#\^-a<^##\^(3994^4eLLa f^#;L^'#`^%DNSuelt^"Gpuenc^!+G^#;*^!'Hu inventari^!-(^!|:^(L3^!KL^3[1^0K2^'KW^!6,^23%^(FT^"K+rtillo Crepuscula^5\58.55,86.0^1YVlibro^)k)pedestal^+GS^#3B^&%(^!DQe aleje si ya i^!:=s^!Bs^'m;^&#6^8<'^A"2^&"W5^4`fRegresa ju^"*A^'az^-&[^(\;^(&S>> Ter^"'P^2:6>> ^#5G^#qGl último^&6gsalien^#?L^!fB^%"jm^""a, haz^!)b^%M@y cocina tod^#Etrne/huevo^"07todavía^%L'^!+Osubir t^,D/cocina
>> N^#7As 5^!Fm^*D-cocin^#-"^))|regalad^!-lVilla Oscur^!/?^&,o5^4,e^(4%P^2j!8,91.87,100^0w.38.96,80.07,100^0w.43.82,82.08,100^0w.38.96,80.07^(1{$"v6O^+S%muy ma^&75^!+e^#4|^!I@y^!/M^#OSída,^%8_s^"-(^+t7^f4O^88K^;8.^!K7^!Ccel sur de C^!W#^"((^{c\1.4^"876^)~!^9uj^5|u^&+L^:'U^)b\^)ak^=bN^",9^1jz^7+}^I`{3^0`Hcomida/bebi^!*8^#`% si e^#CNari^&DZ^/,3^'1& de Kerlonian. ^"D|^#G!hí,^")) ^!a<paso^/":4.40,76^){mKerlonian Ever^"uS^-#HKerlonian Semprumbrí^!z}^#2E532^3UFEl^!?+ert^&4|isOn^!s< 5321^([{^!42queño cofre^!'N^&"cKerlonia^/T-44.40,76^!{m^&&H5321,2^&sEOn^!s< 5321^#":Ashenvale,26.84,36.74
>>Corre^'aGsu^!bFallefresno. Asign^!6|Cuer^"W*^!d#^!YW^!}ybar^"t4ac^")I, y úsalo en Kerlonian^%FTempiece a caminar^#4Gmismo lugar^"bqduerm^)4'^!#E^%,:^=#87.26,35.58^&'!Liladri^"+(river^.&aLiladris Rioluna^(*4^#&+^39)^-%j^/#(19,38.70^&'!Delgren the Purifier^.&aDelgr^"!2Purificado^*}M67^4~na T^!"ede Althalaxx^%3qoftcore^&"i^#Y:^!!:o^*"a. Diríget^("bSantu^!<Tde Aessina^/#*2.64,51.91^+>:si^+Qo^&=wsil^*n>5^6#L^4C;#hard$"m"q5^6#L^4C;.hs >>^!h&tu Pied^"(shogar^#nOr a Auberdi^%C,^0p@09,44.9^(}{ubber Blump^/}Wubber Blump^(!.1138^E~~^0p@62,45.6^'%H^i}o^!pz^0"_^4f4^'!+^!jo^0"_^3hm^'!+^!i)^0"_^3hm^'!+^!fK^0"_^Jf47.73,43.3^'-OSentin^!L~ynda Nal'Shea^.!UCentinela Glynda Nal'She^),n4740^3"bSE BUSCA: ¡^#uI!^&.(^!-zC^(;6^!'inserv^!"Vsi^!tV^!3mr^&w#^&cY^!+:regi^!L5^#n*nserv^"m~cap^!%0+3^!/<guante. Abando^+IO^#4jya no la^%ep^1q49.37,43.48^/,:erenthi^*<P86^62Q^#HP perdido^',Kerenthis^'Jf9^3lAE^&HS perdi^6j!7.44,41.8^'PWArchaeologist Holle^+(Lla^!#OArqueóloga Holle^)(&^"'7^JjL^."I73^4>V37.44,41.8^'PWArchaeologist Holle^+(Lla^!#OArqueóloga Holle^)P*74^MgN^%#(TurnedI^!#a^7B;^':=741^&4*de v^"Vgal muelle. Espera ^"lsllegu^!jfbarc^%3pDarnassu^0'}6.4^!+Q84,3^2K)3.17,40.17,40^.:D741
.zone Teldrassil >> Tom^!3Nbarc^%3pDarnass^%B=^(:>74^%:0Teldrassil,55.95,89.86,^!.= Atravies^">(ortal mor^'pH^':=74^%:0Darnassus^!t'4,84.49^1nT^'!uo Jefe Mostachogr^*'B^"!T^J#U^#"HChief^,);Greywhiske^)`F^3}=^AwW^)#P8.40,94.02
.fp^,%@Consigu^!/3ru^"FSvue^!|[^(#Q
.fly^'71 >> Vuela^@732.42,43.75,^!ft^"%EWetland^!7W^1%1Menethil^7'amoney <0.08^#"`Wetlands,10.4,56.0,15^&&#Wetlands,10.1,56.9,15^&&#Wetlands,10.6,57.2,15^&&#1437,10.760,56.7^!D,^(NO8 platas,^!mLrueba si Neal Allen^"NL^!{uub^!%~bronce y^!VSpralo^#L:^0L(^%j+4371,1,17^&ZI^,"<9.49,59.69^"%mIronforg^*%_Forjaz^!#G << ski^8N'Ironforge,56.23,46.83,0
+Realiza un Logout Skip^"L'^!F~^%bm^![#^!5+^"Q/z^"Tqgrifo, desconect^"4& volv^"_%a entr^&DF^!#zStormwind City^)#ktran^!\&^"#Vla Ciu^#[6Ventorment^#7`^+#AFlyAndy^#!|StormwindClassic,55.21,7.04^0MNun Tub^!%~bronc^!b.aún^!3|o has hecho^"k5e es un obje^!g7 sumin^":klimitado, omi^!!.^#'L^!S}l pnj^#!C^!()
.bronzetub^"+B << Human^%b5^+"AElwynn Forest^!+,5,50.16^##FElwynn Forest^!&Ziaj^!2tBos^!|!e Elwynn^&&FGnom^%n~Elwynn Forest,26.2^!J&5^%*y^/#?Viaja^"{(^7"n << Gnome^%b5^%"A^".J^"bg^'"c^!dI^',3R^#,(V^"j|^4"87.62,59.48^#*}^3"866.27,62.13^!,H^/#?^:,5^:"q^-%n^1"705,65.64,12^8"@4.97,67.69,1^!vhDéjate caer^"%"repisa^%Vna corr^"*`co^!#>l^!i)ed blanca^*nW. Avanza^#Kll^()~sal^#[0^-!1^"qYbe al pis^!!Carrib^#+4 Pos^"jp^"hfdo^"D@^0%c42.97,65.65^)/"^+%\43.81,66.46^)/"^+%\43.25,66.19
.traine^!(oApren^!q7^"(=iz^"|Bclas^*1E^+%\91.42,73.59,12^!.~^!%?Redridge Mountain^!0k^"9)^%aq^-Kd^!-chas^!9As Montañ^"1+Crestagrana. Organiza^!"Fcombina^#j&de teclas^#G!^"!1, asegurándo^"G2^!p2^)"Destén^#kW^!tCe en^!"F^![Qs
]=])
TS.Guide:Add([=[

#classic
#tbc
<< Alliance Mage
#name 18-21 Montañas Crestagrana Mago AoE
#version 1
#group Alianza Mago
#defaultfor Alliance Mage
#next 21-22 Bosque del Ocaso Mago AoE
]=], [=[
step
#sticky
#completewith Gnolls
+empieza a hacer AoE a los enemigos de misión que veas en grupos de 3+.
>>Manten abierto este tutorial en otra pestaña para la sección de AoE de Montañas Crestagrana si lo necesitas:
step
>>Habla con el Guardia Parker. Patrulla un poco alrededor del cruce
.goto Elwynn Forest,99.05,72.15
.target Guard Parker
>>Habla con el |c#fGuardia Parker|r
.accept 244 >>Acepta la misión Gnolls invasores
step
#sticky
#label Gnolls
.goto Redridge Mountains,30.74,59.99
>>Habla con el |c#fAyudante de alguacil Feldon|r
.turnin^#"pEntreg^;"d^%#VDeputy^#!2^("z6^2"lEvaluar la amenaza^""C^9"'59,59.40
.fp^0"! >> Consigue la ruta de vuelo^6&;^#"Crequires^?"/3.51,48.96^&#WMarshal Marris^2!\^%!9Marris^)"|0^2"lLa amenaza de^!'bRoca Negra^""C^7"'2.14,48.64^&#WForeman Oslow^1!\Supervisor Olento^("q125^4"ds herramientas perdida^#)<^9&N94,47.2^'!aVerner Osgood^*!F|c#fVerner Osbie^!(#^#"m118^3'#l preci^!%Nunas herradura^#)<^"'oa e^!!;Ayuntamiento^7"*29.72,44.2^'#QBailiff Conach^3*;^&#%Conach^*)u91^3"dey de Solomon^<"/29.99,44.45
^"'oa e^!!;edificio^(#Pgistrate Solomon^1!FMagistrado^%!G^*'z^3)aMensajero a Ventorment^=),27^!#h7.38^'-Bockmaster Bare^4!@estr^!%aembarcadero Bar^+&327^2"kPescado ^!"cvent^=),26.75,46.42^'&/8^3)aSe busca: Teniente Fangore^%%IDentr^!%ala posada^8"?7.09,45.6^'0KDarcy^.&ODarcy^*'z9^2"kUna comida grati^='927.01,44.82
.home >> Establece tu Piedr^!/:hogar en Villa^!6uLago^<!@29.32,53^).YShaw^+&G^!..haw^)%s374^3)hEl collar de Hilary^%#*Busca el Collar de Hilary bajo el agua. Está en un mont^#85tierra marrón^7!;27.80,56.05,90,0^7!;26.56,50.63,90,0^7!;23.96,55.17,90,0^7!;19.16,51.75,90,0^7!;31.12,54.21,90,0^7!;34.03,55.34^<!@38.09,54.49^#!@^%?}^!&3,1^#7+^*?}next^7!;15.47,62.40,0
+Haz^(?Tg^"9L^#57campamento^=(@15.28,71.47^C<0^#9q^"(l^09d^/(P^2<D^&(u3^3*[Una visita al herboris^>+9^'8,1
.fly Stormwind >> Vuela^1-?^(.o^(-<. Ve al instruct^!<v arma^%<j^&!wClassic,57.13,57.71
.trainer >> Aprende Espada^!&)1 mano y Dag^%7?#softcor^%Bc^&!wClassic^!,d2,59.76,3^''h^&!wClassic,55.25,7.08
+Ve^"1;Cas^!-ISubastas. Compr^!C#Tub^!/pbronce si es asequible
>>Si no hay ninguno aquí o son demasiado caros, también puedes comprar un^!/pBillibub^#4aDistrit^"/pos Enanos
>>Si no puedes encontrar uno, omite^"D\paso
.bronzetub^#0"#hardcor^%Bc^&!wClassic^!,d2,59.76,3^''h^&!wClassic,55.25,7.08
.vendo^!'A^!%Uueb^!I`^&#2tiene^0%N^9#). Cómpralo^"%<tá dispon^!%0^."5^4!I63.99,75.34^2+<ener^"B,cus Jonatha^)Ei^"9T^0*d^59;^&*;ener^"B,cus Jonatha^'Dw12^32!^:9;>>Corre a^"36dor^'5_^+HQ41.71,65.55^1+<Herrero Argu^!AZ^%*q^!=n^0*d^:=T^&2Tmith^"!v^(Cu^3:VRegresa junt^"#(rner^-"uColin^"9-Centinel^%"WWestfall,56.33,47.52^'#vryan Stoutmant^!+*^+8?Gryan Mantor^!!C^(8,6^5EQ hermandad^%'3Defi^&,u^/2p^#LnhsLakeshire
.hs Lakeshir^!9WUs^!!U^-9D^#"f^&9,^!OYa^"'\s^)&l^02whsLakeshire^%LoWFFP^#"VWestfall,56.55,52^!;2fp Westfall^>IPPáram^"PnPo^#<&<< Gnome^"4m^&50^(4[^BO*^("4^4Jl7^!JP^+74^2J'^&(f^46_^4'H^3JI^'*K2^3=tscam^"3&barriga^(*L^3TBEl aullid^&-/^"7|^.4Cla Fortalez^9AP9.93^!F`6^GF#^&+L1^T+B^0F6^&#n43^>07los^2(6$":N7>>Sub^#7_planta superi^"9i^AGO6.47,45.3^+/(|c#fWiley el^!Sh^!+a^#!z^!+Q^0!k^8+:^%!<Wiley the Black^(;p^3%<^=+:^9"o24^!4I3^&!=^#CD^-&a^"C"^(#T^#Ih^34F^3IH#era/som^,/GMurlocs^!2{^%.Jos primeros 3 objetos^&ez^'+(tofa^"*<^)eN^!U`ras^!g4s^!f+s^!"=one^!=?^#.J^&<9sufic^!'3s Troz^"'<carn^!adjabalí^"ezsubir Cocina a 50^!*'fócate mucho^!)|^!""ntosangre, no te preocupes po^!`2carn^"adr^!e~todavía
.collect 2296,5,92,1
.collect 1080,5,92,1
.collect 1081,5,92^3DeMurlocs^!fMta Crí^"*wdragón. Despójalas^"ezobtener sus e^"*|^(Jn12^&"'>>^6Ita zona^"%`ult^!O&víde^!&3AoE^-k=
>>Pont^!?)la zona muerta (deadzone)^%)!Furtivos dur^!gael pul^!l)áre^#ktque^##<disp^!V{^9(i51,84.17,5^=Kn60,82.99,5^:K@43.44,71.11,5^;M:9.51,84.17,5^=Kn60,82.99,5^:K@43.44,71.11,5^+Jq246^"";^#Jj246,2^#"#^"5%^'!k^+Itmú^!!7^*'KTendrás^!%u^"t,matar individualm^!9t^"!'Clamamareas (descarg^!:6relámpagos + o^!;l sana^!qe)
>>P^"G;^-t,Rompeolas (Cargar) y Come^!*"s (probabili^#/#infligir 25^!(Qaño y ro^"E3vid^!M5atacar). Haz^!&,^!'Lforma creativa
>>^!Moa 8 Ale^!fna^!<!spué^8jA48.82,69.49^*'}7^*):468,8,150^&)%^%-2^),oa C^%*!có^!E`y las^#6v^!+5ría^!*+est^%'FS^#DUs esperando reaparic^!+d, v^!Ki^#F}r^!3}seguir^!tKnas Hachas y luego^!@(ve^"NF^7#A61.04,77.55^6/C^/-m#^!3#phase 3-6^+"?^s!wr^!3}seguir^!tKnas Hachas y luego^!@(ve^"NF^7#A61.04,77.55^C-qorc^"1-^&'f^&.:^%2Bconsegui^"."hach^!O/uidado y^"+klos Avanzada tiran red y^"&4enegados usan Embate^"8Tscudo.
>>Evita^#'G^#&5^&!Ypor su alto nivel. Junta 3 como máxim^&jcz. H^',9^!U?e^!"fmuy alto riesgo, recompensa media
>>No recojas^!5`s^!&0^""5^&5`, t^%-Tuna oportun^!+Zmejor^""Iterminarlas más adela^!>w^5#Z76.28,83.88^<//75.53,73.36^<//76.28,83.88^<//75.53,73.36^&.`^"&v3014,8^%#%Ve^,dZDespoj^!87caja gri^9*=1.5^!ag68^*#55^0)JT^"%c^!+{^&);los Morr^")`d^'<0^=*[32.07,70.54^3;L^>bj74,60.00^'nVeputy Feld^3tQAyud^!7zde^!*}^!D7Feld^*FY246^4?Lvalua^!;m^#|U^#@UisQuestC^&4=^95N3.50^e}f^#?Y^5Ut^f|Y3^F{S^&Lh^6H=^#Yu^!C{as perdid^(GiForeman Oslow^&GK8^3YEEl pu^!9<sempitern^=sa30.98^#PU^3OL^FPM^!O-^1%K^/Np^#:Bevel^:#k^)z:^Pyp^&Lh7^3"O^0wv^6z.^&GJ5^3iQCazadores f^#>;^'Lj^!!U^0"E^0!=^>{g^&#7^6!|$",#.^<Lg1.86,46.3^+(H^""|rtie Jainrose^)"W^!oO^4p;^2o4^(*;tie Jainrose^(MH^3P.Un ram^!"pnarciso^'aN3^3UM^(o8poco^!o{^&cP^!FWa Panzallena. Llévatela kite^!=Yhas^"K,^%wUAdams^#lwpueblo^!4.n c^+;/usa atropello (80^#CEde^#Itinstantáneo), y ^"Dt(mantenlo ralenti^!:uy usa nov^!m@^!M~sible)
>>Asegú^!Ypd^%ELla mayo^!>"del^#CE(51%+ )
>>Est^'!nes MUY difícil^:y666,49.3^)>h34^>2q21.85^!%)^'f)^-"p^G%!^!!}^;#I^-!V^9%G23,36.17,6^=G\20,39.70^=!C9.61,31.46^?!C20,39.70^<!C^J!N20,39.70^=!C9.61,31.46^"!C^#(MG^!QL^0Ae^%S/Pic^!C%Remache^)Qz89^*Dq89,2^*:U4^,Dq4^&LD^/jc^&(M^!QQrup^"9q^"Avbien^"e_s^0Ae^%=w^(>V^"vA^#iSmala suer^!&'^"HM^!5.impia^"9}grupos cercan^!w2^%D4otr^,D*^CC_37.05,45.15^=T\8.28,4^!*/^<T/0.46,40^!@T^,S_^/ML^0"s^7@s9.25^!%N6,^"3v ^"sahacia^!!t^"[g^%pa^'@3^!"[A^![f^)"4a^+[{
>>^,G.su vene^%}1^#+tba^!,p^#OD^,-Ncon Castañeta (raro):^'{1aturdi^!9D^!-!8 segundo^8@u57.23,45.2^(?(^.Z}^*F/^"L3O^!)G^,MM^((w^9Nb74,42.8^)*B^'&#$#/B`5^!@I4^4?8^L@B^!>u^4|5^W>V^+<,^;=O^4/<^6w:^=yL6^AwOas colin^?nm7.09,45^!|W^%?%arc^/n/Darc^)mt^";a^0!4^1;E^>?P01,44.81
.ve^![+^!+3mpra bebid^!%7^!Qt 15^,*u^72s2.70,44.00
>>Sal^#TqP^!q;. V^!VKo^!VF^%V"^!ky^#9jedificio^&#QChef Breanna^1#;Chef Breanna^)s=2 >> ^1y(^#s0^(s&^&%n^"!;^2I0^#s0^(s&^Z2"26.54,44.90
+^#pitod^#T-^,q(^"?~lleg^!Z350^">!^%egen c^!ph^"4ono^%4j^'q@^"0;,^!-t^%q!^"Y5camin^!|8illa Oscu^>+!6.50,91.18,9^!25zone Duskwood >> Viaja a Bosque^!=hOcaso
]=])
