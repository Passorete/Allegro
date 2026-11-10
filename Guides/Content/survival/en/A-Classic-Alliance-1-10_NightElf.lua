-- Tempo Suite · guía de subida de nivel. Licencia: Guides/Content/LICENSE.txt
local _, TS = ...
if TS.Guide.lang == "es" then return end
local faction = UnitFactionGroup("player")
if faction == "Horde" then return end
TS.Guide:Add([=[

#hardcore
#classic
#tbc
<< Alliance
#name 1-6 Shadowglen
#version 1
#group Survival Guide (A)
#subgroup Survival Guide 1-20
#defaultfor NightElf
#next 6-11 Teldrassil
]=], [=[
step << !NightElf
#sticky
#completewith next
+You have selected a guide meant for Night Elves. You should choose the same starter zone that you start in
step
.goto Teldrassil,58.695,44.266
.target Conservator Ilthalaine
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |c#fConservator Ilthalaine|r
.accept 456 >> Accept The Balance of Nature
step
#sticky
#label balance1
>>Kill |c#eYoung Nightsabers|r and |c#eYoung Thistle Boars|r
.goto Teldrassil,62.0,42.6
.complete 456,1
.mob +Young Nightsaber
.compl^%!H2^*!?^)"!^#&-xp 2^""q^\%@Dirania Silversh^!#G^%"1fMelithar Staghelm^)#D495^(#6A Good Friend^&%d+Dirania Silvershine^0!n0.899,41.961^(#B8^,#6Woodland Protecto^0!o59.924,42.474^&%d+Melithar Staghelm^!"q << Hunter
#era^0&(9.8,34.1
.xp 4-610 >> Grind until^!&:are 610xp away from level 4 (790/1400)^!"q << Hunter
#som--xpgate^0&(^,"E75^!&"^1"/755^3!t645^3!W^/!34.593,32.992^_'GIverron|r
.turnin^&&'Turn in^4%tIverron^&%%3519^*&!^"%k in Need^.!P^/-U.hs >> Hearth to Shadowgle^",/^(!K^/!37.9,45.1^_'GTarindrella|r
.turnin^%#zTurn in^6#j^#%5^(!b^(*z^)#w^4!9^"/irequires^'/S^<1}^z19^&!O6,1^-!E^./}^)"n^&!O^!00^)!A^./}^!3g^%"j^;1Y^'*y7^>0/^&%&11^)00Simple Sigil << Warrio^',(3117^(#vEtched Sigil^)"n^%%%1^*#yHallow^)!QPriest^(!?2^!/%^#!.Verdant^'!ODrui^'*P^&!z^0."306,41.09^`)?Kein^!(Mvendor >> |c#wVendor trash^!%V^"#6Keina^&)l^&!z^0."637,38.442^&#9Alyissia^_&SAlyissi^)(M^%"<^%#e^)"-
.trainer^!#irain your class spells^&)l^&#@^7."^(5AMangy^451^.:i^(9m7^&:-^-!=^*9o7^&9a^.9N^;!t$#)2L^%!o^U09^7!o$#6/@^;#Z8.6,44.3$"=DA^&"<^!/P^:1P^!!&^=>#^t@&^'*_^#%g^'&;^,%T^%!j^2>7^&%o2^!25^#!C^#%z's Antidot^"BO^679h^!*4ing$"9-sbBuy 3 stacks of|r |T132382:0|t[Rough Arrows]^03*^2+4807,41.65^'(:Gilshalan Windwalker^_!{Gilshalan Windwalker^(EO9^*6kWebwood Veno^4C4^!A540^;As^!A550^A=>80,40.97,25,0^3(U59,40.449
>>Ascend^!KzA^%"4 Tre^`'wAyanna Everstrid^*%(^#69^%*i^)<%^#6s 1978 >>^"6eSerpent St^!):^%8<^-!D^7'795,38.20,10^2"m7.76,37.27,10^4"m21,36.40,10^4"m81,37.83,10^2"m7.95,38.20
>>Loot^!"?|c#lMoonpetal Lilies|r on^!"?ground^(4t3521,^#Li^/"j6.8,31.7^)5|^%%9Spid^!5`. Loot them^!S:their |c#lIchor^'5[l^!%1 Sac^+5B3521,3^(4t91^&M_^%%9Spide^%Lu^."i5.0,43^+"wGrell^(;PGrellkin^9"VMushroom^(;QlFel Mos^0!}1^*:j9^%!VGrell^"!TGrellk^7Y?7.8^"6j^15>^w6d^*0e^9Fj$"B20^"/z^%'t^0/k^D0C2^C6!!^#G:^1=n$"FFK^*:Y^14&or 4^D3n^*JI^ZD|^kD*^?Bm^.D;^%0>^#G:^1=n^05345^"&}50^_#'J^!35Brightmoon|r up stairs^DK@J^!35Brightmoo^'C=^%M:^0!4174^"5M^'J=Shand^`+dShanda|r up stairs^)40^**d^+ML^FHp^=90^w8J^#(w^#7E^%(g^+=0^:>d^'=F^)U(^%4MEgg^&&-^"S_^U<(26,40.287^:;?^%%VMa^#Sntrongoak^_"6Ma^#Sntrongoak^*:+^"T!^%!)^*Sp^%9_89^!.f^""vMoonfi^6D8^+K~^-JU^pKn^%-z^%!)^4-i^C.H6.73,31.17,2^!P{Ente^!9H^#OFthread Cav^"!'^2'#0,26.4^%=)a^!9-^('=^-<d a^"="back of^!&1Cave^*:m7,1^!!&
#softcore^2.Hdeathskip >> Die^!91respawn a^&="fSpirit Heal^!(C^%'1skip
#hardcore^2uo|c#wLogout skip^%<bledge behi^#&3|c#l^('=^!;`Move^#)wharacter^#hwit looks lik^!tpy're floating, then log out,^!91back in|^!DKc#wIf^!hpfall down, just run ou^"="cave normally to^!!&quest t^"(:^##`$"D/W^*E{^)-8^C-o^*c"Tena^"(/Summon^:/`^;,c9.062,39.448^}G@Tenaron Stormgrip^).<^+*QTena^"(/Summon^'4hTenaron Stormgrip^'-O^*TtCrown^%+zEarth^2~~vial^1n49.9,33.0
.use 518^!-;|c#wUs^!(z^#=(4776^!<zCrystal Phial]^!8U^#*sMoonw^!Eg^)+l^!Da^>N2$"Ucu^(nFvial1^w+I^%NO^&nDvial^4n4$"LZ*,^*5Q^7aa^)Ab^>"z9.2,40.5^w>l^&)B56^+G-n Favor of Elun^%53^>"z$"p+w^*Gy^0)+^A)_^!dz^<)2^/OI1.159,47.644^&!nPorthannius^_#7Porthanniu^!,5^#!N21^*j:Dolanaar Delivery
]=])
TS.Guide:Add([=[

#hardcore
#classic
#tbc
<< Alliance
#name 6-11 Teldrassil
#version 1
#group Survival Guide (A)
#subgroup Survival Guide 1-20
#defaultfor NightElf
#next 11-13 Darkshore (Night Elf)
]=], [=[
step
.goto Teldrassil,60.5,56.3
.target Zenn Foulhoof
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |c#fZenn Foulhoof|r
.accept 488 >> Accept Zenn's Bidding
step
#sticky
#completewith zenn
>>Kill |c#eNightsabers|r. Loot them for their |c#lFangs|r
>>Kill |c#eStrigid Owls|r. Loot them for their |c#lFeathers|r
>>Kill |c#eWebwood Lurkers|r. Loot them for their |c#lSilk|r
.complete 488,1
.mob +Nightsaber
.complete 488,2
.mob +Strigid Owl
.complete 488,3
.mob +Webwood Lurker
step
#sticky
#completewith spiderLegs^:#> and^*#7Venomf^"%+^8"~mall S^!!* Le^#%)|c#wYou need these^!"qa later quest^""\llect 5465,7,4161^%"J^,!V^!!_^%!VVenomfa^%&*^.'y56.08,57.72^&'[Syral Bladelea^`'DSyral Bladelea^)&P997^(&ADenalan's Earth^"!G^.'y55.954,57.272^&'[Athridas Bearmantle^_'CA^/!w^),E75^("gA Troubling Breeze^!"I << Priest^2"D564,56.746^_!dLaurna Morningligh^!&8turnin 5622 >> Turn in In Favor of Elune^&"%Laurna Morninglight^&"t5621^("gGarments of the Moon
.trainer >> Train your class spells^!"I << Rogue^2"D5^"%0145^`!dldia|r up stairs
.vendor >> |c#bBuy^!'Qequip a|r |T135426:0|t[^"&vThrowing Knife]^'(}ldia^#.8era^3"q7^!&k948^&%9Tallonkai Swiftroot^_"NTallonkai Swiftroot|r atop^!#QTree^')n3^!%Y^##gTwisted Hatred^&#z243^)23The Emerald Dreamcatch^'.:om^3"q7^!&k948^&%9Tallonkai Swiftroot^_"NTallonkai Swiftroot|r atop^!#QTree^')n3^!%Y^##gTwisted Hatred << !Hunte^''d243^)23^:%! << ^%!?^0#V890,59.20^`)KJeena ^#65bow^%2Y^6(C99^!((Horn^!1ORecurve Bow]^!(Gif you can afford it (2s 85c), if not skip this step^%2YbBuy^#(32382^!((Rough Arrows]^!(Guntil^"*2Quiver is full^)2.2506,1^&#8Jeena ^#65bow^&)}Warrior^21<221,59.198^_"yKyra Windblad^!-b^@*B^%#-^+!W^>046.381,60.139^`'Fannok^#3Msong^D!H^&#-annok^#3Mso^#7Y^="k308,59.48^`">Shalomon^=&O321^!#uGladiu^##d^3%h5s 36^9%I^'#=^#;N^%71halomon^>046.308,59.48^`">^E#w64^"#HStiletto^9#;4s 1^D"v94^9"HDruid$"""'^E#w145^!#GWalking Stick^<#;4^D"v95^5"H^2.B619,59.78^'1*Innkeeper Keldamy^!#m^Y!_^/!v^(>a2159,^*>ODolanaar Delivery^)4Y^#>[2159^)>NDolanaar Delivery^*5@home >> Set^",lHearthstone to Dolanaa^@4a6.676^"%}^`-{Dazalar^&-% 3044^&,uArcane Shot^&""Dazala^'4a^5&=5.945,61.56^`?ZKa^!1)^I/,al^7D=142,61.714^_"YCorithras^!CCrag^"5/^"')92^!;'^%&wCrown^%CJ^"H?^%!FCorithras^!CCrag^(;h2^!&}^#;!Crown^%CJ^'H?^9#(7.72^!4"641^_"YMalorne^+Hp^"#_2366^'!f|T13606^"*aHerbalism]^!"Y13606^"*aHerbalism^!*Jwis required to g^!6\ 5^#*k4187^!*`^!H?root^!*Jw^#K9evel 15^"K.^"K4. Y^#*@unlearn it afterwards^!#0^"&?^.#A^,%V^+Suend^#QHLevel^#"!^5"Qto 15^&QJPick 5^"%_root of^"%dground^%Q3^0!T^+/e49,5^?L%7.242,63.511
>>T^"&?^!1-entinel Shaya^&QJCast^%0d92^">gLesse^!,6l (Rank 2)^"!dand^%0d9^#!uPower Word: Fortitude^"!don|^!QefSentinel Shaya^*U:562^!Pf^%/Mentinel Shay^#FK^1ZT900,68^d+J^"UK^),~^"U[^&2{^,UK^&0?^"UK^',11^*G*imber^!S:Seeds^',11^),&Timber^!S:Sprout^"N{^0"(1.63,68.89,55,0^3bb2,70.47,55,0^0%d9.04,72.52,55,0^2%d69,69.92,55,0^20!33,67.22,55,0^2%d89,64.84,55,0^0"(1.21,66.28^)ZfTimberli^=Z-ee^!(->>^%Z&^!YnTimber^!S:Sprouts|r on^(&P^("V91^!;V^&"T919^%`i^'!b$";)'^"')^%'\^/&y^5'A^"WK^#&TRellian Greenspyre^''n^"&[^%'\^5&L^+-Qnex^0+_68.02,59.66,120^#0&vel to Starb^!D@ Villag^"FF^0"s8.02,59.^!5WOpen |c#p^&N,'s Dr^!*Z^&":it^%"-^!!g^1Lo^*)Q2438,1^5&:6.26,58.52^_';Gaerolas Talvethren^+[Q^#%?^#bE^%%1^0b7^%&!Gaerolas Talvethre^'%o47^!6"^%_Snarlpine Corrupti^%A@#label^"lD^/!=3.38,58.10^#0uUse the^%5!7^#HKJade Phial^#0A^"(h^/#'^!80we^%N~^%(#29^%!E$##l>^"%8Save an^&Vn83^"Vc^"c%Egg^"NM^(6K4^%N_^.mn^&9&u^#mD^!8Cing^!%)397^"#~Cooking^"#l^(84^<pC^0(K10,52.43,60^40#9^!Ak07,50^41V14^!-Z^).8^6ow^0(K10,52.43,60^20#3.3^!0.22,50^41V14^!-Z^).8^#oP^0/}06,54.66,50^41}17^!)c2,50^20F8^!0L6.3^%#Y^2v<^2hJ60.7,54.4
.xp 7+350^!0=Grin^!A6^">;7 +3500xp^'e_--xpgat^0T160.7,54.4
.xp 7+290^!0=Grin^!A6^">;7 +2900xp^73j$"1|F^%,}^"{*^%,m^1zz^2s57^#q}3^{qZ48^)8_Seek Redem^!+h!^6qu$"\wA^&3(^"H2^##;^62#^Gu/^9s6$"#t`^!qj^%#<^\q\^=k[$"(jz^%Y_^#o\^&=m^5oK^9qf^'og^"YS^#)"Ferocitas^!!,^!;C Eat$#jo6^NkU$"<o+^'~3^%%7up to 800^:sI^Z"f^}`A^C[L^-\y$/&q1^;#}$"-lk^*U,^UkJ33^_jl$"KnS^+Tbjewel^-YdFel Cone^/Y?^"JcThey are usually located^!TQ to tree trunk^!ft^(K{^&Sj^0[V^(Q<^'B\Mystic^"Q@|c#wI^!%@re aren't many^!Q6^'B\Mystics|r^!(vmay hav^!wsk^%Q9^'B\^#0ds|r to mak^!Tim spaw^!_;^(Y?5^&`c^'B\Mystic^5HW9.37,53.^!os^&Q:^6<~^&Q!hi^&Pq^"OB288^!)4|c#l^'B\Necklace|r]
.use 8049^"7t^%Tl^"OB288^!)4|c#l^'B\Necklace|r]^!Hm^">B^!aK^(Z*Jewe^+S|2459^%M>^;<~^%U@^")'^1bK38,52.06,3^3Q@^3%#$#6'>59.0^!-M^5P}6.5,65.5^5P}3.^!>u5^5QB3.6,62.3^7P}7,55.7$":)!^1US^!KC4$"4U8^*2C^.Q*^!!&^AiY54.6^!'k84,2^3"`4.42,51.19,1^"eW^&h|Fel Rock^-C'^3WD51.2,50.6^)'>Lord Melena^'a%^%*Mhis^!"3Head^%&~eLord Melenas|r^!&?be^&!Vin^"&ddifferent^"%c^"!Vions throughout Fel Rock^)b{32,1
.unitscan Lord Melena^"Kd << !^6Hp$#4#8
#softcore^2%ydeath^!:G>> Die^!;Dre^"!u^#i9^!;`pirit^!}5^!dz^%#b!^B9h^87v$"B9?^&`@/som$"U#3^I=T^B+v42.61,76.18,5^,uvsouthwestern^(#-^'!+/som^/#342.61,76.18
>>Click^%#\pStrange Fruited Plan^!ZQ^&=T^!dn^#=EThe Glowing Fruit^G+|42.41,67^"il^+*ythe Pool^!Z.Arlithrie^%p=era/som^%4(s^!qWLegs^:"%^";e^#b?^1v`6^"G&Tourmalin^1v>^0!J m^2uq33^&?a^7#\4.69,70.52,4^21944.88,73.83^:t.^!*g^)t&Venomf^"tw^8sl^-q`^)F15465,7,4161^%77^,lG^!74^%lGVenomfa^%hN^B1n^)'_,9^,!aDolana^#Sz^F'}^~/M^",3^_J1738^B,2^7!H7.121,61.29^`HVZarri^!=M^!Gj 25^!(f^"G_^#y)^'m416^!h@^#)[Recipe^%+~Kaldorei^'8E16^*h@Recipe^%+~Kaldorei^'9Qarri^#(<^1Hw29,56.82^_-8Byanci^'ah 327^"'-^!#K^!TB966^!-CFirst Aid^'eEByanci^"a'^!yU^=mb^9k\^\!b^IlZ932^*l(wisted Hatred^*:.^&l3^"k4^%"Y^=FV^3<_^*mK^9k\^\!b^IlZ93^8%%^V#W^2m33,58.31^41p50.22,5^!1N^2m33,58.31,0^_"6Moon^#w:ess Amara^%>}fMoon^#w:ess Amar^![<c#wpatrol^"#5road west of^&.c^*{=7^,5hRoa^!~jDarnassu^'TLMoon^#w:ess Amara^4(}46.6^!H+^3K8Ambush^!12^*F17^/IBAmbush^(pa^7_!$#T&f^&JD^!#"^)yo^Q"n^A5C38.32,34.36^.:hThe Oracle G^&lv^81f38.32,34.3^'}jSentinel Arynia Cloudsbreak^`d<^7""^*B5^-*CEnchanted^F"b43,34.03^"?|18152^4?p9^"[jAmethyst^,?D^-"l^3>{738^/>a^+#Qxp10^%@Nharpies^))<Bloodf^"yD Harpie^:=-Belt^&Y6eBloodf^"yD Matriarchs^#%zcas^![@T13605^"ykHealing Wave^#?>nd^#?b604^"[jLightning Bolt^"?>which does a lo^!%[damage. Try to burs^%=%as^!B6^(>l^&.b^.#ay^"._^*"|^#tymob ^*"|Sorceress^"._^*"|Fury^"._^*"|Wind Witch^"._^3"|^>'+4.61,28.79^8HUond^2H6^)<<The Shimmer^"Ghond^1U{^<%8mist1^0&z1.54,31.6^`:mMi^!!2^%Z~is will start an escort que^"!2^&'T8^('IMist^'*qis^"MV^-\m#sticky^%#.^!#2.xp 10-267^!/mGrind until^!fIare 2670 xp off level 10 (3830/6500)^#!sOnce^!fIreach^"uSxp ^!-Vpoint,^%uYe^!*ny/^)!U^!I9go straigh^!bO^&0t. You^"!g^!f@ano^!&7opportunit^!(=finish those^"!Ns l^"jd^,#[^!uY^&#J--xpgate
#sticky^%#.^!#2.xp 10-33^"MwGrind until^!fIare 3330 xp off level 10 (3170/6500)^#!sOnce^!fIreach^"uSxp ^!-Vpoint,^%uYe^!*ny/^)!U^!I9go straigh^!bO^&0t. You^"!g^!f@^b%=^;*Brequires^6)|$"Q4~^&@.^!(3^%7#^5'v^6*=requires^&0f^:53$"!4I^&@.^.7)^-3+^A&@^&.94^*[i^+\{^)He^-Z<$#./v^%Ha^C;8$"L"P^A&@^&.9^5'F^A*n^)#U^10,750^(F&^#/{110^(j=^.#`^*0?phase 1-2^10,930^(F&^#/{880^(j=^&Q!^'0<phase 3-6^2#D6,58^!F|F^"-Yoff ^#\3ing 7 ^.\H^5\5^+F*#^*0?phase 3-6^10,64^0ET38.^!>F4
>>If you're still behind on xp d^"bW^!.Y^#.Kno^%Vo^(j=#^*0?^:"_3300^'!?^"?-^'/{^"0"^5H,^&4,,82.01,36.70,10^-bg^&HZ^&!>^"?-^'/{^""J^!"9^&4,,38.18,21.6^`a}Rellian Greenspyr^+nT^*QsRellian Greenspyr^'(KRellian Greenspyr^'`792^)`*Tumor^.t} !^"?-^,*G^&4,,34.96,9.01^_*!Arch^""u Fandral Staghelm^7Z3^"-z^&.j^(-jisOnQ^!(J940^&#?^8!<^2S'^("75.38,8.4^aPnathrengyl Bearwalker|r on^!(Wmiddle^";D^&##59^!mK^&0woong^#.Orainer^'aPyour class spell^(NSathrengyl Bearwalk^(S)^#"M^."=9.72,92.68,1^'QQ^("76.65,85.93^&#?^(NC'moora^_""^(NC^"!u^(7+251^)6{Tear^!sdthe^!#s^-/~^0-7cast 1896^!'`Cas^!3leport:^(#s^"7PIt^"7Fbe ^%#U^!#Fboo^!4~zone^!@_^'#q^1&l^&#q,56.21,30^b+jDendrite Starblaze|r up stairs^&'k^%%%^&3L^(#p^""*Dendrite Starblaz^'*#5^#|G^##zGreat^!#- ^"~L^2&m^&#q,45.12,26.78,15^&"K^&#q,39.17,27.4^Z8?^#OPf^."d^*S-5929,1
.skipgossip^&#<^="d^b'S^'=hmak^%G>turn^!S2^*EW$"O&-^*ge^/"d^B#;^*O'Bac^!!&^+2m^,2Q <<^#QH^/'S^)*7hs >> Hearth^.|l^(HV^2g?90,59.205^_%.Jeena F^"W3bow|r
.vendo^!0p|c#bBuy 4 stacks of^#[!238^"[=Sharp Arrows]|c#b. Equ^"Lmm as soon as^(M3^%MS^!7"^""TJeena F^"W3bow^(t.^9=B^+yT^:wW^+v3^hyE$"!w9^D#{1.^!|n4^"C%d^2jd, she ^>ke^;jl^vm(^Kk=max^"%B9^.Nf^*(SL^!\2^#%A^%@0bea^2J|56.676,59.489^')bazala^!In^Z+2azal^*pF606^*<0aming^!!/Bea^!I(^!#213165^,<m^&[P^#<U^I#W^&.d^###^)#+2^0"{9.9,58.8^#lH^#6I^/l:2164^!+u^#!>Rod^"h[on ^#qceWebwood Lur^!=V^(3Q6063^%glWebwood Lur^)<3^A#N^&.d^!##2^="{^i"E^#%7^%!M^&%)^/!=^+"T^&!V10^*dv^-!=^<kq56.142,61.71^`7"Corithras^!,Arag^)Ht738^*!}Crown^%-{Earth^&!\Corithras^!,Arag^(H(3^!'t^#!9Crown^%-{Ea^%LF^8UL60.900,68^+)Penala^`/_Denala^!.s^&Qb^*.1^2j_^'Qc^+Edhe Glow^"jPu^#8m^8UL60.900,68^+)Pena^v#L2^.0vMoss-twined^"9m^*K?27^@!_78,68.5^'q:on^!vj^#"fs^"pu^"+?^&Kc^*"N^!pt^%(%^!9l
.is^!K9TurnedIn 927^6dD^/!L2.6,72.2^',8^3z*^A+tNightsaber St^#IC^#=oYou must r^!h.c^!q5^!-\Pet Frame^!h:Dismis^!70r pet befor^"=Ycan tam^(gjn^!&J^'1/101,1^)&N610^#0~^/"A^#&?^"2VL^&YV^&#e^"7,^2?=564,56.74^`cnLaurna Morningligh^!E6^HNSLaurna Morningligh^'DUWarrio^1?>6.221,59.198^_'oKyra^!z*blad^!!&^HNSKyra^!z*b^*Ik^)Mc^+-P381,60.13^`/dJannok Breezesong^L"wJannok Breezesong^?Ez$"Z;p^;"m^>Ey$"Y8b$#:6N^9#I$#D2G^8/k$"@#I^#!D^Q!|^!fa^9!=^9#I64.7,66.7^''P3^W'EStrigid Screech$"9&T2^%%6Strigid Screech$"I#{^*l\^I"<^*-)rain^3!Z^72w5.83,58.31,4^'eI^)#a0.22,53.83^;!d^an;^3Q:^!&z^4Q<^!'A^>Sd^(341684^("6Elanaria^;S?^J6q^75!^t6@^%il2^"?I^%"2he Apple Fa^B2@6.308^"#y8
.money <0.050^`GCShalomon^%',^!bE^!&kT135145^!-|Walking Stick]^(-C^!h-e^#alis later. Sk^!ajis ^!"Dif^!,Uhappene^!Y+find a different staff^",;llect 2495,1^&%)Shalom^(ol^#~V$#k)-^JYH^G%v^1o!^,yp82.01,36.70,10^"OMravel^/k4^'!+^.yq8.18,21^bmFRellia^!l'enspyr^)S{^"9u^(dNllia^!l'enspyr^'sHRellia^!l'enspyr^(S-^!4@^&)fumor^')L^"!'^.yq4.96,9.01^_#i^S~d^"S!^:Se^>~2^#%2^8"C^'#u5^);5Grov^&j=Ancient^>#U1.21,17.72,8^&+I^(#>6.99,21.9^`#+Syurn^)gP^%/j^)(k^)/T^&,1yurna^)/t^);5Destiny C^*/L^4#J9.72,92.68,1^'+J^(#>6.65,85.93^&%4^.~N^_#*^f~N^%YKsticky^/1B41.2,44.4^11e44.2,39.^'&s^(1;45.6,31.4^11e37.6,28.8^"1%c#wCast^0@E^#;d^'@+^*?|^"5Y|r^!~Eame ^"~*^#sf98^!%U|c#wAttack mobs ^!.-it to learn^&@E40^!3wClaw (Rank 2)]
.unitscan^&>>^#5Y^!U3^.1A43.2,42.8,55^11e43.2,32.8,55^11e43.6,26.0,55^11e43.2,42.8
>>Kill^!?|Timberling Tramplers|r,^!?|Timberling Mir^#;ds|r^!?4|c#eElder ^'!Hs|r. Loot^"|'for thei^!5dl^"0u^*DV92^&OG^"!'^'!H^"DB^0!h^"DB^2!H^*\3Spinnerets^0"47.3^"">^3&n9,25.1^2"67.3^"">3^27e37.9,25.1,3^27e40.7,25^!vp^&!qLady Sathrah|r. Loot it for its^!bSSpinnerets^%6'eLady Sathrah^#5ecan spaw^!+K3^(8olocations^*DV2518^%DDLady Sathra^"gt^8=o38.0,25.2^/&L364^",:Pick Pocket]^#hZeSethi^!'d^%3M^/Kfbe i^&+&32^"*wStealth^",*to us^%LH364^",:Pick Pocket^#?feSethi^!'d^%3M^#"Twalks alo^#Gkbig tree branch^&KfAvoid figh^!h!^!+|ethi^!'d^%3M^!#3et him walk passed you, the^&+&32^"*wStealth^",*and^#!(364^",:Pick Pocke^#,+whe^!Y;'re behind him^+"*24^'JHethi^!'d^%3M^'~F^!>6^%."^&~:^!>6^5A[38.3,34.^'/nSentinel Arynia Cloudsbreak^`2Q^7""^(5493^!Ag^(HVEnchanted G^&f:^D"s^%4P^#,}harpies^0{Q33.619,29.819^)+(Bloodfea^!Q=Harpie^:.NBel^(*GBloodfea^!Q=Matriarchs^&*0^&(b6052^!#yHea^!-5Wave^-%06048^!#yLight^!NFBol^&#hich does a lo^!B&damage. Try to burs^%.F^!(c^).)37^%#6Bloodfea^!Q=Harpy^"#4Bloodfea^!Q=^#)0mob Bloodfea^!Q=Sorceress^"#4Bloodfea^!Q=Fur^1!mWind Witch^0!4^&#z^_)m1.54,31.62^'G7ist^`IOi^!"=^",2This^"L*start an escort que^""=^&'P^):yMi^&2{^_)f4$"G)"^&A\^!:y^%>#Mi^&2{^C,trequires^9,<^&"z$"+"G^.MP^--.^A"o^&#{^"F|^&@i^&Fj^"!'^*LZNessaShadow^!VQ^ZLF
#ah^.BO56.245,54.039,-1^.BO56.374,51.820,-^ZDy^!>Bf^&"" Auctione^#h%Buy^!5gfollowing items^!15a instant t^"%cs at Darkshore shortly^5Y[wish to not buy any^!!d13397^"0CStrider Mea^"8hT13391^"0CDarkshore Grouper]^'Wz5469,5,217^!;2^%Ww12238,6,114^!l7^%LTuctioneer Tolon^'LVuctioneer Golotha^%"V^"28^=#C70.679,45.37^'_cMydrannul^`,+ydrannul^)u734^)`i^!#C ^(#>^"B`abandon 92^"35b^"!0T^!LAss-twined Hear^5in^((u7.305,34.606^_"T^%fO^(+l^%fb^%+W^.fO^'fO^'fi^)V6Vorlus Vilehoof^.im^&87^5ZE^)Bq8.7,62.2,^"LZ^&)awar^"F>Vorlus Vilehoof|^'l=^6id47.2,63.7^)7ZVorlus Vilehoof^&78hi^"7,hi^"B/Horn^*4|168^&EMVorlus Vilehoof^.im^tZF^C(;^.&\^u'p^*~V^5"<^)g&^(Uy5.38,8.4^aewathrengyl Bearw^#|3 on^!.8middle level^&'%593^*WKBac^!'8^0cfathrengyl Bearw^"zV^&)G0^*}zBody^!M(^'(I^1_U814,9.255^~_9^md@^)po^zcI^*="^'";40.377,8.545^'sUocaste^`s:ocast^)g2^%y3^&8W^7y"^cbI^,`G^sab^*g#^/f"^3nH4^!n2^(zZ^0lV$"!n+^+#J^1l+^@/76^!eG65.58,3^+.a^%1?fTurian^(1'^3#!6^!eG65.58^tn,^%*zsecond floo^2vE641^!8sBalanced Thr^":JDagg^*8\2946^(8*Turia^"c=^_kY^tjW^%(0^#iT^'-8^-iC^7ju^'i`2^)Ca^#[o's Sacrific^#Qb^1kW,85.8
.use 8155 ^"J-U^&Yu56^#O4^#[o's Sacrific^%O!^!N# fountai^+5m2520,1^!!&^%==en^02/$"bkE^&&n^"%z^%&_^5%k^78f47.95,68.0^`'kFirodren^!&Gcall^!G)^%m0366^#+Nin^#VA65^#Varbalism^%EF6065^#Varbalism^"#Vis ^#Lh^!~Ng^"ST5^##~4187^!#q^!3~roo^#V&^"Fe^!71 15^"P9 later. You can un^!la it afterward^!db^#"5Firodren^!&Gcall^#l"^'2I/^#:c/^"!6^1:Z56,46.7^`'kIlyenia^!&Gfi^"2Tskipgossip 1186^".a^"%|^!GH^"%mStaves
>>I^"K{have a Staff i^!eTr bags, equip it^09K^)!-fir^''I^%Sj^*1~FlyDS
+|c#wEqu^!L,^&*y14^"%BWalking Stick]^"+/2495
.itemcount 2495,1
.itemStat 16,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<4.19^=8H58.76^!v,8
.money <0.175^`|(Ariyell Skys^!Ge^%WV^"/Bnd equip^'/>489^"_2aminated Recurve Bow^#g~bBuy^&f@8^#*lharp Arrows^)4k50^!d+^&?;^,"2^?Fb^2#4302^!oa^|"s^&%p5^"kmQuarter^"'0]|c#b. ^"%{it at^%*E1^"06^"4f854^)PC^-"3^?Fb^2#4202^`(l^N"4346^"zCutlass^!*Pb^#Qwcan't afford^=%T^)#s^*W=^2#V^A=t30.00,41.43,1^*=>hrough^!6<purple porta^!LiRut'theran Villag^*7D^(N}56.25,92.4^`b(^-Ta^)Bn^#To^%3Z^.Ta^%#b^.Ta^(Tz^)G{The Bounty of^._p^.O&58.399,94.01^`SDVesprystu^"5Z^&#D^*N`^6"D^%"zVesprystus^)"`^)JUFlight to Auberdin^%ts^";f^"1t$"!"&Vesprystu^!5Zfly^(b->> Fl^!p=^&`v^&"{Vesprystus
]=])
