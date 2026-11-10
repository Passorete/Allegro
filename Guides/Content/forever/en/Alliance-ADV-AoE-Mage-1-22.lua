-- Tempo Suite · guía de subida de nivel. Licencia: Guides/Content/LICENSE.txt
local _, TS = ...
if TS.Guide.lang == "es" then return end
local faction = UnitFactionGroup("player")
if faction == "Horde" then return end
TS.Guide:Add([=[

#forever
#disabledungeons
<< Human Mage
#name 1-10 ADV Elwynn Forest Human Mage AoE
#version 2
#group ADV AoE Alliance Mage
#defaultfor none Human Mage
#next 10-11 ADV Dun Morogh Human Mage AoE
]=], [=[
step << !Human Mage
#season 2
#completewith next
+In Season of Discovery, you should NOT start outside of your race's starter zone as a Mage, as you will be unable to get your first rune here (|T133816:0|t[Engrave Gloves - Ice Lance])
step
#completewith next
+You have selected the Advanced guide. This is the fastest guide for the fastest class in the game (Alliance Mage). As such, there will be a lot of niche mechanics used as well as highly difficult AoE pulls. Stay persistent while you learn! Good Luck!
s^4%0.goto 1429/0,-146.20,-8999.660,50,0
+|c#wKill |c#eYoung Wolves|r. Loot them until^!!9^!#o10 copper worth of vendor items|r
.mob Young Wolf^"%2.goto 1429/0,-136.52,-8933.53
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |c#fWillem|r
.accept 783 >> Accept A Threat Within
.target Deputy Willem^"%2.goto 1429/0,-112.54,-8899.21
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |c#fDanil|r
.vendor >> Vendor Trash until^!!9^!#o10+ copper
.target Brother Danil^"%2.g^+%v9.61,-8910.09,15,0^-#&62.6^!%d02.59^_"cMcBride|r inside
.turnin^%#cTurn in^/#Q^%#i^(#_Kobold Camp Cleanup^&!?Marshal McBride^E'u64.25^!"l1.80,10,0^-#&74.32,-8880.92,10,0^-#&88^"'F868.89,10,0^-#&80.56,-8862.87,5,0
>>Jump from^!)hstairs to^!)hrail^-#&88^"'F851.76,10 >>Travel toward^!"&Khelden|r upstairs^2'}^+![^_'1^&!3
.train 1459^!&.rain |T135932^!1@Arcane Intellect]^&%B^#!3 Bremen^E%*^@"n^@#6^@#[^++_^5!K^&*j$"7+t5261^(%dEagan Peltskinn^(.2^00)^>%i64.64,-8924.9,7^/#D81.6^!/\50.37^V3%5^;2C (including^"7[armor)^D2%^v/b>>|c#bBuy 10|r^!&J2794^!&ARefreshing Spring Water] |c#b^!)'hi^!!K^3.d
.co^!&1 15^!%67,1^H.063.21^!%>9.12^_"7^!(g^!-=^"2h^%(w^%2Y^0(g^#)!3^)7)^"'( Across The Bord^((U^/(g^5(;>>^%'7l^+'. an^!*DlTimber^2')^#<Iir |c#lTough^!%u Meat^!#`Focus o^"<2|c#l^+'.
.^%(5 33,1^.&#^!&"Timber^(%u#loop
.line Elwynn Forest,47.01,35.68,47.70,35.04,49.81,35.14,49.82,36.23,49.18,37.16,47.01,35.68^,"&96.22,-8765.43,3^04(20.17,-8750.61,3^04(93.41^!!D2.9^3!c93.75,-8778.16^2!;71^"+K799.68^1!;^1!p^'&4e^#8!Vermin^%*T^"-/Level 1^!-*^#8!Vermin|r if possible^*#j^!);mob^%8"Vermi^%2?^7#-9.32,37.91,48.24,37.88,46^#"929,45.69,39.05,46.03,40.91,48.04,39.55,49.32,37.91^.1\6.4^!1m17.04^2!;38.9^!(d16.35^1!;67.4^!(d02.69^1!;50.4^!(d43^4!e62^#(f86.4^2&}131.97^!335.00^3'B^0"c$#",*$"1.m33,^*-S^V,{$")1S^m6Q^:5_15^K5=$"+Ei^)"v^2D%^#3?15^(36Investigate Echo Ridge^'3A104^(36Glyphic Lett^("O^3Cd^90025,36.41,47.39,35.77,47^!)?4.06,46.29,32.42^!/g5,32.77,50.11,34.9^!/h25,36.4^.*'04.5^!3[82^!0/^0-c09^#4'67.5^34?08.0^!2o27^43{71.23,-8689.97^34e1^"/H698.07^1-e203.8^!2o49.22^2-e04.5^!3[82^!0/^32cWorker^++o^"&j^(1TWork^&8S$%}1;.xp 3+11^!I| Grind to 1110+/1400xp^33)^+8|^B2t$"lD}$"}.T^",'^%,K^<+v2^)H9Skirmish at^*!M$%BY1^%i8^7Vp^pTK^#7E^#1K^%!d^.1=^"ST16^,SJ84^"g2Frostbol^=S#^&oC$",#H^%ai762^!-{^%(?pell Research << ^!oO$"7";$%BYk18^('+^#1!hood of Thieves^:\P^'vv^!8Z#label CALEENCI^,%HRedBurlapBandana^-:588.51,-9068.87^.#%388.47,-9001.28^+9HDefias Thug^3Fi^!&%4939:0|t|c#l[^"&}Notes: CALE ENCI]^&LGNOTE: Y^2uK^!&7^#27^Att |c#w^!qe^#uOcan only^!u7a^#27373^"%zComprehension Prim^#1mwin^/uzing^!ud|r^'w+^'1@203751,1,^!'0^%8zDefias Thug^%,3401760,1^!'9^',g^('3requires^G&z^",1401760 ^"#eUse the^#"G^C%1^!"!to^"wG^H#:
.use^#!C
.itemcoun^'!D^)>[^#'"^s&`^;&K3^/)}335^!A.910^!<d3^/)}376.6^!%t73.73,3^/)}^-%z3^/)}333^!;-9028.59^"!=^7DJ51^#_C29,52^!CC8.75,53.8^"CM9,54.58,49.02,55.15,47.86,54.76,45.96,53.81,44.79,,51^#_C29^-"q39.5^!!G80.4^2Bs^("b7.9^2Bs332.24,-9052.6^2F,358.96^!!m4.1^2B)378^![P9047.3^2Bs365^!AG9003.3^2F,332.2^!iY7^"HU^0F)39.5^!!G80.4^.T4^<+O|c#lRed ^"#g ^##a^,D{8^1(+^"*voptional^.3#$"#*N5^?)F5^?)"5^?(Y5^?(450$&*1V^0).$"p3}$"+<3^%HM8,^*HE^5:l^#;%^!?,^%:tounty on Garrick Padfoot^'Y590^)p8Milly Os^!vM^GyMLaborer
+Equip^&%\5145^!"`Militia Quarterstaff^#2O1159^)&)1^!P,^"&)Stat 16,QUALITY,<7^"&)Stat 16,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<2.7$#D|c21^;P"^?D=22^"C*671.45,40 >>Go^#NO^!!Nmin^&`H^!7u^%!`^-%j0^"0s649^!s<^0By41.69,-8607.11,4^0By50.71,-8554.57^2!698.26,-8535.36^1!6209.37,-8560^"V@^-b7^#"'^+5O^"#E^(Zo^%"'^0&o224.3^!M&0.37^`V=illy^)Nc^#)H^%*G^,):^')P^)f}^!):'s Harvest^'TD^*)9^0#*Harvest^9:t3^#zb^":K82^!:C8,54.43,48.10^!:12,49.58^!9h5,50.68^!:12,49.58,54.43,48.10,53^#zb^.9M327.73,-9034.1^2eF29^!ft^"9a6^3=H53.7^!=z52.9^3cp356.88^!<>7.1^2eF333.63,-9112.6^2j8356.88^!<>7.1^2eF353.7^!=z52.9^3cp327.73,-9034.1^%eFxp 5+117^!0D^(c375+/28^'c!^/;/^/)y$"N"S327.73,-9034.1^2eF$#Z'O>>^%=P |c#pBuckets of Grap^!}h^#|oground^#<oThis has a 5 second cast time^+|U904^37b461.0^!?[56^"+i^&,n^,5T^&=Uhi^'Aa^#5T's Head^*,S6^%,C^-5T^)/%$&a)U$"3)W$&V&[^Y5#$"3<74 >>^*:y^):A^':`5 >>^#:M^!'V Manif^<::$"2Gj6,^!tl^&FI^7Ep^7E-^,=j$"+vM21,^*A>^5|!^#&(5^)@tReport to Goldshir^b{h71^"Hz908.0^3o<84.38^!"*1.5^3oc78.8^!'I8^!+h^4oa6^!p492.5^4zq2.23^!"*7.31^3z&5.08^&Hv^3p*6^!\"8886.94^"o;^!Ek^&wJ^,">81.6^![202.1^#nu ^/nmNeals^4nQ81.6^![202.1^`%#^%"2^(,k5^!*A^&z!^3,)^%Ls^!"2^7mA^'WN^>&~5^!&M^"&.99,12,0--c:1429^!2f9,41.58^0%V4^!w(91^!#(2,0--c:1429,48.975,41.146^.#C4.39^#w'07,12,0--c:1429^!f062,40.633^."&2.99^!wJ7.62,6,0--c:1429^!2210,40.095^."&9.2^!#S70.74,6,0--c:1429,49.691,40.23^1#k9^!O280.99,6,0--c:1429^!2295,40.673^0#C^"O376.80,6,0--c:1429,49.324,40.492^.":0^#%`62.66^!){^)!7436,39.881^.":8^"*u851.58,12^"Q~down^")l, then t^.)<Khelde^%~~|r
.isQuestC^%9C^!a(^6',^-"98^"*u85^!%w^\(YKhelde^%~~^/.C^!a(^*.-^!__Researc^'YaKhelde^&~~.isQuestC^%9C^!a(^2@n5.90^!j04.80^_(ZFalkhaan^({O2158^*3Ost and Relaxation^&"t^%!8 Isenstrid^2Uh74^"kq465.52^`\uugh^"!2^##>^"3Q^%#.^23D^%bN2^(3OThe Fargodeep Min^/32Dughan^0"A33.14,-9460.75^c7+iam|r through^!?twall^%hDente^"j!Inn^'bP^!#3^#3K^#UuCandles^&"tWilliam Pestl^82vhome >> Set^"g[Hearthston^!o*^'%f^`(zrley^24z16.20^!#[2.6^`#QFarle^)>_2158,^!%O^'%z^0'n^#c;29^!@<^)c1.^!cLBuy^%cz81^"fjIce Cold Milk^"cMdown to 2 silver^!&.^"!nInnkeeper Farley^1#v4^!/Y9472.99
>>Jump onto^!"BChandelier^(,k
>>^)"{Zaldimar^0"f^#l,e^!c6T^!l)^!!0class spells (Fireball R2, Fire Blast)^&#;^%"" Wefhell^#Q4^+-72.81,-949^#SC^Z&ZRem^!%t^#)947^()0Gold Dust Exchang^'+3Remy "Two Times"^1(YBoarMeat1^)S?Stonetusk Boar^1|HT133970^&qaChunk^!L(Boar Meat]^"K@^"i!769,4,8^&QKStonetusk Boa^#'&^\&\Bernice|r^!%M^!@Fa^(.08^!%3^#),Lost Necklac^'+3+"Auntie" Bernice Stonefield^-*q8.47,-9889.69^'"!^)4!Princess Must Die!^-!12.43,-9894.99--c:^+Pw34.660,84.482^'!WMa^)!<^5.W^/kJTunnel^!k3^.%,c#l^&&:^'"1l^+/%^*Q@47,1^)YW^&zy^#/%Tunnel^23?38^!D"9923.6^`G*B^,Jc^"!u^%+[^,!g^%!}^)uGPie^!#~Billy^'?:^!I\Maclur^+m`^'%S^+#G7.40,-10014.14^`M!aybell^(<B^#!t10^)!kYoung Lover^'4lMaybell^+!@^*#G65.17,-10008^bFLJoshua^*w&as much^@0m^#5Hcan afford ^0vA2^!9y^+v+^#!LJoshua^,!@^:&9$"<+6^*&D499.72,-9930.05^/-?29.840,85.99^`3YTom^"2q^#)`^#'%^%)O^+&s^%',1^!UJ^#&{Speak ^!"VGramma^&##Tommy Jo^*.W^!!&^7a@31.15,8^!z433.08,86^!_73.51,85.22,32.17,83.88,31.15,85.3^,IG454^!|A9915.3^1\!387^!z<9944.9^1_5372.34,-9912.07^0[1418.85^!.61.06^0[1454^!|A9915.3^#\!$"G"K^:5Z^l7F^!L,|c#f^"&t^/Iv^"0@^%'N^,03^%0G^)Z~Bac^!'s^+0+^Z5{^%'`^"'0^(IW^-&}^&.;^)9sNot^!AJ^#B6^'4/^"&t^75h22.71^!#%0.59^"!'$%"3m^*M4^,'V^%'m^-AYtoot^'2z^07a$#V5<.itemcount 1179,<8^1%-^"LG^*H/81.79,-9843.79,15 >>E^&JZ^,LQ^0%,Goldtooth^;#p^%#/^%#eMin$"7#T^)!6^!">^*>N^0#v79.36,-9811.3^"d8^,#q5^!tO-9789.40
^%#Lone of^!#Elarger open spaces in^.TP^'!D2^&y>^<dj148.82,-9763.71^!b{^,#q32.16,-9752.60^!b{^+#q87.04,-9745.65,40 >>^.gDe^&"{^%O6^#>H^((F^)#o87.04,-9745^"Nq^&"m^&"{^&"8hi^'",^#.3's^&?9^*!Y8^!!Imob^("|^=529.14,82.87,39.16,84.79,37.8^!:Q40,36.76,83.19,38.02,81.70^)!>^-'[6.9^!IB57.68^08a176.2^!9202.12^08a223.09^!8D6.24^1{+259^!fQ9865.09^08a215^"O_830.6^2{,176.9^!IB57.68^.8;$"w)g << ski^@&&02.31^!'"7.78,-^,D<86^"94756.30^/!:0^"0Y740.56^.!:141.88,-9794.03^.!:150.5^!>c25^!)j^,!8117^!iU9819.95^.!:135.98,-9775^!Ys^,!8171^"5{339.44,30 ^!2kwPerform a Logout Skip^#;8^!,\cave by jumping on top of a shredder^!jk floating log^"jl crates, o^"0Aminecart light^#;8^!,\cave^#jklog ou^"[Zback in^%2nwAlternatively, run b^#4g^&`'^&*7^0!lsubzone^#4ORetur^!ZU^'`'$",Vk^#;a^"_5^&z>^0_'^%_<^)g|A Fishy Peril^<\q$"0l%^!1;^&;QA Fishy Peril^&;;3^)YaFur^!yyConcerns^&;c^"j?^%;P^1j2^#;97^)OOThe Jasperlode$"wj%^%#n^*%V^-mq^%n*^*NOhipmen^!p[Stormwind^(O'^*'y^.EU^&NZ^)pAC^"Iping Kelp^:mc$"(kk^'?N35^@?=^0>c^->H^%Iq^!=s35,432,1^Ii,9.6^""C^!Lp^_BOrog^(>Y^(EK^##U3634^!#ISmall Brown Pouch^/#7^%Fvrog Hamfist
.money <0.05^C>a34.63^!!}6.28,10^.Q67.1^!,V56.10,^"&MExi^!7%^!(#^0|.215.62,-9390.60,50^-8--237.83,-9438.28,50^-8--292.3^!,V42.91,50^-8--342.3,-9391.75,50^-8--459.6^!,V02.63,50^-8--421^"9+478.7^!{j^&7aMurloc Streamrun^"70^&7BMurloc^47-Crystal^!&6 Frond^&0DBe carefu^!.0^8".have^%*N307^"*Cncreased Movespeed]^(<411^!)Mmob ^0"*^";k^"!f^C&o-604.70,-9188.53^"%q^'I"^-/}^0%[588.39,-9130.9^1CZ-570.68,-9116.32^0CY-560.97,-9100.58
>>Follow^#7#ddle path^%E;cav^!zU^)!-^!.0^(=7Geomanc^"!uca^!<d|T135812^!'`^%s~^!'Fw(Ranged Cast: Deals about 30 damage)^*<E76^ED[^B#{^?%?609.91^!&%6.91^#O)^%+i^@%g1032.06,-9610.2^`S6Thoma^!BF^#2|^"7)^%2l^/6y^%70^)T+Fi^"\*^"msGuard^'3M5^)2FProtec^"+gFrontie^'-7Guard Thomas^C!G-1063.8^!)A94.980,4^.D(-984.06^!+|7.950,4^.D(-950.05,-9347.3^#*I^#)5a^#)1^"jV^"Lm Be^!fC^!:#see^&.gProw^"I:^((N52,2
.unitscan +^"jV^"Lm Bea^)(O5^&,w+Prow^3\g-986^";4335.^!kaClick^!#)|c#phalf-eaten body|r^!CUhe ground^#)pThis has a 5 second^!)@ tim^!ML^%%>^*8i^:#\4^)<}Discover Rolf's Fat^2U_Bears^-"F198^"'&350.09,7^0!4^"jV^"Lm Be^!fC^!:#see^&.gProw^"I:^((N52,2
.unitscan +^"jV^"Lm Bea^)(O5^&,w^9&Z1289.2^"D@9.^!5)^[FOaele^!CJ^%*=5^*#QA Bundl^!Y-Troubl^'A\Supervisor Raele^#7L^2fF^%4H^!%~Bu^!?B Of Wood|r a^"*"bas^&Y-trees^E%U^'!4545^%.:^,"q233.96,-9224.41,^"#Q^.U~p^##;Corps^!%1isOnQuest 4^#8a^,"q233.96,-9224.41^%"J^#&#^%3eLurk^14e Forag^"/>guarding^2"T^"#nYou may^!9A to kill^!a'^!N>reset^!9w^69m^'!M^!#P^!9909^!qs[Backstab^#4nMelee Instan^&4[d^!&.^#4H^"f?behind)^8!D^)5/9^#B-Drink Minor Potion^#4nSelf^#4aH^!4Vfor^#4Q65^(4H^-,"^,"N^\+[^#"j^#*p^2*;^&G~^)E*Repor^!Ds^*/U^6Zo80.48,55.18,80.88,5^!uY79.68,5^!Z`80.86,5^"|V^(!,^)!979.76,56.7^!Y~15,60.03,80.24,61.46,81.27,61.59,81.58,62.6^!ae79,60.12,83.25,61.12,83^!!79.19^!ap7,59^!|U^'!8^.)#57^"/J216.7^1{6-127^#jq186^3a@-1230^"2(150.3^1{Z-1271.1^!=a47.1^1_f-127^#jq186^3a@-1257^"/J216.7^1{6-1232.92,-9251^!4E^/_d-1246.46,-9329.03^0_e-1249.5^!W)62.13^0_e-1285.3^!Gb65.1^4#k96^"Fv38^"_v^0!9338^"Fv331.11^2!;354^#9~54.26^2!;362^!aB9309.5^1f%-1302^"?K309^3fp^4"f$"L1<^y3@^#)H^%2:^'U{^O2)^"p?^2;b222.4^!@,31.7^`SESara^(8J83^*.ud Linen Goods^'!Bara Timberlai^2O7106^!'T-9618.58^/%n^A@v1093.74,-9665.57^1@=1125^"N071^#5c^0%n15^"%V778.29^1@=1295.7^!h618.34^1@=^B@w1093.74,-9665.57^1@=1125^"N071^#5c^0%n^O#(^aA/^"*\Deal 51%+^%7w^"&l^3@}^/@[^#j.pu^":Mm to^%+7f^&`Y^"BF|r^&9?^!S(more efficientl^!gM^,@E^,?u^&@6^0@,mob ^9?`$"#Iy^"Gw^%(Y^4Gi^"(i^"4p^%(Y^.4c^&NK9^)H2eliver^#!)'^#!3^'f%09^2:lGryan Stoutmant^(.<^*MF.xp <9^40#$"s"w^&NK9^)H2eliver^#!)'^#!3^9MO^6:F70.45,76.94,68.68,76.69,68.23,7^!uG67.8^"tp6,68.49,8^!1w70.71,81.48,70.6^!9&66,71.51,78.96,70.95,77.25,^"yw7^!7?^)!-^("6^-P(09^#{f20.42,4^/c&848.35^#.864,4^/c&832.73,-9739.87,4^/c&817^"u;808.84,4^/c&841.76,-9853.28,4^/c&918^"u;825.51,4^/c&916^"88806.53,4^/c&946^":>767.18,4^/c&927^"<m727.60,4^/c&94^#&7716.49,4^/c&927^"<m727.60,4^/c&909^#{f20.42,4^(M*|c#eDefias Bandit^4b*^'2=Bandana^%1z^!1JT134939^!I"|c#lWestfall Deed|r]^#2MUs^"~'|T134939^!I"|c#lWestfall Deed|r] to star^"*pquest^*0n83,1^(o&972,1,184,1
.disablecheckbox^"0.^*!O^)Ly83^*9lDee^%GcUs^"~'|T134939^!I"|c#lWestfall Deed|r] to star^"*pquest^(8L184^+wClbrow's Deed
.itemcount 1972^3,G890^#&s80.1^&36^"1pinces^'!Bher^!!4^#1JlBrass^!qYar^&2ORemembe^#12te her using^"~fenc^+<'88^%QUPr^"";^3Ad^v?;^#0S^">7^'0E^C>(.is^!%UC^'&I^!"p << ski^'"l33^!2+779.67,-9608.23
.zone Redridge Mountains^(T7into Redridge Mountains^*%\8^!"p << ski^2V5+|c#wC^"P_ly f^'iProad^%18Ariena|r. Avoi^"7hTarantul^&'l|c#eBlack Dragon Whelps|r en rout^!!;mob Black Dragon Wh^!y@mob Tarantula^!"p << ski^'"l^"%H2234^#@m35.21^_'F^%"P
.fp^4%,Ge^"*S^0%+flight^!o8^&&3^""P ^!=0feath^%;l^1hnh^!#vHearth^!8joldshir^1kj33^"/&460.7^`~VWillia^"zC^"&W1^"w|^%&JC^",2ing^!tH^'*E1^)*:The Escap^'8SWilliam Pes^&~~^\'EDughan^'"2fArgu^*pQ^!;s^&Zn^5;e^#<E6^)"uT^0qy^%"U2^*;tWestbrook Garrison Needs Help!^Z?(+Marshal ^"!1^+%174.0^"M:5.52^)?(^)ozElmore's Task^&"4+Smith Argu^,KA87.87^!mv6.6^1bP37^!-N10014^"/@^Z!pMaybell|r inside^(#%^!"J^%"p^0">Maybell Maclu^%%8^`"Y^('~Berni^"4&^%2I8,^*2A^%3h Must Die!^)%W Stonefield^-+'2.4^!<K94.99--c:^+@w34.660,84.482^'2K^*p/Goldtooth^-+'8.47,-9889.69^'#U"Auntie" Bernice Stonefield^"!'^7A'31.15,85.36,33.08,86.64,33.51,85.22,3^"a*^!`{31.15,85.36^+"{454.25,-9915.3^1WL387.26,-9944.9^1Wu372.34,-9912.0^1Z}418.85^!#u1.0^1_}^3"0xp 9+482^!Z"Gr^!vuo 4225+/6500x^#41^!#Ltusk Boa^*nL184$#>#B418.85^!#u1.0^1_}^3"0xp 9+482^!Z"Gr^!vuo 4825+/6500x^#41^!#Ltusk Boar^.;d<^1;O694^"%~662.79^aZ{iner^(-D^#3"^%+g^=2p^#+3Deputy Rain^%8'^\!dFarmer^&B>^(-WVer^"9/^#1=6^-5aForgotten Heirloom^'/'^"BJ^&~G^-B<^%+3Farmer^&B>^':96/0,918.42^!IW1.50^'N4^!3L^(2y^!B{Stew^'1?5^)nYPoor Old Blanchy^':96/0,919.82^!IW2.90^'+5Verna^&B>^2'/^\!d^q&@$"E#}^5"2^9"O^5>*>>Ope^"vq|c#pSacks of Oats^-vv^1LBHandfuls of Oat^'`T^GjF151^%H#^\!b^##uSalde^&:F^!_c^"Jslma^(;,^#%z9 >>^('>Killing Fiel^(J@^%&t^#!4^+%71055.27,-10128.70^'@(^*?H^3&,38^>&72^!B)^#%jGor^"/EL^!?iPi^(=uSalma^%!5^+%71041.97,-10112.1^%OP^1#n|c#wBe VERY c^"H# of^!G7Harvest Watch^!e`^&G;Harvest Golem^-F}^)%51045.12,-10508.80,20 >>^#H}towar^"'\^!>)|^e-"^#!o,^!!&Danuvin|r,^+(!Lewis^0A"^"D7^/d?^0C}^%+o^)%aThe People's Militia^'%?^0C}^:"I^(C2^)%aPatro^"'C^%%z^'%?Captain Danuvi^7%)511.13^'-D18^)+fA Swift Message^-"K21.6^!Ay500.61^'%?Quartermaster Lewi^,Qq^#"B37.0^!#o628.27^_!cTho^)3l^%#>^'|,^,#-^%#E2^*#<Continue To^"Owwin^'6bTho^8Oj$")"4fly^"Ow^!q">> Fly to^"Owwin^'6bTho^8Oj^#"453/0,532^!t'8863.09,2^)bk53/0,599.55,-8811.28,2^)bk53/0,613.93,-8833.07,2^)bk53/0,620^!bS8859.6,12^(<-53/0,625.49,-8857.89,^!&W^/(yMorg^'(b^%"553/0,625.49,-8857.890^`K~^%!K^'(!,^*'sShipmen^!,s^/%1^"!L^*Su^+!>35.4^%#G81
>>^)%aKeldric|r
.vendor 125^!IJ|c#bBuy|r^"dq830^!dhLesser Hea^!+.Potions] |c#bfrom him (if they're up)^!(%^"%%Keldric Bouc^%Ve^9\,^+!>86^!An8815.41,^)~}^"!684.2^!#G20^!|{^.",87.46^!##8.01,6^-",854^!848965.28^""/^"06Jump up on^#y,torch^#y=drop down to get under^'&b^&;>With Shadows on "Fair" or "Low", get i^";smiddle of Derek^!!2Dinosaur's feet (the ^!`&er part o^!#g dirt) just befor^"joblue void^#!(walk stra^!`%forw^!~i^,!k61.95,-8990.47,1^34mJennea^#(?^.ay^"!b61.95,-8990.47^,%yJenne^"fFr^!Da^#d\in your class spells (Frost Armor r2, Frost Nova, Polymorph, Conjure Water r1 & r2)
>>Total Cost: 15s
>>^&h@you may want money^!;Y^,%, (3s each), Bronze Tube (8^&!8and level 5 food (20c per 5)^&*Z^"#< Cannon^K*@893.^!uN21.93,6 >>Go through^#Aveen portal^C0t610^#,,09.04,1^20801,-8797.84^1/,03^!N28769.42^0/,573^"0F741.37^0/,473.05,-8699.0^1/-426.4,-8^!zD^1/-382.04,-8702.11^5.eOs^"+h^/,A382.04,-8702.1^-+~Os^#+h^%--^#3E^'cb^#94^+2g^&9L6^)9BDungar Longdrin^'dP^!!C Strang^C&7450^"#W644^!"?^)U"^##<9.91,-8639.81,1^)U"^"#b14^##408.26,1^)U"^"#b07.6,-8541^!"e^)U"^#/+3^!SK8397.0^#.N^,/35.18,-8387.13^5"<Grima^!-a^02@85.18,-8387.13^,!SGrima^!-a^(?/^*_F^,d`^%Cy5^!`o^#9=^!-hpike^!N[^!gH^'I2Grimand^#da^22A^!%a-8342.22^,"cBillibub^(7`5519 ^!3UbBuy a^#7B3024^!77^(.*^,6yif its up^(6VBillibub Cogspinne^*Zv4371,<^!{fney <0.0^"w*^?<i22^!CP8352^&Fq^%wW^#43Deeprun Tram^6'#^!vcRid^"2,Deeprun Tram whilst spam^!L~ing^#7B2794^!77^,/92]^%`Qabel Mont^'T&55^!y/317.71,-4839.48,30^!4F^+9>nty|r after tak^%|(tram^''e6^+'Weeprun Rat Roundup^(8Tnty^%LGUs^"#S^!'2942^!"~Rat C^"M_'s Flute]^%To^!KS^'!>^"K2^/%-^'Sk6661,^'GF^(!?
.use 17117^%LG^0")^'.4^#!M^'tJ^9!=^!"Tzoneskip^(C:City^#(2^!~pIronforge >> Enter Ironforge
.is^!Z=Available 31^#Z5^,"O249^!p!4793.3^-.K^'&E^)'P175^k'AGearcutter^=&Fis^,#G17^%lD^8+e^##&66.48,-4749^!iK^*7E^##&11.92,-4728.00^")'^,#/170.41,-4754^&)*^,#/152.3^!)121.12^5=+Gryth^./{^"#&152.39,-4820.9^!vC^,Qath^!I7p^+#lGe^![N^(#lf^!>B path^(.?yth Thurde^"9+^:+g^"#&101^""z864.81^")'^,#/062.10,-4815.100^,G:^"#&036.48,-4804.50^,G:^!#&992.68,-4742.0^-Ga^"!D31.8,-4627.5^-N#^"!D28^!}J4614.51^5%qDink^3%P928^!}J4614.5^-)iDink$#dA|Dink^D#%92^!=G-4636.72^,!0^!!D892.19,-4770.42^,!0^!!D874.8^!!a^")w^!!/^!D5^"`s^"Ikuilding^-!E57^!C#4840.69^5'9Firebrew^%&z^#5EIFHS^-!E57^!C#4840.69^,&OFirebrew|r
.hom^!*USet^"&(Hearthston^!?U^(0G^#"YInnkeeper Firebrew^1"LBankDeposi^."574.89,-4902.21^"!'^-(D7.66,-4886.49,30 >>^"0M^+*KBa^%"N^-(D7.66,-4886.49^-9Paile^!1ibankdeposi^#-~1611^!v,Deposi^"*Mfollowing items i^%Kubank:^!QV^4/!^#!=2763^!!2^!Df's Crate]^'>6^!"3^"|\^#eC^3NJ^#.V00.9^!('74.62^&"e26^!&Q09.64,-5049.56^"'8^&Qyon top^%O|side^!n~the vault. Logout^!Jf to Dun Morog^!0\^E62833.45,-5021.4^-.j26^"/F45^!(t5504.30^#6YDun Morogh^!6Gxit^(%_]=])
TS.Guide:Add([=[

#forever
#disabledungeons
<< Human Mage
#name 10-11 ADV Dun Morogh Human Mage AoE
#version 2
#group ADV AoE Alliance Mage
#defaultfor none Human Mage
#next 10-12 ADV Darkshore 1 Mage AoE
]=], [=[
step
#completewith Rudra
#label Dirt
.goto 1426/0,-1145.04,-5504.30,40,0
.goto 1426/0,-1219.90,-5422.55,40 >>Go up the dirt path
.isQuestAvailable 314
step
#completewith next
#requires Dirt
+|c#wKite |c#eVagash|r down to|r |c#fRudra|r
.mob Vagash
step
#label Rudra
.goto 1426/0,-1304.61,-5513.82
>>Talk to |c#fRudra|r
.accept 314 >> Accept Protecting the Herd
.target Rudra Amberstill
step
.goto 1426/0,-1279.49,-5392.01,0
.goto 1426/0,-1289.83,-5669.780,40,0
.goto 1426/0,-1291.80,-5706.89
>>Kill |c#eVagash|r. Loot him for^!"~|c#lFang of^#%9|r
>>^:%m^!"~|c#fDun Morogh Mountaineer|r south of^!"~ranch. Make sure you do 51%+ damage to him|r
>>|c#wRemember to get The Tundrid Hills explore xp and pull^!"~|c#eSnow Leopard|r to^!"~|c#fDun Morogh Mountaineer|r if convenient|r
.^%&4 314,1^/%>^T#|turnin 314,3 >> Turn in^P#,^+&5Ghilm^"%oRemember to save|r |T133970:0|t|c#l[Chunks of Boar Meat]^"+Pwyou^!&-for leveling^'!I1:0|t[Cooking] |c#wto 50 later|r^6,?^,#D465.16,-5548.96,5^0(m533.1^!(|38.92,30,0^(+t^%%[Ice Claw Bear^+%EIronforge^,%-(m^&&gto deal^-&Uget credit)^&&ABe careful as they cast^#!I5853:0|t[Ice Claw] |c#w(Melee Instant: Deals an additional 4 melee^#&O)^%+DIce Claw Bear^#!~sticky^%+1^"!h^,#D566.62^!({4.86,0,0^,#&^!!h^!"mrain 2550^!"[^!!/^2'S^&)2Cook^#!v^1*A568.09^!!V5.19,8^0&H73.0^!!W71.1^-!IKazan^%#abBuy 15^##=2815^'#2old Milk^!#%bfrom^#,=.collect 1179,15,432,1^&)2Kazan Mogosh
.money <0.0395^2*B568.09^!!V5.19,8^0&H73.0^!!W71.1^-!IKazan^%#abBuy 10^##=2815^'#2old Milk^!#%bfrom^#,=.collect 1179,10,432,1^&)2Kazan Mogosh
.money <0.0260^2*B568.09^!!V5.19,8^0&H^L#E^\&9^E%S13^#%(^'7{^"'P^+#6Mehr|r^!1_|c#fStonebrow^(6@43^!/S^#6.The Public Servant^&"'+Senator Mehr Stonehallow^.!279.91,-5714.77^&6>432^(62Those Blasted Troggs!^-!2600.3^!4I26.590^&"'+Foreman Stonebrow^1-+Bonesnappers^)4?Rockjaw Skullthumpers^&*aDon't go out of your way to ki^"7Z^#'!^#6b^#&imob ^1!a^E3/681.86^!"Y3.30,30 >>Ente^":!cave^*=2^*!{^-"p93.68^!(C0.26^2:k686.2^!(D22.83^2:k740.9^!2[34.51^2:k771.00,-5^!(I0^3:l774.45,-5602.80^1!m^)!{|r insid^"1zcave^B0c2154^!'AKnockdown^30)Stuns^!3j2 seconds^!/H^&6d433^%6U^%!a^(!{^2.[^/&t,0
#loop
.line ^'=.,69.93,57.29,70.57,58.61,69.68,59.37,68.36,59.57,69.16,57.51,69.93,57.29^.%j41.97,-5758.11^"8&^-%i73^"A9801.45^"8&^-%i29.66,-5826.40^"8&^..T4.65,-5832.97^"8&^.)k4.05,-5765.33^"8&^-%i41.97,-5758.11^"8&^@(g^M'm^+5&Fras^.')589.7^!&n14.44^04KFr^!";
.vendor >> Vendor Trash^&/>^!!( Dokner^0JB419^"!z^+!6^(1Q^&1\^"1d^&AU^#0*^%AB^4/y^7/<^?/a^"AQ^#1=^%AB^11/^<0P^>0w^,2,^2!c612.4^!3m98.0^-AoDank^):)75^+9w6248^!)"Min^*9YDank Drizzlecut^*,BShortcut1^,-1Pilo^/,|62^"*p692.11,5^1+w1.0^!D&74.71,12 >>Tak^"/Ws^#!N up behi^#&o^#"M^035^"!7^'#3^(!O^+!V2^.!293.19^!DI1.730^2D@788.2^!Q211.85^2D@995.58,-5480.01,^!?z^*Cpnearby^*)gAmbush^"/e^=CKs|r that can patrol on^"Jaoad^NC)^*)6Ambusher
.unitscan ^2C@^-#9^%!O2^?312198^"1l277.7^2%T2286^"JY200.59^"8e^!%#a^"ONcarred Crag^!L#^!#2rough^!"ztunnel^C5Y337^"Eoharge^#4}Self^'4oIncreases movespeed^!4`3^%4W,^!"aing 40-100^*GQ on hit. Onl^"5?^!-Hat ran^(GFScarred Crag^!L#^*(k^1(B2329.50,-516^0N!Hammerfoo^!./^%<<19^,=ELost^%(C^#)&^!&m Hammerfoo^#(l^+!/2205.39,-5092.5^20p2121^"1D064.66
>>Click^%*LpDwarven Corpse|r^%)wground^#&cMAKE SURE You have a free inventory slot.^!'3Mangeclaw|r will not come^"Y>i^!@( do not ^#"W^"*vxt que^!4+^#W1EMEMBER You're ki^!T:|c#eMangeclaw|r bac^4"q^%1Q^""N^)1C^)"=^&"W7^("LA^""+'s Reveng^#>I^,!G059^"U%118.180,6^0!K^/#+^&5qMangeclaw^6Z(Mangy^!M3^+YZhim a^#VOway ov^"SF^-"l^O)j^';b17^%;S^&"b^K)F329.6^%"z76^:*/^&%Q7,1^)%G^/#q^;)E^#*\T^!,}^-4dBarleybre^-80^0-f^0(a^,.-^!-QRun^#%p^/-,^,.mT^!,}^-4dBarleybre^-802118.7^"\66.78,2^1(b92^"LP510.87,2^1-z16.72^!1m9.08,2^1#514.72,-5491.83^"!E^>3Ien route^.!@47^#!-83.62,20 >>D^"6_^%4u Skip. ^)b\drop^",l^#2gly^:0w^%!?32^!!551^!B0-5625.83^!)i$#I3Ezone Loch Modan^#;Ovel^0#A to Loch Modan^;0w^,n!gelfuss^"f+Tr^#S-^!%a^(=#Elder Black^%eko^!g~eForest Lurk^"k#n^#<`Bunker ^!!(you (r^)&h^De-^!/L^%e}Elder Black^!c<s|r^%/Dir^##k402^"#a|c#lBe^#h*|r]^#%.^!/L^%e}Forest Lurk^"<>^#/Cir^##k44^##b|c#lSpider Ichor|r]^"%.fCobbleflint|r|c#w,^"bG^!!zgaw|r,^&E*Wallba^!gdw^!SCassist you^)Y&3173,3,418,1
.disablecheckbox^'Y#3174,3,418,1
.disablecheckbox^"!NElder Black^"c<^!!MForest Lurk^&:k^"1b^(#:^-,'602.54^#O"73^,2q^*#:^&7%22^)w9In Defense^%svKing's Lands^&2'^(@q ^(#:^#!(op^"ic^9@I^#+{635^"6<879.14,12^(.?^#+{645.27,-5874.91,12^(.?^#+{631.48,-5847.50^"EZ ^'We^"&y. Go^%B\top floo^%!)^%y-^%'{^,,&634.5^!Op42.81^.p#^#'{^(;i26^)6v^!s&rogg Threa^';?Cap^!,q^''}step << ski^:YC^%2"86.52,-5^!_>9^+4G^%2"6^!%M-567^!Yh^*4F^%2"31^#ng38.34^"6QGo^"6H^&-*^"5}^+!J^%!)^&2"3^#N'18.48^&!*^#"h88^#@F351.18^"6Q|c#wJumping Logout^!2s ^!g0^!#Krazie^*[y^'.hThelsama^!P}isOn^!Qa 267^7aLsub^!/314^!'&^%.}o Thelsam^423902.07^!}B8.28^+\e^#"h945.10,-5360.2^,\f^""h3015^"5D335.7^,_U^""h3025^"4}318.44^+\e^""h3017.64^!<U^#F7^+mpdrell^%26fKadrell^#{{^"N+s alo^#}Bma^"C5^""z^!M{^*Gh6^()!Rat Catching^&).133^)GY^),DStormpike's Task^2,MKadre^3|}^1((92^!`Y-5424.95^,)HThorgru^!gyfp^'"~ >> Ge^"10^&"} flight path
.fly^(L}>> Fl^!3i^&L|^&(bThorgrum Borrelson^#"s^!#6^'L|^*#-^&L|^)#f416^F(D55^!OG060.12,-4883.5^,-d^%!61^"C(4946.11^+-;^"!6980^!Yj4971.49,1^%+_^&"*ward^!#D^)+Ksp^!DZ^2,P^"!6980^!Yj4971.49^#">^'gK^#+\Pos^!}f^"n4character until it looks li^"YSy're floa^!J"^#Koedg^&2imetal railing.^%+Lskip to^(gL^+*k416
]=])
TS.Guide:Add([=[

#forever
#disabledungeons
<< Gnome Mage
#name 1-10 ADV Dun Morogh Gnome Mage AoE
#version 2
#group ADV AoE Alliance Mage
#defaultfor none Gnome Mage
#next 10-12 ADV Darkshore 1 Mage AoE
]=], [=[
step << !Gnome Mage
#season 2
#completewith next
+In Season of Discovery, you should NOT start outside of your race's starter zone as a Mage, as you will be unable to get your first rune here (|T133816:0|t[Engrave Gloves - Ice Lance])
step
#completewith next
+You have selected the Advanced guide. This is the fastest guide for the fastest class in the game (Alliance Mage). As such, there will be a lot of niche mechanics used as well as highly difficult AoE pulls. Stay persistent while you learn! Good Luck!
s^/%0Adlin
.destroy 6948 >> Delete^!"s|T134414^!%THearthstone] from^"%wbags^!&9it's no longer needed^"%2.goto 1426/0,328.18,-6214.85
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |c#fSten Stoutarm|r
.accept 179 >> Accept Dwarven Outfitters
.target Sten Stoutarm^"%2.goto 1426/0,347.78,-6283.31,0--c:1426,29.529,73.286
.goto 1426/0,417.32,-6342.47,0--c:1426,28.117,75.088
.goto 1426/0,395.65,-6257.07,0--c:1426,28.557,72.487
.goto 1426/0,347.78,-6283.31,60,0--c:1426,29.529,73.286^,![71.17,-6326.7^/!=054,74.60^1"80,-6365.23^,!<8.558,75.781^;"p^+!;^7"C444^""&317.62^,!<7.562,74.331^,"p33.2^!!F77.96^,!<7.793,73.123^;"7^+!;^*!i>>Kill |c#eRagged Young Wolves|r. Loot them^%*&ir |c#lTough Wolf Meat|r
.^%'m 179,1
.mob Ragged Young Wolf^#'u^#-O0
#sticky
#label^%'a^+&H0.30,-6226.74^_,'^!!C Pridedrift|r
>>Vendor Trash
>>|c#bBuy 15|r^!-5279^"--Refreshing Spring Water] |c#b^!,vhim|r
>>|c#wGrind extra^7"} i^!2M don't^"0`en^!"Bmoney^""4llect 159,15^&*c^!!C Pridedrift
.xp >6,1^+!f2^:!>^_,'^!!C Pridedrift|r
>>Vendor Trash
>>|c#bBuy 15|r^!-5279^"--Refreshing Spring Water] |c#b^!,vhim|r
>>|c#wGrind ex^`%n^"!/Make sur^"3}save 10c^!)Hlater^Z%.xprate <1.1^n1z and^!"CBalir Frosthammer|r
.turnin^!({3 >> Turn in^20l^#1%233^(0wColdridge Valley Mail Delivery^&1'3114^(0wGlyphic Memorandum^&#y+^+0L^:29^'1&0^(0wA New Threat^,#B38.87^!!`6.46^'"0^.#}^+&1>1.09^,!0$""8&$"Z#f^06G^(?;^)&*^+9VEnterAnvilmar^,1167.61^!0<8.98^+0l096,72.545^,1191.0^!0=91.9^*5u6.620,73.54^,1n535.27,-6249.65^)!W5.722,72.26^,7.576.84^!"=1.89^)!W4.878,72.32^,'9615.16^!!c8.5^*!Y4.10^!!F74^,'9574.7^"9L9.63^)!W4.920^!9.9^,:A7^!6[,-6260.26^)!W1.813^!""84^+!>837^#'w43^+![19.578,72.0^-9e786.20,-6189.04^)!W0.627,70.415^*5oockjaw Troggs^'+'eBurly Rockjaw Troggs^,4~0^%4l+Rockjaw Trogg^*4|0,2^"4j+Burly Rockjaw Trogg
.isOnQues^!(H^:0H485.4^!-&59.21
>>Ope^"GM|c#p^%!\Footlocker|r o^#GMround^#;Kit^&Gi^!E!939:0|t|c#l[Spell Notes: CALE ENCI]^&34NOTE: Y^2Iltrain^#4c^AI5 |c#w^!G'^#Ipcan only^!IUa^#4c373^"I2Comprehensio^!2Cm^#4:win^/J:ing^!J&|r^'KH^'2d203751,1,77667,1
.train 401760^#20 << ^!KC^)!9train 401760 ^"31Us^!E(^#4c4939:0|t|c#l[Spell Notes: CALE ENCI]|^!;7wto^"En^#4c^AI5
.use^##-
.itemcoun^'#.^.0-^"@1^+/[#optional^1N`^+3284.08,-6136.15,12^+B'792,68.80^,+6391.46,-6122.06,12 >>^"/\ ^%/U^)B%642,68.375^;<C88^"EI056.10^_2qMarryk Nurribit|r inside^&1}^%0h^%1i^/0V^'"b^%0p^!#"^(0d^"!wResearch^'"b^%1|^!#"^)1m^"!wResearch^'"b^#"J145^!N_T^!!&|T135932^!(7Arcane Inte^!*(]^&69^,#(^6)[^#'>^"(*Equi^-QDObservations
.equip 10,711 >>^!(OEquip^())2961^!(7Tattered Cloth^#(+^#'t71^G)n#requires^#(+Equi^-QDObservations
.e^#(11^%)4^%(2your^%@O961^!(7Tattered Cloth^#(+] with^J(B^"!'^*)e^)'I^4'(Ta^/E|^.&V^!+`xit^2+T^),/subzoneskip 77^2Cu^+!U^#3B$)8;;^"/8^0*o68^!)"-6222.47^_3-^!*o Keeneye^(F6^#EW^%0j^DEH18^)EUThe Boar Hunte^'a.23^)D{^=EH^#/l^!*o Keeneye^#!(loo^,`A704.9^!%G59.1^*&Q2.27^#(j^,&9771.5^!*T88.3^*4g0.924,70.39^,W`685.9^!*T53.4^*'h2.662,69^/Y@602.4^!(K60.4^,'/35^!#O59^,'L^-#G^-"'^6#*57.5^!-749.82,^+"'1.209^"-Q^-*G^!,=^!'Z3.68,^+"'0.880,71.470^+!/^-"m^+"'^7"N75^%"k51.15,^+"'1.330,69^/-N716.8^!:650.17,^-"'035,69.2^.!j^,"3^G"'4.47,-6110.60,^+"'4.317,68.02^,*G582.95^!".1.02,^+"'4.754,69.25^,+\^'-<14.5^/!V^!2s1.1^-()^-(N^."4^'(0^(/cSmall Crag^!+Z^,/(83^%.sSmall Crag^!+Z^0l<$"+-W^#+m^%,A^.+_^9*p^!-s^25:567.04^!hu2.93^)3Z07^!gy71^`Z!Grelin Whitebeard^*,T^*=u^F,9^!<U^(1~Troll Cave^&#f^.!{^6{+^('5^![wmane Troll Whelp^-&w2^%&e^![wmane Troll Whelp^0&J485.63,-6494.56,30 >>^"F3the cave^*4D82^0&J457.56,-6531.66,20,^,,D408.80,-6498.83,20,^,,D357.09,-6473.87,30,^,,D408.80,-6498.83,20,^,,D457.56,-6531.66,20,^,,D408.80,-6498.83,20,^,,D357.09,-6473.87,30,^,,D408.80,-6498.83,20,^,,D$";"S^A'%^#J;^'%Y^"DgClear a path to just befor^"}<Frozen Lake roo^!b=^+&W,10^L&H^,!B5^.!2^-"S4^.!2532.42,-6448.26,4^.!2466.42,-6460.41,4^.!2524^"@T516.56,4^.!2532.42,-6448.26^A'% en route bac^;.q^+%8--^!!B^2!9 (x14)^=%' << sk^.K,^!,|+|c#wI^)o_know how to logout skip, watch this video first|^"2: << skip
>>^<.u^&m0Nori^-q;|c#wBe Awa^!%Tat "Scalding Mornbrew^&.#" has a 5-minute ti^"lu^1o;^!oO3 inventory slots^%[8se ^".Os/^"-u^!,Q^&0|2,^*.F^--_^%=O18^,-jStolen Journal^05}9^%5g9,-1^'on^/3=^&l{36^)C?^7#=^-:71.82,-6371.10,-1^'on^,#h^"*`^>%7$"b"f^05}9^%5g9^'on^43=^:1q^/(c^?-"340^":&493.24,^(WO^%7CCave. Run thr^!};the^"1Z^!gFleared (without figh^!fNif possible) toward^.1D^"1{|r^)77218^0"1300.94,-6509.0^!`zc#w^!-0^#ib^3.-^!1~ front o^!,%^!%V^&.5Grik'ni^"7ACold|r^#i4him^!%(|c#l^."B's^%"v^)*Ocareful as ^!1qsts^#Vj584^!e([^!,e Shock^"fk(Range Instant: Deals 10^",f damage^!*kslows movespeed by 50%^!%(8 seconds)^*-D218^%83Grik'ni^"7ACol^""2^4,GRybrad^%B&L^!1dSkip^,EN342.81,-6487.33^-(=36.4^!T}64.25^"=H|c#wPositio^#lacharacter until it looks lik^!7By're floa^!'.^#o>edge of^"7pliff abov^.7B, then^)1f^&3c^%\)^4&W^[1.^&@@^"*.^)*N^-)z^%*6^*?ZSenir's^,`g$"u-q^3(h^&gg^)(H^.(O^.mp4.1^!NJ43.90^1?f9^!nS-612^!/"^!.T^+nG^,%q,3364^"!'^%H\^"(V^+'{90^#Oi01^"wD^)%W^"(W^!(}bank|r
.vendor >> Vendor Trash^&!@^"(W^!(}bank^,%q,3364^"!'^+%ZDurnan Furcutt^!v~^%%6^.lk^'lO^#"1^&k0^8"!^'"95^(".Bring B^!&'he Mug^,'|8^#a'056.23^'!@Durn^)#"^HsE^#kge^!#~^"pN^"-<lass spells (^-p;,^"/vbolt)^-!L^+tQ^&!.^-o~.is^!#IAvail^!|`42^%b@^'kB^)iz^,-o8^#e+16.46^,#6Balir^"/vham^"<2^&7370,^*O1A New Threat^&!/Balir^"/vhamme^!&6^!#IC^(b{^1j#sticky^&b:roggEn^,%j430^"jp388.2^*dB7.858,76.48^,'2288.78,-6399.70^(QZ30.727,76.8^-[v360^#U.56.0^)!829.280,75.500
.waypoint^5",5^)!8^,!ewaypoint^&%<76.4^!:y10.27^!H[^)pI946,77.153
.waypoint^)%<57,-6425.11^!H[^'!n9.716,77.605
.waypoint^5!N5^4!831
.waypoint^%!N185^"b334^!ZF5^*!82.814,75.221
.waypoint^&!N68^"aS308.3^"H\^'!51.138,74.048
.waypoint^&%<20^"ka322.48^!H[^)!5^!Tq4.479
.waypoint^&%<60^#U.56.00^!H[^4'N^(>AALL^3oqyou se^!;[|^!=0$"GoP^"6BJ^,*y^76t^%.e^%*?^=.S^,4<^=4*^*)L^&3L^3)1$"T++^/"|^#%o^*;}^+"GMountaineer Thalo^(vjfHands Springsprocke^*<p^"<5^&5@^2<'^#4y420^J<3153.00,-6235.86^(28ountaineer Thalos^(Hf60^);"upplies to Tannok^+"i134.9^"y(8.96^'#LHands Springsprocke^2#4^'1[^*9pStockingJ
.abando^!!|^!4lbando^,!i^/Ds11^##[206.61,15^/To.32,-6037.19,1^"%1ravel^&L!^'hIPass
.subzone^!Ct80^!,d^)<B6^%'|^5"P^*)[^!#A5943.6^#[C^(I`^)m"^#I>the^#I5T133970:0|t|c#l[Chunks of^"jqMeat]^''(l^&lS Ribs^4Hkthey^!HN^#HH2337^!H=Charge^#H-Self^'G~Increase^)GPfor 3^%G8, dealing 25-70 melee^%Gdon hit. Only^!HN^!7bat range^#G0^!8` 769,4,317,1
.co^!8` 2886,6,384^%,c^9lS-67^!JO5908.48^0Le-162.50,-5822.79,4^!(*|c#wDeal 51%+^%"zto nearby^!&OJuvenile Snow Leopard^(-,eYoung Black Be^!&C^#J)pu^"P=m to^%P;fIronforge ^(+:|r to k^#P>m more efficiently|r^"!}Juvenile Snow Leop^!G,mob Young Black Bea^'piIronforge ^(+:^A'L^!`P^+!@337.34,-5703.9^1dV-371^!Kv5605.4^1dV-464^!tc5573.78,^!,+^%(%^"Q>^!qGharek^#_e^,!A464^!tc5573.78^,-LThare^!C"^%,30^)*yTool^"VISteelgrill^'wc^!!I^"%Lston^+wJ^4-"-632.15,-5466.54^",St^"W3^0'*^'h/^!*em^&_jto^!*,^-'jget credit)^!+B^*59ellowfiz^(!D317^)0q^#-! Jetsteam^<%YPilot Bellowfiz^1H.Stonegear|r,^"52eldin|r,^&3#Loslo^'d"Kit^"W3^0'*^A&bi^"f@pulled any (m^&_jto^!*,^-'jget credit^!)I^%Fk1^!4h^(\FGrizzled Den^'60^"#h^&#A^-';41^!pZ5473.18^&8[^#(6^&UJ^9('+^"#0^*'|^+'982^!OD5488.87^&!<5541^(!0Ammo^!("Rumbleshot^7Nt^+'964.5^!''99.7^)<?^""{ Rudg^!yP^,Ig31^#yA^;{8^)2B^&-0Large^'.n$#s29^#A?^H6O^!,G^,%*^36%9.62^#0#5^"H#^.5}8.64,-5618.89^11*620.03,-5550.6^"G?^-0932.39,-5502.33^"G?^-1H49.6^!0%86.06^21*23.03,-5662.56^21*22^!wC5775.1^"H#^.5}9.62^#0#5^"H#^.5}8.64,-5618.89^11*620.03,-5550.6^"G?^-0932.39,-5502.33^"G?^-1H49.6^!0%86.06^21*$#i#m^+#m^)+B^10u^%+)Ice Claw^%0i^-*jthei^"l?Thi^#0k Fu^D1,^%+)Ice Claw^)0i^':j^30Ss|r^N0(^A)p5853^!/Z^%"W^#/MM^!.a^,qBan add^!n[al 4^*.c^/.3^#Q`^/8Mmob ^*"W^%:~oop
.line Dun Morogh,51.70,49.66,51.08,52.42,51^!=83.21,50^!%`1.66,49^"(*.82,48.12,49.10,48.21,46.93,45^"U1.04,44.07,5^!AO43.69,55.59,42.78,56.86,4^!<359.33^!G\1,61.85,46.26,59.49,48.08,59.05,49.40,58.97,48.30,56.86,49.09,54.74,49.61,54.32,51^!=83.2^,[:-744.14^!&/7.59^0wN-71^!F'-5598.2^#F#^+%T73^"vs5624.15^0wN-663.37^#-?2^1!5-638.7^!+e45.67^0!4-567.83^!9V9.200^0!4-572.26,-5417.9^1!5-437^"C?52^!%a^/!3-368.36^!C<0.830^0!4^'+k702.2^2"#304.83,-5743.9^2"#387^!bD5825.0^2"#478.68^!Gp7.83^0!4-476.22,-5830.34^0!4-565.86,-5815.8^2"#630^!Un5813.27^0!4-576.69,-5743.9^2"#615.60,-5674.38^0!4^!@t2^!IB60^5)+^1(G$%n=Zdisablecheckbox^W9h^/FV^6E>^&o-^!Ju^&au^/Jg^&Ge8^(EAEvershine^;J=$-%2D.xp 5+269^!SbGrind to 2690+/2800xp^9?)^,/)^+O{InnLS1
+|c#wUnequip your curren^&@6148^!1LStaff]^1P#^%l0cast 1459 >> Rebuff^"@3932^!1LArcane Inte^!/k]
.cast 16^!-`Rebuff^#@34^"@+^!oq Armor]^1.}504.2^!D=96.24^,.TRagna^!pN^%-i84^(-_Beer Basted^'2*^&-GRagnar Thunderbrew^D`D511.1^!D=84.09,1^0"\37.2^!D=87.04,12 >>Go insid^#[/^,"W23.3^!.890.82^-d5^!&*^)u:160,^+u-^0s=^%cH^!&*^+vuxp >6,1$"4"G#sticky^%c+^1s2-523.3^!.89^!24^"9O^*d2^!&*^)u:160,^+u-^0s=^%cH^!&*^*vu^1!5^+!T^-v"agis|r upstairs
.traine^!Y+Train^#&flass spells (Fireball R2, Fire Blast)^&"f^!!~ Sparkmantl^H`6Golorn^."N1.38^!2Q1.49^/:Nm|r
.home >> Set^"!WHearth^!i.^!"~^')J Distillery^&!*Innkeeper Belm^:`5^'}A^2%+31.38^!2Q1.49^/:Nm^%=wbBuy a^%=S80^!>S[Rhapsody Malt^!=<bfrom him^+;~84,2^&!*Innkeeper Belm
.itemcoun^%;b
.money <0.005^/}I^2%+^D*V^%:2^"*&^%#1^N/p^%%bC^("w^v%I20^&#K15^'Q~old Milk^1#.^"Ab1179,20,312,1^6"i^'":58^w%J15^&#K15^'Q~old Milk^1#.^"Ab1179,15,312,1^6"i^'":457^v%I1^\&D1^G%a33^%%1^"1=^#9!^o!t^\#2^G"K20^w!|^'&E794^"*Oefreshing Spring Water^8"o5^)%d^')_^!"Q<^A"E1$"&+9^\"E^')T^Q!V1$"&)'^\"E^''A^Q!V1^&&p^y&V^\#N^_&>^#*` << ski^-9qSenirO^.!l5.32^!!T4.120,-^-ND519.07^!G:9.96,35 ^"W8Jump up on top of the barrels on the wall behi^"WP^#!<. Logout Skip to Kharanos|^%EL^+=\^39a01.3^!FL40.89,-1^,!J^"9a^27&56^#VmSkinning Knif^"Va^2#*7005,1^,+/^"9a^"<(beard^*,~^2&5499.1^!%P44^!S{^-"[^!&5^(:b42^!L2^&BPenir's Observation^':0^!&5 White^)!3^/Dn^'(}^##(+E^!K'the^:"3
.use^!!V^)'3^"!U^"'3Stat 16,QUALITY,<7^"'3Stat 16,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<2.^.)'^##(^4YC42.57,54.80,41^!t?4.51,42.13,52.68,42.4^!W_96,41.91^#UN42.4^!W_96,42.13,52.68,42.57,54.8^-D7294.49^!%O6.350^1D;261.0^!M:66.83^2!?72.8^"+p6.74^2!?8^#+M583.1^6!@98,-5565.7^3!@8^#+M583.1^3!@72.8^"+p6.74^2!?^2!N^.yWWendigo^)gIWendigo^:y!Wendigo Mane^Ef558^#Pb^"O8Breath^*u1Cas^&t{6-10^"(3^%tY^!fKhave i^#e?d^&uI49^(O=Resistance]^*d83,1^)QmWendigo^"QTWendigo^1Gp371^"1|746.94
>>Ope^"0||c#pAmmo Crate|r^%0~ground^#%!it^"m(c#lRumbleshot's Ammo^&#SThis has a 5^#k/^!#7 time^*HE5541^3P{Ammo^,!0197.47,-5920.63,45^@mlJuvenile Snow Leopards|r en route
>>^%#}^/mc^+#q^BlJ^.mb$"dk}^4o~^++|01.51,-6015.520,^!36Travel towar^"6mHe^%Lk^0oe^2%8^"Y(7-1000^!1>^.P-^&Ka$"?&6$#!#0^++|01.51,-6015.520,^!36Travel t^u',TurnedI^!SP^D`p^2%T^I!M^1',xp <^&&A^):(^0%j^-!?^,9L^''!^#945541^)9*^!-Sfor ^'-&
.vendo^!["Vendor Trash^&8e^"'! ^'-&^GZ*TundraOne^-i&8.43^!k59.470,5^.1v72.9^"-p1.36^"%D^*!B47.8^%o/05^0!H10^"un600^!;M^"7G|c#wDeal 51%+^%(vto nearby^;*z^%*}^-mbs|r, then pull^"6jto^%0YfIronforge Mountaineer|r to kill^"6jmore efficiently^!0%^&+6^,}>^)+#^**5^%*W^76p^F03^,}>^)+#$#-/exp 7^*ufLevel 7^&%A^&kM^!)T|r before talking to him^'KQ^1&T^I.E^E2q^0-;$%~)<$#@+0$"b(C^04&^#sM^3/{99^!1z5573.25^-q|^#'u^'yK^!sn^%y<^"'v MacGrann's Stolen St^)0j^"'v^&!H^6,D+|c#wKite an^!'A^!fOlaw^!)[^!(}war^!H!c#fRejold^'Eiry to ^#!gthe quest^&#y^#CU^!fOlaw^!)[|r d^#y7get quest credit^FID53^'fUlaw^*Hc^&&d^"HLan additional 4^*&')^&1*Make sur^!%-d^0*Lget credit^%:e^!fOlaw^!)[^""Y^,ojejold^''GfMarleth^)oS18^)7;Evershine^(!i9^(![A Favo^"CBEvershine^(!i5^)![he Perfect Stout^&(1+^""[ Barley^"uh^))@315.23^!~V8.55^(!I^!Z%^#!9Bitter Rivals^+)B315.42^!~V2.0^'y'+^#"H Barley^!uh^/M'302.42,-5387.74,^"0Z^)"iKeeg^*\8u^!_A10^!.m^Lld^5<w^;nPKeeg Gibn^.b(10^*n#50
.isOn^!)m 319^0M(302.42,-5387.74,^"0Z^)"iKeeg^*\8u^!_A5^!.m^Lld^B#h^-s!^7#.5^*q_25^2"\^+-lCaveLS^,6z51.72,-5436.6^27j-12.78^!&a0.34^"7!^(4T^*)~^!5T|c#eElder^*3Q,^&3D^5Ih^%5@Cav^(=S^!,MElder^+3Q^%S&^4=7Focu^%en^"-.e^,6#^63t^*)~^,32^k+P^'%,^0#F$"dBD19^%[O+^+0(^)[`9,2^"0.+^,#F^*[a9,3^"0.+^+6'^-@fmob +^,#F^G>d$"y&U$',*&^5<#^4tQ^1DA9^"5B28^!IU3^!9@Go insid^">c^!'}^03%^'!L^"A`^1)w-85.1^!)600.74^=zh^!9@|c#wPerform a^*yYinsid^">ccav^"()eleport bac^!5,^(yG^>5j^-uh^5uQ^#9I28^!CW^#9;^!izmane Hold^JtjRhapsody^/zi1.19^!mM4.0^!6N^-)J522.02^!mM5.07,^!@kGo inside^1i3^K}Z^&:f00^!+S^%"i Malt^":Ean^%p32800^!+SThunder Al^2}z^(0p2^'9z2686^!}V1^(9dInnkeeper Belm^)9L2886,6^:0J^"'9^6"i^J!N^&~<2800^!+SThunder Al^8}z2686^!}V1^(9dInnkeeper Belm^)9L2886,<6^DPV537.2^!"H97.55,8^/";48.13,-5598.54,8^"!tDownstairs^DPV544.6^"%C6.0^-%:Jarven|r d^'!Q^&GK0^*GADistracting Jarven^&#.Jarven ^##c^4DK^'!n607.40^!5*eep mousing ove^!_S^!ubGuarded ^(#c Barrel|r d^&!Q. Wa^#u8^%ueGuarded ^(#c Barrel^"T.become Unguarded
>>Click^&ufUnguarded ^(#c Barrel^*GN^!,D^%G<^,E6^&EK^!eJ^#*MReturn to ^#D[^c(d^\C[^;Hq^-*7^(EG50^j"I^SF}^:F*^-*7^'EG125^2"I^./8^/)5^@/_04^%)C6.24^"m/Exi^"BnInn^)1d287^2"I04^%)C6.24^-N0a^,ks384^*#3eer Basted^'BA^&'/Ra^!ju^)&|^%23C^(3)^D.P495^"f1434.04^"dt^!Yp^<dg^!;%Tracker Wolve^&@tWinter Wolve^*@Y^0d". P^occ^3?Q^!;%Tracker Wolves|r hav^&&<15^"0q^%=7d Aggro Ran^&=NAggro^"<8 is i^#=6d by about 8 yards^!<2mob^"\8Tracker Wolf^";,Winter Wolf^";,^-d"^<\y^0"L311^#Y_60.16,2^0{A82^#>w63.45,4^!ZMRun^!,Bhe ramp^%zn^%NZ^'<HSeer^.=T^#+##requires SeerRam^2'\^#G*^%NZ^(<Headhunt^!%;patrol^.#s, as he patrols between a^"%1 sta^!D<r^!9~c#e^'<HSeer^5EQ^-_v2222^!#0Shoo^"9_w(^!"wd Cas^&DL8-15^(\|^'9%287^%Aw^(<Headhunt^%!7^#7mShimmerB^,!0269.86^'G9^!''^+!/271.8^!Y[42.43^"'(^,!D5^!'k-5306.32^"!'^,!D30.4^!!U33.90,2^0!H40.81,-5354.91,3^0!H21.11^!!09.99,3^0!H24.0^"!U2.3^#ph^,MF84.66^!Ew3.66^"!'^,MF51.66,-5186.15,2^0MJ64.96^!0?4.900,2^0!H5^!:\-5046.93^)M%^.#i^7y`^#!uwee^"g-Ope^!Kg^!6L^#!uweed Baskets|r^#Ki ground^7y`^#!uwee^(g-his has a 5^#Hm^!#; time^D#W6048^!*@Lightning Bo^#Eo^2*115-30 Natur^)k/^)MD5^/)YS^&.G^+,MIB^#S3^Auv^/P+^7"<^.\D^2V&^,t|^")V^-MU^C3p190.08,-542^!yO^0%s55.6^!@{80.48^%w~^&,8tw^!5*^1P,^-SC^!J+(if^!!2're up)^B!F^tOh85^_VG^#U<^3%J^"/o^#'0^,T"2.0^!E140.56,50 >>Travel^)3|^/SI2^;usAfter loo^!Euit, remembe^!8'jump-^!B7his attack^!t5avoi^"3uDaze^!&gto jump^%**tree lo^!yhtemporarily evade^#>U^05"94.5^!E147.79^#"AIf^!#&Old Ic^"Nq|r^"6J^&"\, kite him^%4+^!Poo^!"N^!"W^#~P^%1ywa^!6;ve it^(D9hi^!8J^!q3lose^#~Pjump^"PSdow^!"=n go^)&4^!!&^(!y^'0H|c#p^(}=Meat Lock^!8G^1/}^#!I|c#lMacg^#}9Dried Meat^'7C^=/<^)'=^!D2mob ^)"P^0#)^D~)^&Hn2,^!H<^%A:^[}D^*#"220.67,-5509.5^12G355.12^#Vh5^1*U378.27,-5520.39^0*T402.4^!E[59.1^#*2^+p<81.2^!Zc47.87^0!C26^!,:-5163.1^1"T$"a"e^0!C26^!,:-5163.16^nib^bq;R^(+1^!)'a^!'>^+gm|r ^"&b^.h~^%`>the questgiver if possibl^54q$#Pgp3^c6-$"6utdisablecheckbox^35A^8c&$'I,4$'q.?^5{z^-b0ejold^'I+f^#hL^*;H5^,;:he Perfect Stout^&hq413^(he^#K| Stout^(;F9^);8A Favo^"4SEvershine^'hq^!by^/hbBellowfiz^,)O15.2^!W`78.39^(;F^*;9^/hW^+)N15^"{0372.02^'aCejold Barley^4ko302^"{0387.7^-b1Keeg^|gj^#SY^#:gKeeg Gibn^?l>^S"T^ek=^+!/Keeg Gibn^?j4$&S3/^\W"$"9Sd^a0u^'V2^@UnExplor^,P0564.9^!pu03.65,3^.g|573.7^!o=38.78,12 >>E^!i*^&T!^!'Tthe north^!LK^0&m605.8^!To45.02^1"c654.0^!"F63.4^&TW^5f/s|r in^!LJ^%K*$"!jf^.'4^#Q&^"kE^!%z^8l(^"!0^Wid^2#[668.84^#wl73,8^.!y74.26^![`7.37^#'5C^"'*ly WALK^"QDon^#:!nook below (do NOT fall^!QD). Walk^%',ly^&QD nook until you^"Qbredit^1'7^#Q&^,!Lideskinn^!PPbelow^%kMmay be ^!%Kto^#UE you^%PLnook if he's^"YT to ^("=Get ready to^)'Z4414^!'HHearthstone]^,&&^"_1 << ski^7_,^'@c^"}a Logout Skip soon!^%[F^+*dSenir2
.hs >> Hearth to Kharanos^2}H31.38,-5601.49^,4=Belm^*4*a^&3l0^"w2Rhapsody Ma^#gV^,3F^(+0^'7)Innkeeper Belm^2}H37^#}187.0^-4>Magis|r upstairs
.trainer^!7frain your class spells (^!!ybolt r2, Polymorph)^&3%Magis Sparkmantl^!e7^-LJ1^#@S^2&#^,&To s^'~6397^!#W|c#l[Chunks of^"31Meat]^"wnw^%)@for leveling^##d3971^"2Tooking^"-5to 50 la^!,+^2"g04^#"L96.2^-"ARagnar^)@%84^)=[Beer Basted^'31^'<|agnar Thunder^'<d^%u{^#%p^*"`499.17^#5P^!*Q^)"=^!%q^(@%^!'!^)=[^((nold^&>V29^!=\^#>EThe Reports^&!:^!%q Whit^)\u^1j>^!_@145^!DtRebuff^"Jm93^"38Arcane Inte^!?&]^%!+68 >> Rebuff^#Jm4^"Je^!"5 Armor]^1FI^&D,^(F/Stoneg^!L,^'%020^+"C^2D6^#!\+Pilot^5D--632.15,-5466.540^(Ca^!E<^)EdGrizzled Den^,#,641^"4o473.18^&!`+Pilo^!ENnege^8p>^!'>Deal 51%+^%7Lto nearby^!.kWi^!5KWolve^!Lv^!g&pu^"gn^!gJ^#.nfIronforge Mountain^"w& that CAN b^*2E^#."roa^!ikk^#o2m^!?` efficiently^&3VIf^!4!don't se^"9h^9!w,^!2b this step|^#wL^'"Bf^'/p^1!q^1#(Rudra^%*4Dir^.v|145.0^!6p04.3^2vZ1219.9^!#K22.55,40 >>Go^%n-dirt path^G-m^!"o#requires Dir^#"lKit^"4fVagash|r^#5Go^",SfRu^#j)mob Vagash^**9Rudra^,#c1304.6^!jE13.82^-+Au^#j)^%JE1^!*|^#(lProtec^!pIthe Herd^'*Uudra Amberstill^11f1279.49,-5392.01^0%W89.8^!un69.7^3}Y129^#*L706.89^)@4^%#'^#E?hi^&E5^!E*Fang of^#"_^&'n^6#0^&'QDun Morogh^)&S|r south^%:jranch. Make sure^#'c^-)_^"6(^/ZL^!o<he^"o9id Hills e^"=, xp^!,P^%)*^.Yy|^!3*^%'PDun Morogh^)&S|^!YIconvenient^,Ts^&Bi^)"\^T"A^&+,4,^*0~^N(K^4>aGhilm$"O95^143^+!c465.1^!BG48.96,5^0'.533.1^!';38.92,30,0^(*4^%"{^-b,^=.{|r (m^&%(to^!IW^-#u^'A*^2DV^0ED^k`\^%0!^+cp^"%csticky^%/j^"':^-%"66.6^!TZ64.86,0,0^,(_^!':^!(G^!@v255^!`Q^"@w^2&0^&'tCook^#';^1)'568.09^!-T5.19^/H}-1573.0^!TZ71.10^-Z;azan^*B{15^\[o5,432^)Y%azan Mogosh^)Wl39^1W\-1568.09^!-T5.19^/H}-1573.0^!TZ71.10^-Z;azan^*B{10^`[o^C#E26^1b{^w"d^\%.^E#G13^#"z^'6w^"&E^,Gaehr^-?)brow^(5=43^)gf^!h'ublic Servant^'<qSenator Meh^!gPnehallow^/"K9.91,-5714.77^'gq3^!>a^&A=ose Bl^"C8Troggs!^-"K600.3^!3F26.590^'<qForeman^"<bbro^%Hd^*1nBonesnappers^)96Rockjaw Skullthump^!?a^#/JD^!@*go out o^!@1r wa^!Qn^&@V^*5Y^#%Pmob Rockjaw Skullthump^3>u^11a681.86^!!B3.30,30^.[t^*<%Bonesnappers^.!Z93.6^!OL60.2^1d+-1686^"Iy622.83^29\740.9^!1D34.51^29\771.0^![268.00^39_774.45^!OK2.8^*ZaRockjaw Bonesnapp^ZZ>15^"YZKnockdown^34pStuns^!8S2^%f3^+eG433^-&M^(!i^2-J^/%d,0
#loop
.line ^'<',69.93,5^!Tj70.57,58.61,69.68,59.37,68.36,59.57,69.16,57.51,69.93,57.29^.#Y41.97,-5758.11^"6s^-#W73^"@2801.45^"6s^-#W29.66,-5826.40^"6s^.-D4.65,-5832.97^"6s^.(Z4.05,-5765.33^"6s^-#W41.97,-5758.11^"6s^@'U^M&\^+:'Fras^.,*589.7^!&c14.44^09LFr^!(<
.vendo^![BVendor Trash^&.IFrast Dokn^%!*^,U>^'0_^'|b^!0n^&@k^#/5^'OY^2/%^7.G^?.l^"@h^#0H^*|:^,05^</_^>0&^"!'^&11Fras^/,*1^#un698.0^-A'Dank^)9475^+9&6248^!(.Min^*8fDank D^"OJcut^+\lhortcut1^,24^!Uj^."=62^")t692.11,^.pD-1671.0^!C)74.71^"p#Tak^".[shortcut up behi^#&-^#!j^028^!Uj^("MShortcut1^&\ghortcut^-\W^!0z1^!`"41.730^2CC788.2^!P=11.85^2CC995.58,-5480.01,^!>}^*Bt^(U%^%(4Ambush^#T3^ETPcan^#T!^*Ss^MB+^*(9Ambusher
.unitscan^:Y.^.%l2^?8,2198^"0Z277.7^2#[2286^"IG200.59^"7Q^!#*a^"NFcarred^'y)^!"8rough^!""tunnel$":{>40-100^Nyymob Scarred^.y)^"%U^1'H2329.50^#|8^.LtHammerfoo^!,|^%;,1^!bB^(<1Lost^%'I^#(,^"\bHamm^"!e^0_;419^18c2205.39,-5092.5^25S2121^"6*064.66
>>Click^%)MpDwarven Corpse|r^%(yground^#%dMAKE SURE You have a 1 free inventory slo^"PI^!aH^"0S^/V'you're go^!S,o k^%WAMangeclaw|r bac^4!s^%0S^"!O^)0D^)!>^&!Y7^(!MA^"!,'s Reveng^1}B-2059^"St118.180,6^0&f^/",^&4ZMangeclaw^6WwMangy^!K{^+WKhim a^#\8way ov^"Y'^-#d^O.a^':,17^%9}^&!_^7(*^1"Z329.6^%!v76^:(n^&#N7,^!o)^%#@^/"n^6()^))CT^!+_^-3DBarley^!pP^>,U^0'+^,,l^!,5Run^##m^/+k^2"Z75.37^#0M20^2+W^2,)s^'7peElder^+!<$"T15,^&!/^*Yks|r^}Zsxp 9+54^"WUGrin^!n@5450+/6500xp^1Yq^!&c^!!&^(/G^:/T^&3@^&#W^)#`^-3/^7#@118.7^"b`6.78,2^2"p2^"Ps510.87,2^12Q16.72^!!@9.0^3!`314.72,-5491.83^"!7^>8)en rout^DL+$"K7'^,,/47.72^!;}3.62,20 >>D^";;^%9P Skip. ^)g#drop^"k{^#(Ply^J#!^29-^J([$"Y73^"+t99^,+k99^,+W^;<O^7*0447.11,-5479.74^,2p^'*0^*2T^*I9Shimme^!H=u^)7%^)vlStout to Kadrell^&2&^(@T^)*1^10)469^"Q7504.9^2VC2451.15,-5432.07^#+v63^!%W^'+g632^'+W$#-#1^?'nCragB^-7kCobblefli^(O232^&'3^!<+564.39^+/,32^!#n534^"'+642.02$#sEF^'Y9Loch Modan,21.14,71.62,19.06,75.46,20.91,77.67,21.14,71.6^'JB32^!#n576^"%/805.01,3^)K|32^!#n51^#}/875.65^3!?70.52,-5916^!a?^1!=^2!Mxp 1^+*GLevel 10^)7KBlack^(7PForest Lurk^/L_^2'QRugelfuss^"ydTr^#gf^!&=^(Nt^"7EBlack^%yEo^!{WeForest Lurk^"~en^#NPBunker ^!'Ayou (r^)1K^Dwf^!A[^%yV^"7EBlack^&94^#APir^#%G402^"%=|c#lBe^#{c|r]^#%i^!A[^%yVForest Lurk^"N2^#APir^#%G44^#%>|c#lSpider Ichor|r]^"%if^('<|r|c#w,^"|%ravelgaw|r^&?FfWallbang|r w^!m~assist you^)s_3173,3,418,1
.disablecheckbox^'s[3174,3,418,1
.disablecheckbox^M&d^#-Y^'!+^-'I602.54^#d_73^,2v^(!,^(M`22^)2&In Defense of^!"!King's Lands^21e^(!,^>m(^#'@635^"HL879.14,12^/'K645.27^!(#4.91,12^/'K631.48,-58^",}^!YN ^'lB^"#i. Go^%UQtop floo^+%t^'+j^.!n4.5^!.!42.81^,%7^&+j^)#z6^)O'The^"f> Threa^'T3Cap^!=U^'+jstep << ski^A"u586^"-Y^!ps^42k6^!"A-567^!m=^32i^!/,-5638.34^"2BGo^"HP^&*o^"<\^!"z << ski^'7;^&..3^#cq18.48^-!o88^#Q|351.18^"2B|c#wJumping Logout^!=P ^!zd^!!?razie^*oL^"1l to Thelsama^!fjisOn^!Sp 414^+7?^#!f902.07,-5398.28^+<n^%!745.10,-5360.2^,w3^"!73015^"Gu335.7^,y%^"!73025^"GL318.44^+<n^"!73017.64^!N\^#Yi^)'7^#=a^%/{f^#=a|^!1!w^"cts along^!!sma^"V;^"!`^!cf^*>M4 >>^&>;^.=i^&>#6^(&oRat Catching^&&}133^)[D^)*,Stormpike's Task^2*5^%=a^0!D3019^"kY354^!(G^/%(3014.88,-5366.8^!Mi^*>grock^&/{He^!czbe^%!{or out^&!wbuilding^(,y6387 >>^##8Honor Student^'00^!!O^"p<see^&1g^-'p2^!z(-5424.95^,!bThorgrum|r
.fp^(%M>> Ge^"4m^'%Lflight path^&%<6387^(%0Honor Students^&#I6391 >>^%#`^!!)o^'hb^&"pThorgrum Borrelson^E/j92^!z(-5424.95^,!bThorgrum|r
.fly^(hb>> Fl^!7G^&ha^&"pThorgrum Borrelson^#"Pzone^(hb^"o1v^"(c^&ha^)(N6391^>/j55^!q-154.84,-4771.58^+\s55^!q-123^![l4726.31,1^)?:55^!q-106.29,-47^!d3^"4e^!0S^(.q^%'}^&!*55^!q-121.08,-4708.000,^!>i^&!iwar^"9KGolnir^%sn^%!)55^!q-121.08,-4708.00^-(bGolni^)zY^#%A^%%d^0%3^''o8^'%=Gryth Thurden^>{ZGolnir Boulderto^*!T2^@!D55^!q-106.29,-47^!d3^+4e55^!q-154.84,-4771.58^%}OExi^"&4^%'}^&!*^&![2.31,-4821.12^6&,ryth^5%i52^!n,48^!F`^-P[^!#>^*%)^!#J^%#s^,#>^%"s^*#=^E"F48.99,-4840.22^3'_01.87,-4864.81^2'_082^!w{4836.0^,6z^#![06^"}Z4835.0^,6z^#![026.28,-4872.56^5&,Bar^!l<^1%f026.28,-4872.5^-22Bar^!l<^%%&2^*#yThe Repor^(-C^%~@Barin Redston^#pM^?%|064^#%-28.1^,=B^(#F10,-4815.1^5#236^!@C480^!5)^0#/992.6^!+J42^.bm^""6931.8,-4627.5^,=B^""6928.40,-4614.51^5"gDink^3"F928.40,-4614.5^-?.Dink^!!graine^!*+Train your class spells (Frost Armor r2, Frost Nova, Polymorph, Conjure Water r1 & r2)
>>Total Cost: 15s
>>^)s2 may want money^!FHH^#N7Potions (3s each), Bronze Tube (8^&!8and l^!PE5 food (20c per 5)^&(5Dink^9C|IFHS^"O>^)e*^)A"^#{(Candles after setting^!#!^&L414^!L)Hearth^!'w]^6'q^D2_857.0^!-g40.69^5%3Fire^#`:^)EYIFHS^,#k857.0^!-g40.69^,#IFire^%`:hom^!4\Se^!J|^!!Lrth^!'w^35?Innkeeper Fire^&_#^.B#^"#b864^"&-847^!:Q^"4lDun Morogh^(A2^!{)op^%H2^%&Q^#&Z^![S.^%&iskip to^(!F^-F86
]=])
TS.Guide:Add([=[

#forever
#disabledungeons
<< Alliance Mage
#name 10-12 ADV Darkshore 1 Mage AoE
#version 2
#group ADV AoE Alliance Mage
#defaultfor none Mage
#next 12-14 ADV Loch Modan Mage AoE
]=], [=[
step
#completewith DeathlessSkip
.goto 1455/0,-833.45,-5021.400,20,0
.goto 1426/0,-1145.04,-5504.30
.zone Dun Morogh >> Exit Ironforge
step
#completewith next
.goto 1426/0,-831.81,-5108.330,30,0
.goto 1426/0,-859.39,-5144.450,30,0
.goto 1426/0,-1124.84,-5283.99,150 >> Travel to the skip spot. Hug the left side of the mountain en route
step
#label DeathlessSkip
.goto 1426/0,-1161.78,-5289.24,12,0
.goto 1426/0,-1173.60,-5313.54,12,0
.goto 1426/0,-1187.88,-5327.66,4,0
.goto 1426/0,-1199.70,-5327.00,6,0
.goto 1^%!D224.33,-5245.58,1^0%9239^"")239.670^1!P24^!!~-5243.93^1!P251.91,-5233.100,8^'!+^%!D241.07,-5180.89,15^'!+^%!D225^"%p086^!#v^0!w224.82,-4952.70,15^'!+^%!D220^!!`4826.62^3%;97.73,-4626.34^3%;78.03,-4408.980,5^'!+^'"48.53,-4396.18,5^'!+^'!k9.36,-437^!%#15^'!+^)"411,-4348.24,8^'!+^'!k4.44,-4333.14^)!-^%!D221.87,-4312.7^4'f27^!)M4290.13^!!j>>|c#wD^"*b^&)q^),`-> Wetlands^!*[|r
>>|c#wEat to full after each fall if you don't feel confident|r^1!f93,-4250.73,20 >>Carefully drop down^+*9side
.isQuestAvailable 983^"*"^.#i2.32,-4216.25^2'e182.96,-4196.55^*!j37^#)V6.63,-4147.02^+%`37^#)V2^!&[4104.03^+%`37^"!Y54.64,-4060.48^+%`37^"!Y1^!!n-40^"+s^*"237^!!4092.6,-4013.35^+%`^%!D4^"-F3998.7^,.v^%!D12.79,-3978.34^+3+^%!D22.72,-3952.43^+3+^%!D1^!"G-3904.^#"l^Z'JBe c^"%b of |c#eSludginn|r (rare) before^"&H^'%Uoward^!%Lcoast (if he's up)^&&tBe c^"%b^%08|c#eBluegill Raiders|r^%0`west when^!&Hr^!&U^!0Zea^&&tAvoid^!%L|c#eYoung^''&Crocolisks|r when crossin^"0Gsea. Wait for them to patrol away^(&/^"!D914.37,-3828.40,15^+0jMenethil Harbor
.mob ^5"J
.mob ^,#?
.unitscan ^%%K^9+3^88.^"!G836.21,-3796.1^,*Q^"!G829.18,-3804.420,10 >>Go in^!65the Inn^+*z^"!G823.8,-3807.180
>>Jump on^##,Chandelier^!%*stairs
>>Talk to |c#fSamor|r throug^""nwall^#"cNOTE: To do this, bind "Interact ^!8%Target" under Gameplay -> Controls i^"+FOptions menu^&"eI^"#IBoat has just arrived,^"6Nthis step|r
.vendor 1457 >> |c#bBuy|r |T134831:0|t[Healing Po^!"=]^!!Cfrom him^!+!they're^#*u.t^!"l ^!#Y Festivus
.money <0.0^,1,^"%J782^",d793.12^-#jhellei|r
.fp^-(0 >> Get^!"(^,(/ flight path
.t^!"l Shellei Brondir^1&wDarkshoreBoa^-&_715^!4/3697.48^T"1+|c#wCook an^%!<3970:0|t|c#l[Chunks of Boar Meat]|r |c#wyou have from out^!%h(there's a campfire^#%k)|r
.itemcount 769,1^1%Z715^!4/3697.48^,#jDewin^7*K^Y)"3^u(?^!!& Shimmerdawn^0'5^4%B^&Av^8%3641.4^!&j58.9^23?575.68,-3719.5^#7j^&.2^&1)^&%4^!#T^6,o#requires^,%5^!#*Start spam casting^#"z2794^!()Conjure Water r2^!'pwto conjure as much water as possible|^%%I^#At^&%B^,#Z65.34,-3724.77^%JV^&#!>> Tak^"1Qbo^">`^'%C^*!.^%"H^#%?^*"iWizbang^'#[9/1,601.35,6358.29,60 ^%1#f^"'Uboa^'5}'re closes^!>_^!4{^!%>^"!.^/"S^#%?^*"iWizbang^""<Kite 2-3^!5MPygmy Tide Crawl^%60^!#,|c#fWizba^!"&(Remembe^!6,use^#"#5848^!!uFrost Nova]|c#w) Kill^"4h^&5{accep^"+~ques^!>'mob Pygmy Tide Crawle^%!0^/"S^#%?^82_9/1,533.23,6399.77,0^!>@^).'Laird^%4~bBuy up to 20^&/m1^""qLongjaw Mud Snapper^,,F^(-'>> V^"-!Trash
.collect 4592,20,983,1^:8|^Y!m6.51,6389.29^,*`^!!528.65,6404.14^,8*^"!57.16,6417.6^#Em^!7[up^"6\^%%Ztop floo^(:M^!!519.48,6405.89,8^.*6^*#>^*'!^2&O519.48,6405.89^,.*^&#:
.^#"C983 >>A^""BBuzzbox 827^&,%^#!U Cranktoggl^7W,>>^%)Q^8*_you kited. Loo^!)9m^%@ei^!5;l^#(w Legs|r
.^%%a ^#&A^:)*^<%a489^!,2450^/Dh9/1,470^!,2525.53^,Wy^!!|492.62,6580^!OK^/02|c#fThundris^&">sticky^',tlmondBags^+"(488.69,6564.83^-'wDalmond^(&q4182^(2n^!.D^(5k63^".nSmall Brown Pouche^#'%as^!)Cneed/can^)2!almond^)7V500^1,454^,:@^/#j^,"L^(#<^&(B54^((7ashal'Aran^'(C58^'(7Tool^!;Cthe Highborne^&!1^%#< Windweaver
.skill cooking,10^%:B^+"K^'#< an^"#BAlanndari^"!5^%(A54^((7ashal'Aran^'(C58^'(7Tool^!;Cthe Highborne^&!1+^%#< Windweave^,)v^+#f^&(C2178^'(7Easy Strider Livi^-)!472.97,6557.85^&!1+Alanndarian Nightsong
.ski^(%O<^'%D^)1i^')l^>+h62.49^"*z97^1*o14.68,647^!\q^/*n383.89,6445.6^!24^,*k362.93,6434.27,12^3*Gerenth^(*,^(1h^')l^,%:erenth^*%&Tharnariu^*#j8^(#ZHow Big a Threat?^("qerenthi^,)d362.93,6434.27^("41^("(Plagued Land^,)d397^"0c37.76^)"qarnariun Treetend^%+p^84'$"m9V^(F<^!8-<20^C1d569.26,637^!as5^/6H96.11,63^"%h5^/6H92.84,6265.72,5^.&'600.70,6228.600,5^/6H67^!=i154.370,5^"6'^!3.^63%$"=2[37.60,6025.99,75^&`!U^&A_4335^!'G^'(\'s Hope^"F;on a^!"_Rabid Thistle Bear|r. I^"K+a 50-yard range^1\<as^!Ip^!Fg^%A[91^"4PRabi^#49w(Instant Melee: Reduces ALL health regen by 50%^!"610 Minutes^!Ie^&!s2118,1
.use 7586^(WoRabid Thistle Bea^1(F393^!#Y993.24
>>Ru^*\_Furbolg Camp^'_}not attemp^"f;^!O@th^!A\^![}ackwood^!/Utalker^,!w4^.L1^!!&11.40,5873.15,6^/,p00^!#~788.0,6^/,p^"m:5680.58^1!515.33,543^!z?$%F'o02.02,5726.433^-1*ysha^*6h^(@-The Fal^!d0Ameth^#6F^%V;entinel Tysha Moonblad^2?TRelics^"HW^"c<pul^!P9|c#eLady^!!egazer^'j~if s^#jD|^)fpLady^!!egaz^3.JF^"Y?^&/cCursed^';u^(6heWrithing^';u^0/D|c#l^&;t^#!D^&&5^&/cWai^!!.^&;ts|r only ^(Vsi^!M+r ^#h3^')'5^!#Zmob Cursed^);umob Writhing^(;u^/#-148.09,5575.78
>>Click |c#p^3"7|r o^"bpground^#&3This^%&I second^!%v time^+)+53,2^0#.105.52,5770.100
>>Click |c#pThe Lay^+"/^f"U^%?_^"Gf^!'"^Q)~turnin^#)>Turn in^`)1^"Gf^#(<^*!c206.39,5802.41^06+117.96,5820.3^16N71.46^#./^16,87^!}%713.7^16t93.07,5585.83^06+165^!-m^!G;^%5f^*!c242.41,5641^36P206.39,5802.41^\&|$"L,2^0:\^/\kVile Sprit^!!C^(CqAsterio^!y:^~\)Vile Sprit^1*e48.53,6748.6^-@=Asterio^"L;^%&e4^!a:^#&U^3Hb^!u&^1Hi^#&5Asterio^#qA^+-P^"HbF^".V^+2D^!.Aicill^!gm^#4&may be^"3s^"'vHe^!-ks^#%@6197^"Sehadow Bolt^#7lRanged Cast: Deals 55-70 Shadow damag^"nW^'3k^#!+^%+koop
.li^)g@,44.57,36.57,44.47,38.11,44.02,38.55,45.01,39.62,45.61,38.81,45.18,37.51,45.86,36.96,46.91,37.11,45.47,36.01,44.57,36.57^,(z2.33,6736.44,35^.(|8.88,6669.20,35^.BA8.36,6649.98,35^-(|-6^!K4603.26,35^-(|-45.79,6638.63,35^-(|-17^!MJ695.40,35^-(|-62^!\I719.41,35^-(|-130.94,6712^!%:^.!2-36^!!d760.9^1!W^0#W^(.P^,+s^&.1ild Grell^:GOGrell Earrin^!G(^4>=^1+y^(>#6016^!'EPoison^#'5^!=S ^#=\^%'"3^#&j every 3^#3ks^"=,^%3ls)^'.2ild Grells|r^)>%621^"?;Crazed^#'5Self ^#=\: Increases attack speed by 20% at <20%^#=@^+<z955^%,w^)*D^",[ild Grell^e*9^!/B^;/d6^J/A^,(%8^!F5739.5,4^0(p6.75,6683.61,4^0(p7.40,6672.25,4^0()4.00,6601^"+[^/(J15.22,6626.40,4^0(K60.41,6690.16,4^0(K87.27,6708.930,4^0(K65^!T<728.15,4^0()8^!F5739.5,4^0(p6.75,6683.61,4^0(p7.40,6672.25,4^0()4.00,6601^"+[^/(J15.22,6626.40,4^0(K^t%(^)-CDeth'ryll Saty^4Tu^!,VAncient^!>3stone Seal^DJd2222^#3ioo^83W15-25^)3/^()D6^%)8Deth'ryll Saty^&oO$'<2e.xp 11+1100 >> Grind to 1100+/8800xp^D2!^#Fj^%=P^_1S^!0H^;0j7^K>4^6t11^-1T^*sc^0~y^/sC^.d,^-q5^.c_352^3p\1^"kd82.30^.H"^(p(^&0z^!z[^%GT^Oo>^7nL^-#v^+q[^,&Q^+t|^#!m^#s2^%!`^2s#^%%I^3qA^'i<5469,5^8q-^Mn1^%!m^!mP^&&*^0mD^&mZ^)D,^0mD^#%o4761^(%e^1!5^Mm2^#!m^#lS^&&*^,lD^&l[38^(%eCleansing^%!OInfected^+"J^Ps&^,+1Gwennyth^+!/543.06,6342.5^-,PGwennyth^(`\352^(tLWashed A^!3&^&"bGwennyth Bly'Leggon^%Sf^*!.56^!ej6343.01^,%_Cayla^"(pfp Auberdine^!-ee^"KYAuberdine fl^!f[pat^')zCaylais^!4}feath^/'~Gwennyth^-ITone^,"L$#)nZ^&EyYoung Reef^(!,^st#^!3iYoung Reef^,s3^=#d^!Ta^";=Save^%m-T13388^"iEMurloc Ey^%i;you loot ^!wf^%G:Greymist Coastrunn^!!& and^#m)Greymist Raid^!!&^'w@730,3,3^&UKGreymist Coastrunne^#S"Greymist Rai^'(&^0#d^#3O^0#?58.78,6111^"'D^%;p^!;_Beached Sea Creatur^8iu nearby^!!;Greymis^.#{hav^%%a230^"Uo^%K"d Move^!Jm]^NeH352^3sL^+*"$"y(8^,-S1^!DT313.31^*f"Buzzbox 827^*1T^)cvBuzzbox 827^&,{1001^',lBuzzbox 41^1sJ536.51,6365.28,12^.(`^E-D^#"m^#2|^%"`^,2l^%6c68^("=^`2l33.23,6399.7^-!=Laird^%(ZbBuy up to 40^%+j91^"bbLongjaw Mud Snapper^"+Lb^!+<him^)*U4592,40,4681,1^&1,Laird^2"'9.13,6409.82^0!a^%.~425^#l1^*1uerelle^"9V^%706^(t%For Love Eternal^'1,erellean Whiteclaw^1`0Gwen^*H5^%EZ^!6msh^"*Y^&{JNOT go out of^&dg^%+Ls^+,z100^!%%^!K{^.!V^6il^*#D786^!(>488.85,1^.Fc81^!Jj6419.86,2^!<{Run along^!.9dock^%i/^%.oSea Turtle Remains|^1*G854^!56310.26
>>Swim underwater^-.ySea Turtle Remain^++2^#%(^0#n75.81,6381.43^24e96.77,6329.9^1nZ581.05,62^"#O^04c75.15,6144^3n9545.68,6010.2^2lh634.10,5983.6^1m.634.76,5915.5^2"g37^!"D840.^2;s$#6#:634.76,5915.5^2"g37^!"D840.4^&L=78^"&D^&L,7825^+K|^N8n^'?f^+!/539^!5'36^!%J^c.T^"#U^)GA^M3. << ski^3vaEquip^"."new creps (Equip^"*{T13253^#piandco^!ugBoots])
.use 15398^)JO1539^!<1itemStat 8,LEVEL,<1^1Mp515.55,6406.32^#.:===PAY ATTENTION===^&.<^#!F^"<_fShaussiy^&.<If this is^"."fir^#8y doing a Hearth^"[:Batch, watch^!*{guide^!-vit below^&.<Open^!*{"Set Hearth^![:" menu, then^)Zp441^"=LHearth^![:]
.hs >>^!=:Hearth^"[:BATCH^"=-^'C1to Ironforg^!3j^#'_Innkeeper ^%#a
.zoneskip^&!*^,8[55/0,-928.40,-4614.5^-IfDink^!(0raine^!UJTra^%~Tclass spells (Fireball r3, Dampen Magic)
>>Total Cost: 12s
>>^&|iyou^!y1want mone^"3ua^"7g02^"!oBronze Tube] (8s each^"mfThelsamar flying (1s 10c)^'U9ink^+'?^%%S55/0,-928.80,-4614.51,-^'Q~55/0,-1249.87,-4793.31,-1^&UQ517^!*1Logout^!'7 o^""Epillar abov^!0ufDink^!}( che^";qfCogspinner|r^!"ba^"7g02^"!oBronze Tube] i^!4! wish^)+}4371,<1^0[|418^690+^!IWtart spam^!(uing^%EQ79^"!?Conjure Water r2^"I/to conjure as much ^!6{ as possible before taki^#8#^"Nw^#7N << Gnome^-"q152.39,-4820.9^!D.^*.:r^+Pl6392^';FReturn to Brock^'-Tryth Thurde^,p(^#"h152.39,-4820.9^!D.^*.:r^#.)fly^(#o>> Fly to^'#o^'-Tryth Thurden
]=])
TS.Guide:Add([=[

#forever
#disabledungeons
<< Alliance Mage
#name 10-12 LAUNCH ADV Darkshore 1 Mage AoE
#version 2
#group ADV AoE Alliance Mage
#defaultfor none none
#next 12-14 ADV Loch Modan Mage AoE
]=], [=[
step
#completewith next
+|c#wNOTE: The Launch route contains quests that are VERY difficult to do solo. This is specifically for either heavily crowded servers where you can group up for the harder quests, OR players who have mob taggers|r
step
#completewith next
.goto 1426/0,-831.81,-5108.330,30,0
.goto 1426/0,-859.39,-5144.450,30,0
.goto 1426/0,-1124.84,-5283.99,150 >> Travel to the skip spot. Hug the left side of the mountain en route
step
.goto 1426/0,-1161.78,-5289.24,12,0
.goto 1426/0,-1173.60,-5313.5^4!E87.88,-5327.66,4^0!A99.7^!!*27.00,6^/!A224.33,-5245.58,1^0#'239^"!,239.670,4^/!A243.5^!"j43.93,4^/!A251.91,-5233.100,8^/!A241.07,-5180.89,15^/!A225^"#\086^!"c^0!B224.82,-4952.70,15^/!A220.88,-4826.62^3#)97.73,-4626.34^3#)78.03,-4408.980,5^1!A8.53,-4396.18,5^0!A89.36,-437^!"m15^3!A11,-4348.24^1%T184.44,-4333.14^3'41.87,-4312.7^4&m27^!(U4290.13^!%T>>|c#wD^")PDeathless Dun Morogh -> Wetlands^!)K|r
>>|c#wEa^!,tfull after each fall if^!,#don't feel confident|r^/![4.93,-4250.73,20 >>Carefully drop down^+)+side
.isQuestAvailable 983^3(p92.32,-4216.25^2&l182.96,-4196.55^*%T37^#(`6.63,-4147.02^+#g37^#(`2^!%d4104.03^+#g37^"!*54.64,-4060.48^3!E1^!'l-40^"0Y^*(0^#!7092.6,-4013.35^2!E04^",H3998.7^,-y^#!7012.79,-3978.34,2^)"Y^#!7022.72,-3952.43,2^)"Y^#!701^!!I-3904.^#!n^Z&LBe c^"#d of |c#eSludginn|r (rare) befo^#1z^(#Yoward^!#Ncoast (if he's up)^&%vBe c^"#d^%/%|c#eBluegill Raid^!1-^%/Iwest when^!%Jr^!%W^!/Eea^&%vAvoid^!#N|c#eYoung^'&(Crocolisks|r when crossin^"5*sea. Wait^%7Ym to patrol away^(+'^"%_914.37,-3828.40,15^+5IMenethil Harbor
.mob ^5!I
.mob ^,">
.unitscan ^%#J^9*2^86t^"%_836.21,-3796.1^,)P^"%_829.18,-3804.420,10 >>Go in^!4|the Inn^+)y^"%_823.8,-3807.180
>>Jump on^#"+Chandelier^!#)stairs
>>Talk to |c#fSamor|r throug^"!mwall^#!b^#9B^!8[this, bind "Interact ^!6jTarget" under Gameplay -> Controls i^"*EOptions menu^&(aI^")EBoat has just arrived,^";5this step|r
.vendor 1457 >> |c#bBuy|r |T134831:0|t[Healing Po^!!+] |c#bfrom him^!)kthey're^#)b.t^!!W ^!"E Festivus
.money <0.0^,/v^"#8782^"+N793.12^-"Uhellei|r
.fp^-&{ >> Get^!!2^,&z flight path
.t^!!W Shellei Brondi^2<yDarkshoreBoa^-%I715^!2z3697.48^#"-I^")EBoat has just arrived,^";5this step|r^"?ECook any|r |T133970:0|t|c#l[Chunks of Boar Meat]|r |c#wyou^"=.from out^!*J(there's a campfire^#*M^!&<itemcount 769,1^2%p^."_^)%FDewin^7)8^Y'k3^u',Dewin Shimmerdawn^0&!^4#/
#label^:#!641.4^!%T58.9^22,575.68,-3719.5^#6T^&,|^&/q^&"~^!"@^6+Z#requires^,#!^!!sStart spam casting^#%g2794^!%ZConjure Water r2^!%Dwto conjure as much water as possible^&Hy^,#5^-"W65.34,-3724.77
.zon^)"!>> Tak^"0Nbo^"=[^'#@^"!l^,#5^##<^*!fWizbang^'"W9/1,601.35,6358.29,60 ^%/~f^"&Qboa^'4z're closes^!=Z^!3w^!#;^"!l^/!O^##<^*!fWizbang^"!9Kite 2-3^!4JPygmy Tide Crawl^%5-^!")|c#fWizbang|r (Remembe^!5)use^#%g5848^!%ZFrost Nova]|c#w) Kill^"3e^&4waccep^"*{^!IC|^#2i^/"Q^J#A^+7B9/1,533.23,6399.77,0^!=6^),zLaird^%3sbBuy up to 20^&.c1^"!gLongjaw Mud Snapper^,+<^(+z>> V^"+tTrash
.collect 4592,20,983,1^:7p^C#:^+7B9/1,536.51,6389.29^,)S9/1,528.65,6404.14^,6}9/1,537.16,6417.6^#Dc^!6Oup^"5P^%#Ntop floo^(9C9/1,519.48,6405.89,8^.),^*"4^*%t^2+<^+!`^,&g^'!7.^#(0983 >>A^"(/Buzzbox 827^&0m^#!7 Cranktoggl^%*9^,0;lmondBags
>>^%(C^8)Myou kited. Loo^!(+m^%?Ti^!4-l^#'h Legs|r
.^%#O ^#%3^9'y^8'+$"m&g^(3J^!%;<20^!!. <<^!2"^*#n^'&>^=*M462.49,6525.97^0)|414.68,647^!Ts^/){383.89,6445.6^!!t^,)Q362.93,6434.27,12^2(ITerenthi^&\c^+#BTerenthis|r an^"(:Tharnariun^*'<4^''.How Big a Threat?^&&u+Terenthis^+#c362.93,6434.27,-1^&':2118^''.Plagued Lands^+#c397^")d37.76,-1^&&u+Tharnariun Treetend^##j^'!6^<*L489^!0~450^/IT9/1,470^!0~525.53^1&v492.62,6580^!\4^/:w^"%>undr^'%j#sticky^'7Z^''w^,!Y8.69,6564.83^-2_^#'z^()94182^(=T^!9-^(@P63^"9TSmall Brown Pouche^#)Has^!+eneed/ca^!%1^%<b^"'y^)<F500^1(c54^0*b492.62,6580.9^--MThundr^!%j^&%-5^(%"Bashal'Aran^'%.5^("}Tool^!@4the Highborne^&"@Thundris Windweaver
.skill cooking,10^%?3^,%`hundr^*%GAlanndari^"%3^v"p+^2!t^8'p^**07^("BEasy Strider Livi^-3p472.97,6557.85^*)EAlanndarian Nightsong^-!`<^'!L^*#K-117.84,6820.72^'D@you find a^!2&Rabid^!l2tle Bear|r,^(:e4335^!%b^')8's Hope^#??hen aggro it^1T@as^!Bu^!?k^%:a91^"%cRabi^#%Hw(Instant Melee: Reduces ALL health regen by 50%^!7J10 Minutes^!He^&7+2118,1
.use 7586^(Vo^/#+^6FL^/AOVile Sprite^,A+Asterio^!\!^~@lVile Spri^%n:^#,{Bash1^-,g.53,6748.6^-6<Asterio^"+.urnin^#'c Turn in^4'S^!Wi^1'Z^#%AAsterio^#U)^+.l^"'QF^"AP^+",|c#eLicill^!JQ^#[{may be u^'\EHe^!!vs^#!p6197^"1Thadow Bolt^#(ORanged Cast: Deals 55-70 Shadow damag^"Q=^&'B^%!U^%#{oop
.li^)J',44.57,36.57,44.47,38.11,44.02,38.55,45.01,39.62,45.61,38.81,45.18,37.51,45.86,36.96,46.91,37.11,45.47,36.01,44.57,36.57^+#g22.33,6736.44,3^*f}9/1,28.88,6669.20,3^*f}^!<F8.36,6649.98,3^*f}^!*P6^!9<603.26,3^*f}^!*P45.79,6638.63,3^*f}^"*P7^!,<695.40,3^*f}^!*P62^!A0719.41,3^*f}^"*P30.94,6712.86,3^*f}^!*P3^!o;6760.9^1"(^0%(^#C|^0,Q^#3teWild Grells|r^7CHGrell Earrin^!C#^4/%^1,S^(.g6016^!'sPoison^#'b^!.: ^#.B^%'L3^#'8 every 3 seconds^"-o5 seconds)^%3ueWild Grells|r^).h621^"/SCrazed^#'bSelf ^#.B: Increases attack speed by 20% at <20%^#.(^+-`955^%Bm^)+"^!+(Wild Grell^16@^M*N^"fZ^:/i6^J/G^,(+8.58,6739.5,4^0(w6.75,6683.61,4^0(w7.40,6672.25,4^0(/4.00,6601^"+c^/(P15.22,6626.40,4^0(Q60.41,6690.16,4^0(Q87.27,6708.930,4^0(Q65^!A5728.15,4^0(/8.58,6739.5,4^0(w6.75,6683.61,4^0(w7.40,6672.25,4^0(/4.00,6601^"+c^/(P15.22,6626.40,4^0(Q^t%(^)-CDeth'ryll Satyr^3,q^!,VAncient Moonstone Seal^D:|2222^#3ioo^83W15-25^)3/^()D6^%)8Deth'ryll Saty^+Qi^%4h^_(j^!'`^;("^!lZ^T'Y^+G9
.xp 10+662^!((Grind to 6625+/7600xp en route bac^(F+^(O(^>!y^-F0^)O(^#"v^#Mn^&"h^,M`^&D%38^("DClean^!{L^#DyInfected^(Fj^5M#^-UI9.13,6409.8^#~t^*!s600.70,6425.10^-J9Cerelle^+Ea6^(WuFor Love Eternal^&".Cerellean Whiteclaw^6>}^('-^2Vj^yVG^,JtGwennyth^,%U43.06,6342.5^-*/Gwennyth^(#V352^(KGWashed A^#l@^##+Gwennyth Bly'Leggond^#Bl^+%T61^!/.343.01^-#qayla^"M[fp Auberdin^!ki^%wEAuberdine^2w.Caylais^!,Afeath^/g?Gwennyth^-@zone^,PO569.26,6373.14,5^/c696.11,63^"Tz5^/c692^!H:265.72,5^.QZ^%%%228.600,5^/c667^!jT154.370,5^"bp^;"M^&6iYoung Reef$"!)0^!(CYoung Reef^5m;^4#d^#)J^!tSav^!qT^%VF88^"LCMurloc Ey^%L9you loot^"{L^%>!Greymist Coastrunn^&!/^"{_eGreymist Raid^!!/^'bV730,3,3^!K9mob Greymist Coastrunne^#HtGreymist Rai^&+S^1#n^#0L^0#H58.78,6111^"'M^%)"^!(kBeached Sea Creature^8>9nearby^!!&Greymist Coastru^%#{hav^%%j230^"KT^%Afd Move^!AQ]^#!VThis has a ^%B_^!7\ time^*'33524^2U?^+*,$#/(A^,3B3^!)6993.24
>>Run^)|=Furbolg Camp^#!VDo not attemp^!vmf^!+4^#%lc#eBlackwood^!W6talker^,'34^2U?302.02,5726.433^-3'ysha^*a8^(6,The Fall of Ameth^+:kSentinel Tysha^!0nbla^%26^+,'Anaya^"SBAvoid pulling^"S/ady^!0ngazer^'S!if she's^"Qm^(Pdady^!0ngaz^&#H^*,&Relic^,)9161.19,5684.51^+.;Anaya Dawn^"'w^&%[her^!%L^">0aya's Pendan^!Uc^'!e6^!%!^&PcAnaya Dawn^#)~^05KFall^)&?Cursed^'`J^*Jlrithing^'`J^0%\|c#l^&`I Relic^'J(^&&<Wailing^'`Js|r only i^!=fy're i^!\qr way^,Be^&01^-"B^#L\^."%^0(L166.43,5633.86
>>Click^%.ip^%D%Fla^!,s^M-8957^2(N148.09,5575.78
>>Click |c#p^3'V|r on^!)Vground^N-9953,2^0(L105.52,5770^#<NClick |c#pThe Lay^+'M|r on^!)Vground^N-9953^%(N^#/=^!"S^Q(F^&Gq3 >>^%Dm^_.#^"!d^1+t206.39,5802.41^0;(117.96,5820.3^1;K71.46,5788.^2;*87.18,5713.7^1;p93.07,5585.83^0;(165.78,5^!s;^%:c^+Yj42.41,5641^3;M206.39,5802.41^\)z$"L(l^#'?^"3I^82*$"G1h^/|e-22.21,5999.79,30 >>Go insid^!>C cave^#"P^"3>|c#e^)mAs|r,^!"EMoonkins|r,^&"sRaging^!'Okins|r^'LC(if possibl^"OKisOn^!wj 958^"!'^+Qc54.96,6015.5^,jw21^!&P^"U001,30 ^("O^%=jMoonkin Oracle|r insid^!>C cave^2;.it^+h<00^"`"Wrath^7Ou30-45 N^!A@^%V`,^&!P9^"!F^!IVir^#v_^%!5^,ep20-30 N^!A@^#V`, ^!vU44 N^!A@^%e`over 12^&e>^!#}^&!P8^"dkRegrow^&!=^!dU^"!-H^!!&for about 150^#V`. Rare, but run^")2^!/eppen^!u%^"!pYou ^!8foS h^!|<^5!Mbeh^!Sehe rocks^)"&mouth^%PYc^!@T^"(J^+"6^?#C47^!k%^GU_7,^).<^@oi^+LWDalmondBags^.wz8.69,6^!1*30,^"L|^)"5^#!,|r
.vendor >> Vendor Tras^'Ob^#!,
.is^!"eAvailabl^"EK^1"Z91.97,6582.30^.4Vhundr^"P9^&!z8^)42ools^%#2^(.J^&W<undris^!ATweav^/C+^(!,^-wz72.97,6557.85^-"8lanndari^"U{^&Y<78^(!lEasy Strider Living^'!Slanndarian Nightsong
.itemcount 5469,5
.skill cook^9~~362.93,64^!N4^-4Uerent^!#v^'!|8^*~0How Big a Threat?^'FQ8^)}hHow Big a Threat?^&FQ4761^(`b^1%8^&%@^%!5^1K?41^!im313.31^*<8Buzzbox 827^)!-8^*(iuzzbox 827^&FQ1001^'FEBuzzbox 41^2K@36.51,6365.28^0_S^FZ%^#!)^#YL^%"t^,Y>^#FO4681^jYH33.23,6399.7^-!FLaird^%++bBuy up to 40^%W4918^!0YLongjaw Mud Snapper^"Vvb^!Vehim^)V!4592,40,4681,1^&"%^!!.$"%eo^%%a^!d_^%"b^adOGwen^*m9ark^!"*^!'1sh^"V%^!!&wDo NOT go out of^&:j^%P"s^+A21001^&k/ark^!"*^!'1s^'_8^<8)786^!#;488.85,1^.m[818.81,6419.86,^"hURun along^!+Gdo^!n#^&U.|c#lSea Turtle Rema^!<C^0&c854^!c_310.26
>>Swim underwater^-[ASea Turtle Rema^!<C^("c^#&y^0&b75^!!C381.43^2c/96.77,6329.9^1D_581.05,62^"&C^0c-75.15,6144^3D<545.68,6010.2^2Bk634.10,5983.6^1C1634.76,59^!;Q^1c.37.82,5840.^2d<75^!!C381.43^2c/96.77,6329.9^1D_581.05,62^"&C^0c-$"Y%%0^"u\1+78^,uP7825+/8800xp^U_I^'n5^,!039^!cQ36^!'B^c0L^"&L^)3n^M/. << ski^2)7+Equip^"*!new creps (Equip^"&zT13253^"b-Sandcomber Boots])
.use 15398^):}^!!&,1^":}Stat 8,LEVEL,<1^1>=515.55,6406.32^#0/===PAY ATTENTION===^'WZ^"#:^"cIfShaussiy^&01I^#C#is^"!jfir^#T* doing a Hearthstone Batch, watch^"TSuide^!/jit below^&01Ope^"TT"Set Hearthstone" menu^#DOcast^#3a441^"kyHearthstone]
.hs >>^!B>Hearthstone BATCH^"kU^'qZto Ironforg^!/a^#"SInnkeeper Shaussiy
.zoneskip Ironforg^,4Q55/0,-928.40,-461^#K<^*?9ink^!#'raine^!>zTra^%L\class spells (Fireball r3, Dampen Magic)
>>Total Cost: 12s
>>Reme^!(Wyou may want mone^"6.a^":!02^"%)Bronze Tube] (8s each)^!NvThelsamar flying (1s 10c)^'E*ink^+)U^/"V8^'"B,-^'Bm^""M1249.87,-4793.31,-1^&EB517^!,FLogout^!)L^%[ypilla^!Iiv^!3.^#"* to che^">,fCogspi^"Q>^"Il^":!02^"%)Bronze Tube] i^!67 wish^)(?4371,<1^0Dv41^#Ga^1)F^!sPtart spam^!%8ing^%nK79^"%)Conjure Water r2^"Hato conjure as much ^!3= as^&NJ before taki^#4C^"yp^#3q << Gnome^-&+152.39,-4820.9^!s{^*0Or^#0>^#AM6392^'ABReturn to Brock^'/lryth Thurde^#L<^,&*152.39,-4820.9^!s{^*0Or^#0>fly^(')>> Fly to^'')^'/lryth Thurden
]=])
TS.Guide:Add([=[

#forever
#disabledungeons
<< Alliance Mage
#name 12-14 ADV Loch Modan Mage AoE
#version 2
#group ADV AoE Alliance Mage
#defaultfor none Mage
#next 14-16 ADV Darkshore 2 Mage AoE
]=], [=[
step
#completewith next
+|c#wAs you quest through Loch Modan, save ALL of the |T133970:0|t[|c#lChunks of Boar Meat]|r you loot for later|r
step
.zone Loch Modan >> Travel to Loch Modan
.isOnQuest 6392 << Gnome
step
.goto 1432/0,-2602.54,-5832.73
>>Talk to |c#fCobbleflint|r
.accept 224 >> Accept In Defense of the King's Lands
.target Mountaineer Cobbleflint
step
#completewith next
.goto 1432/0,-2635.61,-5879.14,12,0
.goto 1432/0,-2645.27,-5874.91,12,0
.goto 1432/0,-2631.48,-5847.50,12 >> Enter the Bunker. Go to^!!3top floo^%&?^-!`4.59^!!H2.81^,%*Rugelfuss^)#k67^(#[The Trogg Threat^&#0Captain Rugelfuss^1"kRugel2
>>Kill |c#e^%#'^!&ds|r. Loot them^!&Jtheir |c#l^!&cIntestines|r
>>Kill |c#eElder Black Bears|r. Loot them^!&Jtheir |c#lBe^#&a|r
>>Kill |c#eForest Lurkers|r. Loot them^!&Jtheir |c#lSpider Ichor|r
>>|c#wRemember to kite them^%%"^(#'s|r if needed|r
>>|c#wBe careful as |c#e^%#'^!&ds|r cast|r^!'#2337^!&wCharge] |c#w(Self Instant: Increases movespeed^!#:3 seconds, dealing 40-100 melee damage on hit. Only^!!hable at range)|r
.collect 3172,3,418,1
.mob +^*!z
.collect 3173,3,418,1
.mob +^-%B
.collect 3174,3,418,1
.mob +^*#V^2()729.40,-5534.96^)#eStonespli^!(M^!''s|r and^!"!Stonespli^!(MScout^:#H^"''Stone Teeth^8"8Stonespli^!(MScout^-!k222^!!UShoot^#!IRanged Cast: Deals 14-20 damage)^&"8This is a hyperspawn area. You should not^!)7 to^!(" from here^"'%^",G 224^&%j^0#}
.^%,I 224,2^#%h^0"T
.^%,I 267^&%j^0#}^#%h^0"T^c1`turnin^%0oTurn in$#c0a#label^%,=^Y3s^%%/^"3,^%#~^L2| << ski^A#.586.52,-5740.99,20^/"+56^!"W-5673.30,20^/"+531.62,-5638.34,30 >>Go back in^#!ETunnel^!!5 << ski^.%q513.42,-5618.48^-")881.66,-5351.18,30 >>Jumping Logout Skip^"'k^!!Urazier insid^!/S tunn^"8*Thelsamar^)7v1339^6#2$(s21643.89,-4817^&+J^'DPAlgaz Statio^*D=^')8^,!0659.34,-4822.300^,.%Got^"&Y.vendor >>Vendor Trash^&-:Gothor Brum^*D=^')8^,!0676.82,-4825.93
^!+CUpstairs^,.%Stormpik^!4)^#-d353^)-WStormpike's Delivery << Human^&-f1339^)-W^)0oStormpike's Task^&?Z1338^(?LStormpike's Orde^'?[30^)?MFilthy Paw^30{Stormpik^#D#^+).Entrance$(d(y^,)"xi^*5E^"7Z Ra^<C5^"6'Rat E^!%8^(?Q416^%!=^"7Z Rat Vermin^"!;^"7Z Rat Kobold^"!;^"7Z Rat^%?Ymob^#7[ Rat Forager^"!;^"7Z Rat Geomancer^"!;^"7Z Rat Digg^%!)^#;!^&(p^,,=972.13,-4836.10,4^+.8the e^#(o^%=[Mine^),T307^"!'^#;!G^!!U^+,<971.58,-4854.3^3<!998.33,-4868.66^2;~965.7^!.D91.8^3<F983.9^!.D92.58^2;~955.86,-4919.99^2!6989.51,-4910.05^2!6993.09,-4945.19^2!6957.24,-4945.37^2!6$"W"\955.86,-4919.99^2!6989.51,-4910.05^2!6993.09,-4945.19^2!6957.24,-4945.37
>>^%'P^!'=Miners'^!"t|r on^!#<ground.^!*yThey share ^!G/point^".%^/+b^!Z)^*'f^'+_^,1=5824^!1*Quick Flame Ward^)0|^"MfGives 10-^"0G fire immunity) and^#155824^!1*Fire Blas^,Mv^&0n^"M`20-30 Fir^%0+)^(-)307,1^++:xi^.E0^2*pExi^""5^8*9oop
.li^*a9,34.38,17.67,35.44,15^!:D7.15,10.53,39.38,10.92,38.46,14.43,39.67,18.12,39.84,24.83,3^!:E2^!8337.15,24.53,38.85,21.25,37.89,18.88,34.38,17.67^."\42.06^!:J2.55,4^0DA971.30,-4769.69^1!E3018.47,-4681.21^1!E3079.98,-4688.38^1!E3054.6^!!+52.9^2!F3087.9^!,220.83^1!E3092.67^!):4.27^1!E3023.7^!*,80.88^1!E3018.47,-4938.7^2!F3065.3^!!O78.41^1!E303^!!z-4834.81^3!E^1!T^23f^&U2,^-(&^"2V|r,^-(&^"2>s|r,^&VM^/1y^L3M^5=Z^1")^*=015^"[vThrash^#,E^"<ws 2 extra attacks e^!C"10^%<>^#;Q$"/8w$)kMZ^&59$"4P/^&59^qNi07,^!b"^%M0^ML"^45/1.01^!4"4,32.69,28^!4l4.93,31.55,36.78,33.19^!455,32^!3o8.15,38.16,33.53,4^!4Q29.87,53.51,29.58,46.54,29.95^%4)7.09,40.10,29.03,33.44,27.19,29.01,25.77,25.60,23.64,22.20,31.01^!4"4^.[N49.1^!0,44.45,35^/4b895.45,-501^!hJ35^7@"506^!9K35^05+08.26,-5098.06,35^37143,-509^"9Q5^05+46.05,-5189.48,35^04b18^"dI233.08,35^/4b817^"c8471.86,35^/4b809^#c84^!![35^/4b81^!"W-5220.39,35^/4b^!e48,-5225.170,35^/4b794.49,-5102.66,35^/4b743.74,-5021^!"k5^/4b704.5^!5`58.430,35^3hk^"&995.890,35^/4b^2(6$(\5T.xp <13+5500,1 << Gnom^2bMBoas^+<Pangy^&2.^&%6^%@9^h(TGrizzled^+'b^&@:^e'gCliff^'&u^&@:$%i&|^/(D^%!)^F*7^0'6^Q)p^)&*^6)?>^5)%^.I}9^!L`5354^!~,^"HB^):#Brock^'%zfJern^&#L^!T.can be^%wdor out^&wabuilding^(9j6392 >>^%9SReturn to Brock^'(y^%9>+Brock Stonesee^!).^-I|4^!Hz5366.820^&j>436^(j2Ironband's Excav^#<6^-JC0.68^!y<8.91^&9?+Jern Hornhelm^K%z^,!8^+%2^*#oHe^G#\^I!y^#!(Jern Hornhelm^&%z655^*%l.is^!@\TurnedI^"#+^!%`^'qF$#i>n5^0U[^-Ad5^1U[^,A;5^1V&^,@s5^4Y,^)@G5^1V&^,@&5^1U[^,?[5^0U[^-?65^0U[^->m5^0U[^->E5^0U[^.=~5^0U[^-=T5^0U[^-=/5^0U[^.<f5^0U[^.<=5^0U[^3(6xp 13+8675 >> Grind to 8675+/11400xp^&+&^"+A$*n*s^9+d654^++A654^(+0^+De^)WH^*4m^#*z^/cI^,&?266.44,-5656.1^3'7354^!v.5726^4#j34^"(g-5738.42^2&E781^"#'702^!)F^*Z,war^":[Aldren|^"ZT^(*~^0DC^,&?781^"#'702.54^,6qAldren^(W|1214 >> |c#bBuy^"s9^#?S491^!?HWise Man's Bel^"pVbfrom him (if it's up^!>!^#5!Avail^!>/298^,+&^+6p^%;j^(@aMagma^!`|^#<#298^(;v^';_ Progress Report^'=lProspector^&;k^-#5^!n)9,-5694.63^&?u^#;z^%?d^B>E783.63,-5713.77^'=lMagmar Fellhew^)'.436^.1%^#vg^%;[P^-#5^!n)9,-5694.63^,!0^%;j^(<(298^(;v^';_ Progress Report^&;QProspector^&;k^/;"436^N&{816.1^!"}86.250,3^/%B4013^"C!791^!5L^/!34124.56,-5742.100^1uH425^#1e650.48,1^/Yt4296.41^&#L^,*~^!#9Daryl^/*\^"#y^1*;4296.41^5#LDaryl^)#,57^("{A Hunter's^%*<^#"NDaryl The Youngling^)%;^/(B^46s79.89,65.91,76.70,74.44,74.74,69.21,77.03,60.55,76.09,57.94,77^!0B5.98,79.63,59.85,79.89,65^!Cp^*!.4197.38^!#L9.97,4^/Yt4109.39,-5856.89^2!E055.3^!+V6^!Hw^2!D18^"5Q601.3^3!F092^!4d5553.35^3!E2^!1A-5517.30^3!E90.21,-5588.49^3!E^1!T^2a?uzzards^*wc257^%N&^'O7uzzar^!)-^&#F5^"l2^H(m$"#''^T%n^#,>25^,k1^M+!^!#ZC^(%*$+7B~$*Ij/$+>VP780^+VM780^(V<^/FE
#sticky^%G{Kadrell^.&902.07,-5398.2^2Ib2945.1^!s|60.2^2I93015.71,-5335.73^1I83025.09,-5318.44^1I83017.64,-5274.66^,>KKadrell^%/nfKadrell|^!0gwpatrols along^!Q4main Thelsamar roa^!L!^%N;16^+>)Rat Catch^!=I^#=d^(0+ Kadrell^:>~$"\t%^\yn^%Dk^"SI^%!8^9S<^#Mi301^(M_^"S( to^!Qjforg^/"s^DwI^9M!$"l"p^&#@^!!&^Sy_301^(M_^"S( to^!Qjforg^/"s^F%|^+YQ^T%E^-!1^-!o^2#j^P}!^a"h^"-}^=Li2966.0^!1c65.72,12^0-:69.92,-5377.12,12^!#mGo^%#0the In^-\=2954^"Nz394.10,1^3c@Vidra^#KO^/4G4^"Nz394.1^-#lVidra^)|J1^)b@^'0sBlood Sausages^(0b^*-*^'0sBlood Sausages^&%,^!!2 Hearthstove^4!i2.55,-5381.91^#&-Do NOT get rid of any of your extra^#Aj3970:0|t|c#l[Chunks of^!?J^!D0]|r
.skill cooking^""- Cook^!Ah3970:0|t|c#l[Chunks of^!?J^!D0]|r into^!Ah3974^!A_Roasted^!?J^!D0] until you^"Ai397^"gQCooking] skill reaches 10^4!i2.55,-5381.91^,!AYanni^%&/^!ghas many^#Aj3634^!A_Small Brown Pouches^"g<as you^!BF/ca^'0;^%&+o below 45 Silve^!k~^#mp>> V^"moTrash^)1G133^%9t^/*Z#requires^&5v+|c#wStart spam^!F=^!+N^"G\79^"!KConjure Water r2^"GFto conjure^!!auch water as possible before taki^#6uflight^%(a#requires^69\29.93,-5424.95^,"&Thorgrum|r
.fly^'.2 >> Fly^,.5^#&sThorgrum Borrelson^)1G133^5-555/0,-1303^!8N4631.08^,"&Stormpike^(+K^#.I^'+9^0.9^/mg^&![^)"N301^&">ski^-'!Monty^/"05.14,-461^">)^'g+^#"'158.00,-4816.48,-^'g+^%"'17^"!z83^!Df30 >>Logout Skip to^!%:^%1aof^!%:Deeprun Tram^+)H^#"'24^"C24793.3^-)%Cogspinn^*'S5175 ^((h^%(T02^"&1Bronze Tub^"ME^'t+^!s}s up^!!P^""jGearcutter Cogspinner
.itemcount 4371,<1^3jLMonty^."017^"!z83^!Df^!lI^-/TDeeprun Tram^,!l^!!|^(4!666^):F^%!<Rat Roundup^(B-nty^.zVUs^"!B^"/t42^"0;^%B8^!f6Flute] on^"{Vc#f^%!<Rat^!UAn^/!A^'iG6661,^'9d^%!<Rat
.use 1711^"eT^,!0^!!|^&-yWait ou^!V< RP|r^():^%7F66^*(D^%!<Rat Roundu^));timer 13,^%!<Rat Roundup RP^():^#3{666^!BF^#3kMe Brother, Nipsy^(B-^!!zzoneskip^"'lwind City^"%E^#Ut^1!D whils^L,J^,%Z^!"L|r^%&h^!"T ^6+p^(#}^*HV^7"Z^#"L^'-o6662^#1=^()4 << Human^""9^,"/ >> Ente^#-~^'")^E3E^&)(3/0,574.95,-8388.30,2^)>n53/0,614^!s68380^!Ta^)>n53/0,63^"Qp8342.22,15^2;.Billibub^-:o53/0,63^"Qp8342.22^->Gillibub^)*s519^k*c^%"+^@/e^,"Y00.08,-8427.^.DHFuren^(4c133^*?K^&3{'s Orde^'!+Furen Longbeard^C%I663.94,-8451.76^1#I86.79,-8473.2^2#J78.86,-8562^![P^.#G711^""F58^!w0^/#H737.60,-855^!Z/^*B4^!"N719.86,-8550.36,1^!CJ^/"}aros^2"b719.86,-8550.36^.._^%Cd^-":aro^!v[^%Fa99^()fHumble Beginning^'E"^!!? Alexston^C&+739^!\J8661.6^,|5^""#20.67,-8699.06^+|4^""#28^"*Q71^!ab^*|3^"#z99.16,-8743.8^,|5^##z4.29,-8775.79^+|4^&%?25,-8815.41,8^/%J4^!b38820.34,4^/%J7.46,-8818.01,6^-"u8^#FN8965.28^%Gh|c#wJump up on^#7vtorch, then drop dow^!I5get und^)+j^'1?ith Shadows on "Fair" or "Low",^!D.^#2Dmiddl^!-LDerek^"-Hinosaur's feet (the ^!CFer part^%3Sdirt) just^&C\he blue void^#"Owalk straight forwar^'")NOTE: There is a s^!FUchanc^!!Edying us^"COis method. You^!P*also w^#(Qthe Mage Tower normally i^!J# wish|^'T,^"#.61^"1"990.47^5M3Jenne^.Ls^"#.61^"1"990.47^,(VJenne^)L418^*9}Mirror Lake^)6Nraine^!E[Train^"H/class spells (Fire Blast r2, Arcane^!tH^"lYr2, Arcane Explosion)
>>Total Cost: 27s
>>^&q"you may want money^!o.Potions (1-3s each)^!\bScro^!"L50c^&!*^&-{^"#J Cann^E-d887.22,-9017.8^,W|^"#q71.36,-9013.14^+W{^##q8.8,-9004.27^/+-877^!Dl9008.03^0*B63.96,-9001.40^/+-92^"ld901^!p.^/+N962.63^##f73^0+O94^"/+9009.38^,W|^!#q942.34,-9001.49^!+->>Exi^"==^'&+^+#|948.6^"#g^#Y!^2%AChary^3/C948.6^"#g4.50
>>^"7}^8.l^&!t^%;/1307 >>^!:SBu^%Sw485^"U.Lesser Mana^%(:^#SNnd^#:s483^"U.H^#})^#(9^):Ter (i^!-|y're up^!|G^"(C<0.01^!gI^"'d^"!t Yseria^E'N52.40,-892^"w3^/&K^"vy-8901.2^26S89^!'#8904.59^16Q58.31,-8878.7^16S810^"2M832^!w&^/&K27.5^!0w50.1^11V822^"2+86^!vj^4"/Adai^!I&^"(C<0.009^,Tk^"%V22^"2+865.6^B(=^&!Z^&'i16^('\ non-i^%/,^%'"943^"Za^"-s^,@J^:&L09^'&-^!!Z Gilro^'KM^0Q\^1=~1.38^!"D^!~j^/<%680.6^!#229.3^3<'7.4^!"E47.3^,d<^#8*3^#6o91.51^0<&68^!#u-888^!6B^4!tRoberto^#(d^&Qb^,6\^!#u-8888.01^E:vRoberto^+[%^%FG62^!d{[Cask of Merlot^+&b|r
.co^"4~1941,1,116^(P#^#!> Pupellyverbos^DD-^'#}8.67^1=C35^##T63.81,8^2"YKeldric^,,5^2G\5^##T63.8^-V.Keldric|r through^!!\wall^''D25^2-T3^!d{^%-8^8,f^=&S^'P"Keldric B^!bC^2joBank^-GV7.59^!!t9.8^#"_^''p^'IiBank^1EP^%Nb932.9^-MBNewto^!K#bankdeposit 769,^!Kd73^!Dp7,^"'Q711,1478,1712,3012,1180,1181,3013,688^!F8Depos^#5Wfollowing items^"jb^!(fank:
>>^)k.^"j{^+js
>>^6Lg
>>^!Lg88^"L`Murloc Eyes]
>>^"SE88^!#:^"9S^!Wyask]
>>^9(/
>>^2-#
>>^!(/83^"Y-^"h[Egg]^'Ptewton Bur^!(l^9)B^%Nb932.92
.bankdeposit 769,^!Kd72^"3aDepos^#5Wfollowing items^"jb^!(fank:
>>^)k.^U%w^6#|^5"g^(Qi769,1^.Qj1^)Qj^"'2^["L^%'6^\!b^9%w^Q%:^5"g^(Qi769,1^)Qj730,1^)Qj^"'2^V"L^*';^T!b^q,(^@#9^0&z^o"_^!&#^W!\^?%9^o#S^d"J^W!\^z(.^s-l^\)S^{+e^p'=^>"\^3"8^[!a^(#G^@?-2^#Vf60.76^"IA^)5jInn^-Y)3.7^!`I67.93^*B~T^(G~llis^":p^#"LInnkeeper Allis^%S`^,!03.7^!`I67.93^#Z@===PAY ATTENTION===^&ZB^#;%|r^"Fsllis^!:p^"Z?Ope^"[m"Set Hearthstone" menu^#Zbcas^&F=41^"&=Hearthstone]
.hs^#=iwHearthstone BATCH ^!=.^';Zto Auberdin^"~%^""KInnkeeper Alliso^#mL^!pNDarkshore
]=])
TS.Guide:Add([=[

#forever
#disabledungeons
<< Alliance Mage
#name 14-16 ADV Darkshore 2 Mage AoE
#version 2
#group ADV AoE Alliance Mage
#defaultfor none Mage
#next 16-18 ADV Westfall Mage AoE
]=], [=[
step
#completewith DeepO
+|c#wSave any |T132917:0|t[Light Feathers] you get for later|r
step
.goto 1439/1,533.23,6399.77
>>Talk to |c#fLaird|r
>>|c#bBuy up to 20|r |T133918:0|t[Longjaw Mud Snappers] |c#bfrom him|r
.collect 4592,20,982,1
.target Laird
.isQuestAvailable 982
step
>>Talk to |c#fBarithras|r and |c#fGlynda|r
.accept 947 >>Accept Cave Mushrooms
.target +Barithras Moonshade
.goto 1439/1,497.21,6427.72
.accept 4811 >>Accept The Red Crystal
.goto 1439/1,473.63,6439.07
.target +Sentinel Glynda Nal'Shea^"#h#label^#'a^+!b45.46,6536.01^,#cGorbold^)#682 >> ^#!{Deep Ocean, Vast Sea^&!CGorbold Steelhand^0&t492.62,6580.99^,#cThundris|r
.turnin 4761 >> Turn in Thundris Windweave^'#54762 >> ^(!{Cliffspring River^&!CThundris Windweave^#&u^+'nMistV^,&n92.18,6666.14,50,0^,&n65.33,6925.96,50,0^-!c8^!"9985.78,50,0
>>Kill |c#eDarkshore Threshers|r in the water. Loot them^!'#their |c#lTh^"!T Eye^!%\^%#2 1001,1
.mob ^/!c^1&:38.91,7077.48
>>^%!;^!!(Silver Dawning Lockbox|r through^#!Gll of^!!Gboat^",.wUse your "Interact ^!#*T^!#S" keybind under^!!B next to^!!Garrow location^%,0wThis has a 5 second cast time^"+@^"#0 ^"+,^)'q^0#%349.18,7133.81
>>^%!;^!!(Mist Veil Lockbox|r through^#!Gll of^!!Gboat^",.wUse your "Interact ^!#*T^!#S" keybind under^!!B next to^!!Garrow location^%,0wThis has a 5 ^>#q^#0Q^*#8292.85,7083.1^1)1^y)c^*#8292.85,7083.1^1)1^q)c$"L(e^+*)next^(3Cthe^%1l884^!1aMurloc^!'l^!1Dwyou loot ^!1>t^"!Tc#eGreymist Coastrunn^"#-|c#wand|^!"beGreymi^!2F^!#-^0'L196.56,6958.7^.)oBeached Sea Creature|r o^"#&ground^E(+^&0p23^(0eBeached Sea Creature^0'L193.29,7084.03
>>Click |c#pBuzzbox 411^(1E100^*17Buzzbox 411^&0s100^)0fBuzzbox 323^1!}SeaTurtle1^+#i81.28,7118^&#q>>AoE^!#BForeststrider Fledglings|^8"yStrider Meat^)7,5469,5,2178^%)8^0!~eling^<"n^(*F^!;3talker Runt^(<(e^!;3talk^!'<^7!b^!;3talker Fa^!!g^+)G^!<omob^";4talker Runt^")6^!;3talk^8(}^(*FRabid Thistle Bea^!';^"&8Be careful as they^!%|^#(O591^"(ERabi^%(6(Instant Melee: Reduces ALL health regen by 50%^!!T10 Minutes)^*)I2138^%)8Rabid Thistle Bea^%(|^"08^5"W46.57,7433.8,80 >>Travel toward^2&j^"!n|r^0Bc4725^7/"^%.`^8.S^..3^+-QWarrio^!-c^%&|^&-LNett^5-A^)!V00^9,w^"!n^c,N5^4+f^"!n^1%S^"<I^(%9$"Q)&^"<I$"z'>RedC$#A-)^#D8^)'s-383.77,7222.89
>>Us^')+4865^!(zEmpty Sampling Tube]^*7v^(!q476^!!cuse 12350^1!5RedC^6%k^w%D^1!5RedC$"l#!^#'+edC^,&}144.04,6209.82,40^/1f|c#p^,Os^"16On^!10^!P&^#!(^*#&Bash$"D-<^5+oBash^<"p^w"6^//I-144.04,6209.82
>>Run^#T.|c#p^,Os^&)*Remember to pull^&0*Raging^!!4kins^!Dkat are leashed togeth^!\%^(,)811^,Kn^!#}^+@e66.43,5633.86,175^57npAncient Fla^"45^''.957^67&^+@e61.19,5684.51^+P)Anaya^!M{^"C1^&#Wher^!#I|c#lAnaya's Pendan^#%o^%I(63^!+wnitscan Anaya^!M{^"C1^1@k66.43,5633.86^&@F^#!SpAncient Fla^!45^NIQ57^%Kn^+@e61.19,5684.51^0F:108.79,5608.10^0F:155.95,5757.00^0F:$")"-^L"-$"9%|^,03^!5;$"`,fR^!5;$#"Bj^dCt^,PA^.B~^*Ow^%.l^"A"ST^,Te11.62,5618.58^.+G^2D`^NAe^*Lb^5A"loop
.line^'Qi,38.74,5^!(V39.91,58.50,39^"jq.60,39.87,66.31,39.98,70.55,37.40,70.05,38^!ff7.72,38.50,63.73,38.74,5^!'I^+BZ04.20,5796.300,45^-'g327.56,5778.830,45^-'g372^!(U556.130,45^-'g330.18,5437.8^1!5322.98,5252.65^0!4491.97,5274.48^0!4411.40,5376.23^0!4419.92,5550.46^0!4^2"0$#ABb^"*.^4#l9.26,56.72,40.21,56.23^!#"6,55.22^!#"0,54.38,40.24,53.47^!#;1,53.0^"##0,54.38^+!/370^!cn85^!_Y^/3j307^"*C77^3cI324.29,5922.0^1cG328.22,5^!_Q^1cl30^"4=998.4^1dT373.41,6018^!(e^.3i328.22,5^!_Q^#cl^(%oBlackwood Pathfin^"DC^&-(Blackwood^!ng^&/S^2%K|c#eBlackwood Pathfin^"DC^)%22152^!%!Thrash^##sCharges 2 extra attacks every 10^#+Ts),^&-(Blackwood^!ng^&/S^)%26022^!%!Gust of^!ng^##smelee-range aoe stun^+#*985^%)k+^1#@^(!,985,2^")i+^1"+^143Auberdine^=5}^{CW^60c63,51.2^!/\33,50.00,38.18,48.4^!/N73,47.6^!(Z49,47^!-C^!,e47.13,41.67,49.47,41.45,50.84^#/[51.25^2,v6095.42^1i>31.05,6150^3:,440.88,6218.99^1i>04.85,6253.93^1%o55.07,6^!-F^1"N229.97,6275.3^1"N212.28,6173^3oZ226.69,6113.3^2"N^0"\$"N=\^"/<^'&j^+8=43.06,6342.57,15^2LQfGwennyth^,Ea8^1qs536.51,6365.28,12^.oS43.06,6342.57^,~&Gwennyth^*}j^"7"^&hp^/6p^'}g^"p!^1!F^&od^'!+^"bs^:!F^!{! ^%!e Bly'Leggond^1o[533^";y99.7^-!vLaird^%0HbBuy^#M}20^%sm918^!.HLongjaw Mud Snapper^"6Ub^!?1him|r
.vendor >> Vendor Tr^!LF^%%C4592,20,47^"D4t^!{! Laird^A"n9.13,64^"SP^/"9600.70,6425.1^!d%^)!qCerellean^(![963 >>^%!FFor Love Eternal
.t^!{! Cerellean Whiteclaw^1,vCliffRi
+Equip^'YN797^"5Vear of Grief]^"`[5611
.itemcount 56^!SP.itemStat 17,LEVEL,<16^M&`Allyndia^*&'15^%5d796^"EDelon Juice^)%E^%Se^"#u1205,15^-#gAllyndia
.money <0.150^#`O^G&WAllyndia^*&'1^%%n2796^"EDelon Juice^)%E^%Se^"#u1205,1^.#hAllyndia
.money <0.100^#`O^G&WAllyndia^*&'5^%5d796^"EDelon Juice^)%E^0"y^A%_0^&%6^=Y5488^!2i451^!CS2^/2Z87.38,6481.870,2^/2Z89.35,6506.32,1^/Yy|c#fHollee^3p>89.35,6506.32^,!qHolle^)H}729 >>^#HgThe Absent Minded Prospector^'"Yrchaeologist Holle^1,a488^!2i564.83^-)UDalmond^(+7418^!.C^%!Qas many^%+m63^"BYSmall Brown Pouch^#BMbas^!K3need/c^#)=^""UDalmond^("F^!'@^#!+>0.2^3+5^b"j^-!|^"!dLeather Satchel^/1D^6!:2^''?^"6Z^%.8^,J{^!9m6580.99^,"YThundri^!=\^&3K6^*4BThe^".9spring^%ms^&Nv^!/.^%NgThe ^'?%Corrupted^&!<Thundris^!>yweav^2_G472^!9O557.85^.(panndari^"!@^##t2178^'#iEasy ^%7JLiving^&/82178^(/,Easy^/!L^%-O^&!w Nightso^,<YDeepO^-@f5.46,6536.01^-:aorbol^!'#^%5,82,^*#gDeep Ocean, Va^!WBa^'8torbold Steelhand^D-276.25,6479.2^!1T^-,.78.21,6446.50,1^/Og73^!T0439.07,2^/;}Glynda^2"M3^!T0439.0^.:blynda^)#v811^(!0^,i[^'#A812^'!\As Water Cascades^&"mSentinel Glynda Nal'Shea^2~15.11,6416.80^,{?374^"=S^"{'Cleansing Bowl]^"Lg^/{3^"!i^"zta^!CT^!I5well^)3k347,^!%E^!3T^&3i4339,1,481^)zO46^#zL4338^"!6^-+.arnariun|r,^"+%erenthis|r^"Lhthen^!"`Elissa|r upstairs^((;3^)(/Cleansing of^!9{Infec^!)n^&(g3^*0\arnariun's Hop^'>s+Tharnariun Treete^"K4^*Ey9^!H(6437.33^(&\^*?5How Big a Threat?^&"(986^(*2A Lost Mas^!zd^#!V+Terenthis^,E{62.9^!)o4.27^'!k65^+6VTowe^!?`Althalaxx^,!069.48,6449.99,8^.Ky84.5^!"B1.65^'!C^&(J^"%0 Starbreez^"5n << Gnome^2g[^+?|2491^!'.Wise Man's Belt^#?S4786^)?G4786^*?76^%?(2^13W-157.79,6206.770^&eY^9vY^=e+^ovA^')I^*,I^0(h^')!^-0/Fragments Within^11nGrainSampl^>WA$"Go0^,0+^!SP748.6^.@fsterio^*G057,^)G!Bashal'Aran^'3lsterion^*3JGrainSampl^,N?-37^!a?6805.87
>>Open^'kU^&6"Grain Store^'O`it^%ON^!OD^'6#Grain Samp^(k;Aggro^#,vbs protecting it,^*d\8^#-`Frost Nova]|c#w,^"t%^="3,^"1Arun away^(CaeDen Mo^"(t^'s}mobs^").spawn^I~U^'2f2,1,4673^%}{^0,.^3'J^t&t^1'nDenM^,#/48^!ey6763.95^0D3-489^"%I24.2^!Na^,-'-436.82,6694.96,3^2T~eDen Mo^#(t^0*s432.24,6664.39^)'KDen Mo^#(t^5d3^*'Dand he^!%Ge^%oACub^.io4^"1qRavag^"L1w(2^%&e^/gw2139^%#|^'!F^*1M358,<^%&7^%?S^/#M^_!c^*'Dand he^!%Ge^%oACub^.io4^"1qRavag^"L1w(2^%&e^%gw^"!9Split Pu^0!M ^!#Uyour^%Dp7^%p_ough Dynamite]^+ob9^%#|^'!F^*1M358^3&8Talisman$"5%{^,&z51^!Tl870.06^70gNut^F0DNut^&.V :3$"'/hNut^1.Vnor^!cC^P-d3^,-,^+&z520.01,6873^"J/^40dFruit^F0DFruit^)/q^!"6^%6A^(mqarrio^!oD^"6'ggro^Q-e1^?3+^,'}97.74,6887.53
.^!!:16072 ^+Fk471^"v0Filled^.FKnea^""Ocampfire to summo^!D6eXabraxx^!Oq^D!Utimer 20,^4O" RP^'E/7^*-.^&)@^-0o0^!op888.84^#!VWait ou^"%kRP^'"/|c#eXabraxx^!Oq>>^!"[|c#pXabraxxis' Demon Bag^%!fdrops o^"#&ground^3"_^%)@ of^%Nq^"8"^F!U^#(D^%EMmob ^&"h^2-{17.83,7262.19^*C=Buzzbox 323^(=t100^+o*uzzbox 323^&A0100^)A#Buzzbox 525
.is^!k/C^).=^2-{17.83,7262.19^*C=Buzzbox 323^(T_100^)A#Buzzbox 525
.is^!k/TurnedIn^!.6^D'j578.30,6956.96,6^/6E629.39,7042.98,6^/6E538.35,7099.75,6^06E99.70,7221.14,6^/6E674.59,7333.80,6^/6E637.91,7415.02,6^,s{$"74~537.04,7542.9^!I<^%4l^"/?^.tt^G(a^&_.27^'LU^0tu^10B$#,#;$#5#J$"D<Y$"5/*^0&`658.87,7246.4^-KYBalthu^!'[^'yF^!n(^(_[^1Tu^&U16^?U'^#JsBalthule Shadowstrik^2&b684.41,7176.60,5^/!A749^!!,153.90,5^/!A87^!#C7228.57^2!D^M!y^*Euark Strand Fanatic^0'_|c#lWorn Parch^!U1^*'-96^!YC^!C6ark Strand Fanatic^g%46^I#D^(,z^Y"h^%msapCav^-ZBCapCave1^-"+60.8^!A&3.99^"IFGo insid^":ACav^'ZPskip
#requires CapCav^-ZBCapCave1
+^+Vs^#!s Logout Skip so^!</^C82663.45,6877.4^0c@-679.17,68^!YZ^/c?-666.73,6819.41^/c?-680^!cJ779.67^!c?^(3{blu^"3pScaber Stalks|r^+<k^N<+9^"hs^2%z90.31,6751.29,12^/'V06.6^#Y`23,12^/'V19.13,67^!@\0,12^!5WStay^%<kupper level^%fvcave. Drop down i^!ftre's n^!%IlDea^"!<|r^%<kupper level^)3|orang^"3p^0!W^"%?^%o/end^%")top path^)")^S%9^%>/^*)h^/)A$"5'0^)!8firs^!C2^.%Y^#o.mouth^)") after^!K+ing^&9n^(!W^T%9^+(f^/+m21,6825.96^+"j210.32,6739.501^")"^!PQPerform a^*'p^(.ucav^!"EisOn^!D?^!GL^7-Zsubzone 44^"7p^%_< Auberdine
.isOn^!D?^!GL^1gq92.62,6580^"OE^+u'undr^!I;^&j}^!GJ^)7o^4Jj^&01Thundris Windweav^3gt88.69,6564.830^,1LDalmon^!|tvendor 418^!7p|c#bBuy a^%Vi63^"V_Brown Leather Satchel^!WQb^!c9him^&"nDo NOT go below 30 Silv^#k%^"0.Dalmo^%|&^*!b^,qa^7u)^)t59,^+yV^5z@^3z'^0|,^"~V^%{jBarithra^){W^!>1Wanted Post^-q"3,2^*!.^0p2^/uq^-~V^+%)73.6^!w19.07^'7147^){&ave Mushroom^'pM948^'6OOnu^'usBarithras^">khad^,l=497^!(l427.72^(E#4^!(>^#6LWANTED: Murkdeep!^+!z503.76,6402.39^0"!533^!["399.7^-7KLaird^%"W^!#8up to 40^%#291^"Y>Longjaw Mud Snappers^.)k^&[E4592,40,72^!e9^##a^!!c^1"843.06,6342.5^-!tGwenny^!`P^',(^!Jy^'Cm^/Jj^%#bGwennyth Bly'Leggond^1A/515^"}%06.32^#)Y===PAY ATTENTION===^'/o^"!n|^!>ZfShaussiy^&)[^&_@"Set Hearthstone" menu^#`b^(aO44^#eaHearthstone]
.hs^%.@Hearthstone BATCH^"o;^&-% to^!_#mwind City^()7Innkeeper Shaussiy
.zoneskip^!_#mwind City
]=])
TS.Guide:Add([=[

#forever
#disabledungeons
<< Alliance Mage
#name 16-18 ADV Westfall Mage AoE
#version 2
#group ADV AoE Alliance Mage
#defaultfor none Mage
#next 18-20 ADV Darkshore 3 Mage AoE
]=], [=[
step
#completewith JenneaT
+|c#wNOTE: You need 12 stacks of each cloth (|r|T132911:0|t[Wool Cloth]|c#w,|r |T132905:0|t[Silk Cloth]|c#w,|r |T132892:0|t[Mageweave Cloth]|c#w,|r and |T132903:0|t[Runecloth]|c#w) to do the cloth turnins later. You'll get these naturally as you level|r
step << skip
#completewith next
.goto 1453/0,661.38,-8858.16,12,0
.goto 1453/0,680.61,-8829.39,12,0
.goto 1453/0,717.44,-8847.32,12,0
.goto 1453/0,693.24,-8891.51,12,0
.goto 1453/0,681.28,-8888.01,10 >>Travel toward |c#fRoberto|r
s^)#[^9!d
>>Go inside^!%Gbuilding
>>Talk to^,!1>>|c#bBuy a^%&>620^!%eCask of Merlot] |c#bfrom him|r
.collect 1941,1,116,1
.target ^#!, Pupellyverbos^!#_
#sticky
#label Bank2
>>Talk to^!!1Newton|r
.bankdeposit 17056,5354,2592,6889 >> Deposi^!%# following items int^"%Hbank:
>>^#'#7^!%eLight Feather]
>>|T133469^!%eLetter to Delgren]
>>^5'#
>>^"&;3^"&4Small Egg]
.target Newton Burnside^!#_^,!e14.33,-8932.92
>>Talk t^1%2withdraw 730,7207 >> Withdraw^2#N^!&<your^"#1 << Gnome^"%#withdraw 730,16115 >> Withdraw^2#N^!&<your^"#1 << Human^%"h884^",)urloc Eyes^&"(788^!!y^"-Q's Flask] << Gnome^%"'76^"+ZOsric's Crate] << Human^;!h#requires^#%A^>*C86.25,-8815.41,8^/([4^#(l20.34,4^/([7.46,-881^!(>6^-([854.42,-8965.28^"(`^!&owJump up o^%#8torch, then drop down to^!1!under Stormwind^%,ywWith Shadows on "Fair" or "Low",^!1!in^!!>middle of Derek^!!>Dinosaur's feet (the lighter part of^!!>dirt) just befor^#-@lue void^#!4walk stra^!)|forward^%,y^#3JThere is a s^!(wchance of dying using this method^!1* can also w^#(+the Mage Tower norm^!0mif^!0fwish|r^,!y61.95,-8990.47^5.?^"%P^#-}^/#K^"+K^%3W^+!w61.95,-8990.47^,(/^"%P|r
.trainer >> Train^"&9class spells (Flamestrike)
>>Total Cost: 15s^&*{^"!q Cannon^1.b35^#5E63.81^,"%Keldric|r through^!#wwall
.vendor 125^!-j^#3#^#2w483^"2lLesser Healing Potions^+2U (i^!&`y're up)^!!k^"*wKeldric Boucher
.money <0.14^#"j^=*F18.90,-8796.5^#(h^,.Z2.99,-8795.96^5#/Woo Ping^%"l^,.Z2.99,-8795.96^,"%Woo Ping^&!k 1180^'!`^!+B32^"/JDaggers^'.}Woo Ping^#"j^=*F12.4^!*!06.1^1#c528.43^!<)0.28,20^-#_532.20^#'C72,15^-#_490.12,-8835.6^6**Dungar^(:'^#0z^)!7490.12,-8835.6^-(}Dungar^!"8^!== 6261^!"*urn in Dungar Longdrink
.accept 628^!2jAccept Retur^!.,Lewi^''yDungar Longdrink^5!Q^(0~^)!7490.12,-8835.6^-(}Dungar|r
.fp^'-{ City >> G^"='^'-{ City f^!,h path^(3/fly Westfall >> Fly to Westfall^/0~^/%6zoneskip^0!<^%&9^"![^0(A^#/@^&!}1^-"y4.5^!5'65.7^1'n495.77,-8870.44^/5c50^#5K956.31,40 >>D^)4)^!2bedge below^3&G^"![^8(A29/0,42^"?V9104.28,40 >>Exit^'!~^>BT^'/P^&!}1^&"y29/0,44.35,-9458.41,3^/&Zthe Goldshire In^"-T^'BN^"/?Goldshire^!(y^&"y29/0,34^!?U9472.99
>>^!4G^&4?Chandelier^!%[stairs^%6Fdon't have ^!/&, otherwise j^#:B^!1qthe Chair^,)SZaldimar^22q^#*}191^!BZ^&*lport to^#3`^f4Q^2Eq^!!E8^!;k9460.03^-)Sobbins^3Dp79^"=oSkin of Sweet Rum^9D@39^.D!Barkeep Dobbin^"CU^.Em^!!E16.23,-9462.580^,)SFarley^*Dp45^%Db796^"=nelon Juice^8D@205,45,64^("lInnkeeper ^"!p^(7E45^,+>^*"@529.57,-9363.050
>>Use^#!V^4C\a^"/,waterfall^#=jThis has a 5 second cast time|r
.use 7207
.^%*4 1861,1^"0C^.""mer Furlbrow^%Osc#fVern^!:b^%1*4^(&TThe Forgotten Heirloom^'&d0^3&UGryan Stoutmantle^&"j+Farmer Furlbrow^&"A36/0,918^!@i9851.50^&&d36^(&T^&-gStew^'&d5^!1I^#&OPoor Old Blanchy^&"A36/0,919.82,-9852.90^'"k^!#{^'"Y^915^!"~
>>Ope^"E0|c#pS^%Y0Oats|r o^"E0ground. Loo^!&Em for |c#lHandful^!Y-Oat^&*a^?&0^'%_5^;%OSaldean^#%)^!D"|c#fSalma|r^#QA^&!i^)#7The Kil^!>*Field^'6V^%"bSalde^(5y^!!51055.27,-10128.70^&7M^""(^%7<^3!w38^>"&22^(![Goretusk Liver Pi^''2^!!51041.97,-10112.13^'"kSalma S^##7^?'V^+!P142^!8110140.13,60^!LDAoE |c#eHarvest Watchers^'*|eHarvest Golems|r^-&bthei^"&P^!,C^"&Cil^'*|lHop^'&;Rememb^!TF^#.E582^".;^(1Y^!_?/^"`m611^".;Arcane Explosion^!.*wAoE now^*%o9,1^'-v814,5,103,1^)-v74,5,117,1
.mob Harvest Wat^%C7b Harvest Golem^?7,>>AoE |c#eYoung^&!hs|r^-&bthei^"&P^+!gs^'*|l^&!gSnou^#&<^+"+Fleshripp^!!C^7!mStringy Vulture Meat^)3n723,8,22^%#!+^+""^'#6731,3,38^%#!+^+""^'#6729,3,38^%#!+^"""Fleshrippe^%MB^#:Q^!/h^(V( ^)+H^!'L^(0qDanuvin|r^)V) ^)+H^!'L^-+.^!BF^&*u^)?{^")a^#0&^%)Q^8/t^(3'^%0[^)B`The Defias Br^!98hood^'.S^)(jThe People's Militia^(3'^%('^0/i^,.G5^!GN10508.8^'/f^%Hd^'"w^*HO^/Gl^#.@21.60,-10500.61^(#4^&6.^)!kPatro^"0M^)EI^+9#^-.@511.13^0!GCaptain ^#%!^0!GQuartermaster^"HH^+EA^--H27.3^!-4636.4^-<eGaliaa^!a_^&4Q3^*6#d L^"c[ Bandana^'0BScout Galia^#-p^--H66^!8i10653^/S_H^"c[^T:L^!![^E?h^#!b^/?6^d"50^D!H^!![^,?h0^5?U^#!b^)?60^h":3^E!I^!![^+?h3^6?V^#!b^(?63^"?*^c"530^D!H^1##^H%n3^i%>2^Z#L2^H"k2^i";2^E!I^0##2^H%n2^i%>1^Z#L1^H&&1^i%Q1^Z#c1^H#"1^i"N^Z!`^H&&0^#%Q^-@%ayso$"WEN^+"sOil^(@z^~Aq^|@g^@?_^@?2^/>d^*"qCompass^,%u635.9^!:b621.27^?E~^WE=^oCQ^:'}^#)Ke^"A{^9"T^1<\^,(3^!!Pmob^%A|Smuggl^%HY^#A{Tra^!#\^!!6^#A{Loot^%HY^#A{Pillag^,DQ^3#B748^#Nd67^!L}^#)S|c#pAlexston's Chest^&"Ti^!zI^!"#A Simple^%#C^P([399^&("^"DHOil^,#;708.0^"@Z78.80^""y^+#:772.0^!+W493.6^#Ky^+#:839^#Nd496.90^""y^+#:863.0^!+W251.2^2!E^3*%$"O"T^2!E^-*%$"5Qj^zO6^1N-+|c#wKeep an eye ou^&#ceOld Murk-Eye|r. Tr^!nsstay close^%l/^!l&o^!z= ridge as to not miss^%hUunitscan^!bz^%!Q^17f952.6^!%|751.^2'N991.5^!%S927.4^3&974^#JP996.00^2%p929.22,-11019^4',917.67,-11086.77^"oo ^%-SGnoll Camps^(%GRiverpaw Herbalists|r,^!!\Riverpaw Mongrels|r,^&%*Riverpaw Brute^;3Anoll Paw^"*@I^"n6fi^#%(^+!V,^!il this ^"7e^',g0^&1MRiverpaw Herbalist^""GRiverpaw Mongrel^""GRiverpaw Brute^;"4F^3"d. Kite him^#vu|^!#&f^#;b^<'u^&WM^";`^,%t65^"&P1407^"1<^+V[^!;`^)N}0^-kHCoastal Menac^'P*^%PA^%;b^0'W829.4^!%`357.20,7^0-895.8^!%`402.47,7^1-88^"OC1374.70,7^0&i29.4^!%`357.20,7^0%y00^"&z1319.87,7^0%y5^#Sc1284.17,7^0%y84.1^!%`236.33,7^1'2^"m`11160.50,7^.%y2009^##G093.5^1![2042^"2\1064.3^1"&2062^%,/32.4^1!5207^%Ce959.1^1![2097^",/0934.4^1!5$%8%<2009^##G093.5^1![2042^"2\$"9'B^(13^--o^!04hi^&0,^"D/cal^!46^+-o^*/6^!HA^G3l^O,Z^)\jK^"H1^#44^!l4^(dz3,^!v:^%b<K^"H1^#44^!l4^(dz4,^!\j^%b<^M+v^:j3^#=}Knuckledust^+7<^#=}Highwaymen^PEE^"BABe careful^!9}^*ES Highwaymen|r^!B(^%N|090^!NoBackstab^"qT(deals double damage ^!NVbehind)^<Dp^*!A^*C{Highwayme^21@45^#8E1272.7^/#vimbooz^!%k^%#W17^*1zunderbrew^'"Z17^+"Junderbrew^&",Grimbooze Thunderbre^"|9^1!j^+%7309.7^")W13^58:206^#)Z142.3^27n177^"C}1100^&!8$%P(L193^#14078.60,6^!==Travel^#9E^"@0nd of^"opagger Hills
.isOnQues^!j`^1":Footpads$"gTEAoE1$#/ZHreat^({o^,Vu^K|GGreat^({o^,Vu^K{{^<VH^3/F^#Q'^0(9^%Q<^QS5^@'@^("C^d,l an^!F5T132149^!,[Net^#,LImmobilizes^!!n9^#([s^=,&^1Y(^&Y=^)Eg^!(!^,/s83^%PI^!y|^1/+328^#K4^!1j^2/,414^"/a0314.4^2QS389^#KZ270.3^3/-457.7^"Po09.90,15^0*nThe Molsen Farm^@*<^!NC^.1{7.7^"Po09^&Q0^9P;^-cb^Dc"Furlbrow^)P!^+*P$"'-l^&)?^"*P^|,p^F+F^S*P^)*W^.*'^,!e71^#!P02^!Yi^1##02^"5>001^5Z(310^!!P9885.1^0:Y$"p/@^4-&^#.BS^*U( i^!UH're^!Zbat least 10/15 on both^7/L^"S1^0/.^-,D^&"d^1,.+^.gA^',B^'#`^-,.^',B2,2^#"L^3+v^><&^*!.^5:`$#-'o^f2I^1.h290^!(W9849^"KJ^&kz^%->'s Wardrob^'K1^(kS^%->'s Pocke^#-_^P:v^!y-^1ngat^-l@249^!N'9898.8^2(s207^!N'9940.4^l.@^-C|^"P\9750.^3H=024^"%L697.5^)!l^&czSc^"2v^/f#^!eG^Geh^;ddScou^-d:^!eG^"!'^,C|84^!GY9623.7^2"8133^!g.9649^473058^!GY9591.8^)!lMurloc^"Nsrunn^+(`Murloc Raid^<(AMurloc Eye^*ko730^*0UMurloc^"Nsrunn^%&0Murloc Raid^%!)^#%n^&B`^+"103^"MN^!+=1^)s|^#+{^%!8|r^e.1^(-@^%!8^=--^:,H^#!8^+y5^/)N03^"MN^!+=17$"WHJ^#!>^(9y^)P5Farmer^&9{^'"tfVerna|r^&OT6^!gG^)UtForgotten Heirloom^&O0+Farme^'"!^+%E918.4^!1651.50^'VI5^*_@Poor^!`mBlanchy^+%E919.8^!1652.90^'!0^!!h^&!~^0+>926^"el0207.80,8^.*M908^#{m50^!t\^3LM^,>>$#@?P^WJ'^dI0^HB[167^#&E110.7^21,^+5B^w50^+5B0
.xp 17+1189^!H\Grind to 11890+/17700xp
.is^!H2C^'<A^11v^+5B0^:>hve finishe^"Vhobjectiv^!gwThe People's Militi^!)<xp 17+1280^!H\Grind to 12800+/17700xp^"''^2)lSaldean^##[th^"7\fSalma|r insid^'eU9^+ezThe Killing Fields
.vendor >> V^"!+Trash^..l^#"&^.7+5^%'O28.7^'.322^)!L^++I Pi^'![38^)!LWestfall Ste^,.P1041^#P.112.13^'-D^!!j^%"'^%"A ^+fgy^&!~|c#fDanuvi^!l_^%.02^-!L^-##^'-DGryan Stoutmantle^-2&4^#q[0508.8^(.302^+!NPatro^"!:Westfall^-2&41^#P.511.13^'-D^%k"Danuvin^E%B041^#P.511^"ly ^)"9^0%7^B"q^,q%^%!u^1-d27^"w>^#WG^-lealiaa^*%153,^*%#^19a^&"+^!>3 Galia^%%b^0Gu+^!*\tart spam^!6Ding^%8t794^!8hConjure Water r2^"E7to conjure as much water as possible before taking^!*5flight|^EG}^%7m10628.27^,)7Thor|r
.fly Stormwind >> Fly to Stormwind^&"+Tho^?G}53/0,686.25,-8815.41,8^(3053/0,684.24,-8820.34,4^(3053/0,687.46,-8818.01,6^(3053/0,854^!:/8965.28,12^!G'|c#wJump up onto^!"ztorch,^".edrop down to get ^!q:^'![^&<WWith Shadows on "Fair" or "Low", get i^"=/midd^"{mDerek^!"zDinosaur's feet (the ^!"ser part^%yWdirt) just^&#+he blue void,^".ewalk straigh^!I,ward^&<WNOTE: There is a small chanc^!/{dying us^""}is method. You can also w^#",the Mage Tower normally^#0> wish|r^&!*53/0,861.95,-8990.47,10 >>^+dN|c#fJennea^%)p^9!C^,)3Jenne^)A51861^+-`Mirror Lake
.traine^!3wTrain your class spells (Fireball r4)
>>Total Cost: 18^'+lJennea Cann^8~e^+!C87.22,-901^!>Z1^)94^"!;71.36,-9013.14,1^)94^#!;8.8,-9004.27^/'k877.00,-9008.03^0'%63.96,-9001.40^/'k928.62,-9010.10,15^-'"962.63^#!073,15^-'"949.86,-9009.380,1^)94^#!D2.34^%"G9^!">>>Exi^!B%^((a^&!*^#!D8.6^"'=4.50^5'{Charys^2'Y948.6^"'=4^"QJEnte^!Ay building^,'3Chary^!>G^#9s1307 >> |c#bBuy^#0t4851^!0hLesser Mana Potions^!0Ob^'W~4831^!0hHea^!3?Potions^!0Ob^!n1her (i^!*Ky're up^!mE^%30harys Yseri^81J^%!)^"!D58.74,-8987.870,2^)!-^#!D1.80,-8^!F,9,2^)!-^"!D16.79,-8891.960,2^)!-^#!D8.6^"-l6.30,2^)!-^#!D6.6^!3B03.31^1!670.57,-8772.74^1!71030^!s88747.2^1!71049^!'o875^"pv^/!51093.16,-8779.02^6')Argo^3&f1093.16,-8779.020^,&(Argo^!%oaccept 3765 >> Accept^!<\Corruption Abroa^'4EArgos Nightwhis^.EO^")M22.1^!2~65.6^B&>Adai^!4n^&%j16^(%_ non-inte^!F/^%%#943^!#uScroll^*#aim^8#NAdair Gilroy^D4761.38,-8858.16^"8i^+!/80.61^!9[9.39^"8i^*!/717.4^!(647.32^"8i^+!/93^#9`91.51^"8i^+!/81.28,-888^!93^4&KRoberto^2&/681.28,-8888.01
>>Go^#Fa^9#/Roberto^%5z^!"Oa^%=+62^"WlCask of Merlo^"|!^&!~^)Mj1941,1,116,1^&!aRoberto Pupellyverbos^D!H80.61^!9[8.67^0.i635.4^!(663.81,8^2&IKeldric^2&/^,!g^,%,^&!= through^!%9w^!E@^%)[25^21p3^"#V^#1P^81#^:(m^#!= Bou^5|[Bank3^+!/637.5^!.y89.8^#&2^'*,^'@vBank^#"Usticky^%[{Bank4^+!/614.3^!4k32.92^,%,Newto^!DCbankwithdraw 769,5354,6889 >> Withdraw^"B!ollowing items ^!#;^!8Ebank:
>>|T13397^##Vhun^!#LBoar^!Tg^!sdT13346^"l|Let^!**o Delgren^!sdT132832^")*^!;QEgg]^*\"^1%f^C#P^)AkYou need 12 st^%eBeach cloth (|r^!!E91^"7(Wool Cloth]|c#w,^%*a905^"!=ilk Cloth]|c#w,^%*a89^"!>Mageweave Cloth]|c#w,^%O;T13290^"/)Runecloth]|c#w) to d^"@ocloth ^"?"s later^!A)'ll^!C@these natur^!@Was^!@Olevel^%#-deposit 2998,4371,1711,1478,1712,3012,118^!k[1,3013,17056,2592,2998,194^!>sDepos^#9h^-"Vi^%DF^*";02^"HsBronze Tube^%!I^./,^%!H917^"!c^!A|F^"Op^(!9^.&U^%!P37^"!.A Simple Compas^'!:^40K^&,-^"'= Bur^"ZG^D432^#K'60.76^"@.^)+2In^'Y@^"'d73.7^!:D67.93^*2%T^(8*llis^"*%^#,+Innkeeper Allis^%CK^+'l73.7^!:D67.93^#'5===PAY ATTENTION===^'jO^"'H|^!cpfAllis^('9^&kF"Set Hearthstone" menu^#H%^(lf441^"!fHearthstone]
.hs^#-'wHearthstone BATCH^")<^'+&to Auberdin^!j*^6#v.zoneskip Darkshore
]=])
TS.Guide:Add([=[

#forever
#disabledungeons
<< Alliance Mage
#name 18-20 ADV Darkshore 3 Mage AoE
#version 2
#group ADV AoE Alliance Mage
#defaultfor none Mage
#next 20-22 ADV Redridge 1 Mage AoE
]=], [=[
step
.goto 1439/1,529.30,6415.93
>>Talk to |c#fTaldan|r
>>|c#bBuy 45|r |T132796:0|t[Melon Juice] |c#bfrom him|r
.collect 1205,45,4740,1
.target Taldan
.money <0.45
step
.goto 1439/1,529.30,6415.93
>>Talk to |c#fTaldan|r
>>|c#bBuy 40|r |T132796:0|t[Melon Juice] |c#bfrom him|r
.collect 1205,40,4740,1
.target Taldan
.money <0.40
step
.goto 1439/1,529.30,6415.93
>>Talk to |c#fTaldan|r
>>|c#bBuy 35|r |T132796:0|t[Melon Juice] |c#bfrom him|r
.collect 1205,35,4740,1
.target Taldan
.money <0.35
step
.goto 1439/1,52^L"s^Z%53^?#P3^e#-2^Z"?2^?!\2^3!7^K"s2^Z%52^?#P2^e#-1^Z%g1^?%'1^e#_1^Z"q1^?"11^e!i^Z%g^?%'0^2#_33.23,6399.77^,!CLaird^*!.up to^'+G3918^!"eLongjaw Mud Snappers^7"k4592^00[^!!K^""#>>REMOVE THIS STEP LATER
.accept 4740 >> Accept WANTED: Murkdeep!^,!|03.76,6402.39^1"#77.77,6371.39^,!\Gubber|r
.accept 1138 >>Accept Fruit of the Sea^&"@Gubber Blump^0"#89.14,5002.00^,!\Onu|r
.turnin 948 >> Turn in Onu
.accept 944 >> Accept The Master's Glaive^&"@Onu^0"#33.47,4996.3^-#OKerloni^'#;wIf^!!PKerlonian|r is not there, skip this step^(%O5321^'%@The Sleeper Has Awakened^&"F^&!I Evershade^1":4.12,5001.570
>>Open |c#p^&!I's Chest|r. Loot it for^!%.|c#lHorn of Awakening^&![Use the^#(=4229^!(2|c#lHorn of Awakening|r^!'uwon^.!Nwhen he falls asleep^&![These both have a 5 second cast time^"'fmplete 5321,1
.isOnQuest 5321^"":#completewith^#"M1
>>AoE |c#eMoonstalker Sires|r. Lo^"!9m for their |c#lFine Moonstalker Pelts^%![eMoonstalker Sires|r share spawns with |c#eGrizzled Thistle Bears|r and^"!Biant Foreststriders^*#N986,1
.mob^*"+Sire
.use 13536^A#;next^("k^5!=^7"I^&!=Scalp^'!v^6!=^3!T^1!kand^"!Biant Foreststriders^*#N1003,1
.mob ^2!=
.use 13536^4#;label^&"t^*';410.09,4519.4^!,#ravel to^3)u^&#J944,1
.use 13536^A#;Therylun^*)cTwilight Discipl^*#pTwilight Thug^3&1^"4G743^&+gBook:^!!zPowers Below|r]^+,%^"4G743^&+gBook:^!!zPowers Below|r] to star^!&) qu^!,T^'3p5352,1,968,1^'0%6^!05^(-wPowers Below^"#8Twilight Disciple^"#8Twilight Thug^L!P^!&V^;"DPlac^!+y^"+p715^!+gPhial of Scrying] on^!,Aground^&*tis has^5*[>>Click^%,ApPhial of Scry^!1C^,!y^'66^!5l^%6'^2(n^&5v9^,%-^&#LCamp^*#?use 525^40)^<);^)<[^%'s^-4`^&'t^.4C^S'f^!'!^H&7until she's u^)4%945^+%-^"'p's Escap^'5J^&'t^M(Gom^!'kEscort^"<T^%'s^+-L45^,(I^/"D^@&P6.64,4576.6$%')F^#/H^"!`^,&<6.64,4576.69^.(=^'#lo^"6;^&'e^!'-^)'T^,&z^%"q5^)>lReturn to^";{^(!,^8/`^*3t^4(W^"&WMake sur^!"U^*+Tstays in render range or you will fail^-1_^S(<95^#I(^+(pRemt^!4y$#i;V95^#I($%"8\^'%0^"*H^((*^*,D602.01,4678.8^-O4^&(*|r^+:.e^!*4^&+d72^.+VAbsent Minded Prospecto^'2<731^,-AAbsent Minded Prospector^&(cProspector^'(+^4!8^&%0^*,D626.24,4633.89,40,0^,LM69.26,4572.76,40,0^+,E626.24,4633.89,40,0^+,E602.01,4678.87,40,0^-K02.83,4517.30^+*8^&(*^!"}Whe^".-^""wavelflint Bones^"ND^)".^!(&flint Geomanc^!!A^!)J, le^"&w^4!8^!!A^!4Z|T135812^!5@Fireball^!5+^,!{, then^"4[|T136071^"5@olymorph^!5+it. Kil^"/+^?!\t^5!f^#!(^"Qu^&(a73^!JG^:%U^"(L^.!2er^%(N^2!U^K+BSeaC$%#-w^,%,$#k1|^*!.^!2.+Don't re-a^!T'^.Sp^!_Lnow on
>>Keep an eye ou^"Ty|c#eS^""' Clutchmoth^"&punitscan S^""' Clutchmother^9/B^!%,^;*a^%#c^!#LBeached Sea Creature^.;F^"=/^%[{a^"!PNeck^(ZC^;B)^'dP33^'_G^1!F^E%1.abandon^%_L Abando^"3j^%_9h^*_0^=2B896^!1M597.21^9!WTurtl^/!3^&Z@ Turtle Shell^!B'LoS^(ZC^;B)^'dP32^'_G^)!FTurtl^A;cSea^%!:^('uEncrusted Tide Crawl^!%q^<*aCrab Chunk^,+m13^!Spmob ^3![^@%c65.32^"6i432$"K%/^(eF^E"M^')"^&&l^)%I799.82,4808.12^Z(U^H#,0^g'(^'!gReef^o(HReef^G'C549.61,4990.65^!K5ea^"\LMurloc^!JH^!2Hout moving to^!"Zcenter^%necamp
>>Once^!HIclear everything, move to^!"Zcenter^%necam^!qzsummon 3 waves (3 Coastrunners, 2 Warriors,^&p-^!2+a Hunter)^'T6you're lucky,^!!&^%p,|r m^!JLalready be up about 30 yards of^"ncshore to^!"Zwest (if someone died on him before)^*'n^%q'^&/T^%p,^F,b^*&z86.29,5048.73,6^/D&83.01,5124.71,6^/C;47.86,5180.600,6^0C`1.66,5210.29,60,0$"S(E85.63,5237.3^!pV$"(*@2^(v3^F))^,CZ1.66,5210.29,6^/C;47.86,5180.600,6^/D&^='H^>'n609.21,49^"!h^0!W31.48,4858.78^0!5702.88,4809^"|;$"A&G^65:Giga$#[C6^J%($#SF,^)7)Onu2^-=o.14,5002^"&M^)SsOnu^)a:^"``^%S3^,`O^#Ju^!`Eis^!%2C^&!P^77,^!#e$"l+/^B57$">/h$"/-<$&N9}^C)T^p5k$"G'n$"\E)^/&S793.27,4764.8^1(~840.43,4696.77$"DIS$#3N_$#2T%^1T%$"zW6^9{e3$#p@S^&jT3$#g=K$"Vi<^"!'^,{I3$#>{9$"`wV410.09,4519.49$&a|c^0('Glaive2$#N-m^?hU$#G2G^).+^%#[^;)uT^!%, to^!,/Master's^##\^)!H44,1^1#qTherylun^*#UTwil^!DpDiscipl^*0qTwil^!DpThug^3#7^!'<3743^!'3^!7[ook:^!,/Powers Below|r]^#6pUse^"&DT13^C!\^+3,quest^"%Qllect 5352,1,96^!Bt^#29968^,2/^)!C^"%>^."H^"%>^*"+^CI8^.#ZPlac^'!+4715^"-)hial of Scrying^!,w^NEi>>Click^%,:pPhial of Scrying^.=7^&Tl44^-2g^.#9^#2994^!2h^(2+^&"+Camp^"5o525^#"w^<#i^(3B^&"a^&<hIf^-!8 is n^"(mre, ^S)K^":_^G'|until she's up^(B9945^+"2^"!0's Escape^&1`^&!3^2)pom^!)P^(5C^)!3^)*#5^(1b^&!3^2!g6.64,4576.6$#g%L^#1G^"%u^;%*^+"_^''eo^"Hn^&"+^.?7^,!>^%!Y^"d2^#!I^,d#^3e.^*00^4%l^"#,Make sur^!"T^*(Jstays in render range or^![*will fai^"99^(-s^+%N^'B<^B&>Onu$#OG{^5#m^%j-^!9}^)6h$#M:`requires^#:!2^>38229.97,4815.55,-1^&(6|c#pBuzzbox 525^('t1003^)'eBuzzbox 525^-kf^,Fy^*kC,-1^gk6^/1j33.47,4996.33^,!k^(N<^+57^)N<^+4zskip this ste^)3K532^([eThe Sleeper Has A^!NFed^&!.^&N< Evershad^11l34.12,5001.5^!oMOp^"NCp^&N<'s Ch^!+?^#')i^"Mo^%WaHorn of A^!NF^!/}^EVp^&%B532^!Ds^'z#532^2=%525$#T*L^,li.60,48^"PK^/hO119^;h_217.52,46^"tF^/hO311.84,4708.1^#t:^+5Q06^!jT733.45^0hP444.15,4850.92^0hP287^!qg815.1^1t_63.60,48^"PK^/hO119^;h_217.52,46^"tF^/hO311.84,4708.1^#t:^+5Q06^!jT733.45^0hP444.15,4850.92^0hP287^!qg815.11$#m}J525^93T^`34^-!8^+%149.62,4657.91,7^/%596.78,4381.94,7^/[745.68,4379.32,7^/[737^!%g202.47,7^/',40^!ZQ372.770,7^/%505.73,4495.91,7^/%52.33,4271.02,7^/%549.62,4657.91,7^/%596.78,4381.94,7^/[745.68,4379.32,7^/[737^!%g202.47,7^/',40^!ZQ372.770,7^/%5^J#\^42bMatriarch^))/$#.2T^'}d^/k@^&}c^()>Matriarch^<h+^#5P
.xp 19+463^!HJGrind to 4635+/21300xp^A3.Delgren^)*phostpaw Runn^<vsLean Wolf Fla^&}D^"VS1015,10,90^&.Y^+![^*./^&"j^#'j40/1,128.01,3305.3^-=}Liladri^!%%^#->^"96 >>^)Hj^:;SLiladris^!#Drive^*.;^3"8^".(^%!p^%'k40/1,189.71,3185.390^,<l^#!p^)=h67 >>^*Hjower^!9|lthalaxx^&;>^#!p^!:,Purifi^-|o40/1,394.43,2677.6^-<m^!F%sil^*H~5 >>^(Hj^:N=si^,i`40/1,-284.31,2828.30^%)c872^!CY^&)O8720^')Bstep <<^!B'^2tz|c#wS^!_jspam^!?M^"Q/|T132794^!S@Conjure Water r2] |c#wto conjure as much water as possible before taking^!"qf^!NY|^2i&^*EZ^1!5^-#oaelyshia|r
.fly Auberdine >> Fly to Auberdin^'!VDaelyshia^"!C^+">Gwennyth^'+CfGubb^"j7^#"#4728^(!v^2|>^%"%4730^(!v^2|>^%"%4^"pK^&3/^/~O^%"%4732^C!G4733^?!y^"#<+^%"u Bly'Leggonde^-563.06,6342.130^&!*1138,2^(!GFruit of^!%kSea^,4p77.77,6371.39^&#?+^""a Blum^"'J^,=K70.35,6439.0^-yYGlynd^!#i^#!(474^)!zWANTED: Murkdeep!^&#?Sentin^!i)ynda Nal'She^2#.Terenthi^(1;fG^!F}l^!#i^#!(986^(!GA Lost^#WO^&#?+Terenthis^,>662.93,6434.71^&!*376^!/K^)*;Corruption Abroad^,%;31.71,6453.92^(%W^#"C Nightwhis^&u{^,CI5.46,6536.0^-2jGorbold^%8+bBuy 20^#,k4059^!,`Mild Spices^!,Gbfrom him^)3o2678,2^%3[^#!oGorbold Steelhand
.itemcount 6889,20
.skill cooking,50^%n+^,CI5.46,6536.0^-2jGorbold^%8+bBuy 15^#,k4059^!,`Mild Spices^!,Gbfrom him^)3o2678,15^#3Z^#!oGorbold Steelhand
.itemcount 6889,15
.skill cooking,50^%n+^,CI5.46,6536.0^-2j^2#;^Z&@^&9`^G"9^|%)^Z#&^N"A^F!j88.69,6564.8^01(lmon^+#5a^##%543^"h9Simple Wood^""eand^##%5237^!"vF^!}-and Tinder^7"e4470,1^##`^%!)4471,1^+#`^#"=^F#+9^!1"506.32^,"LHolle^)jl^"4B^*.'Absent Minded Prospecto^'[a741^,l+Absent Minded Prospecto^'.kArchaeologist Holle^3ogeldrassil^%=/BoatT^-"m7.38,6479.6^!+V^-OD89^"1"54.36,2^/Fk27.99,6409.82,2^.E\782.79,6504.57,2^.E\765.10,6590.60,^!_G^&|Oward^!1yDarnassus Boat^2of^(#h^&gf^##T^!a781^!~}Cast^"(V80^"(vBasic^!p=fire^&tqBoat (or Dock i^"7uboat isn't vi^"=syet)^EaS^5'B^,!0^(#h^&gf^"#T^'#\rM
+Cook any^"y'970:0|t|c#l[Chunks of Boar Meat]|r into^"y'97^">SRoasted Boar Meat]^)*9769,1^7'D^0=H^'ggBoarM$"(>z^&=P^#vO^'%Q^&(q8/1,1018.75,8564.77,10^"k8ak^"|/^!&{to^)%T^"!'^8mF8/1,987.69,8651^!)H^*(v8/1,922.52,8678.46,4^*(v8/1,888.40,8676.0^-*)8/1,841.05,8641.121,^!EO^+(L|c#fVesprystus^%!*^&(q8/1,841.05,8641.12^-1YVesprystu^!J:fp Rut'theran^!EMe^!L# Rut'theran Villag^%CN path^&+5Vesprystus^#!(^8mF8/1,969.11,8798.93--c:1438,55.885,^!)o0
.zon^)(<>> Go through^!&ipurple portal^"*H^&!=^>"757/1,2536.83,9898.58,3^)%W57/1,2534.08,9772.82,3^)%W57/1,2549.00,9727.09,3^)%W57/1,2607.74,9642.04^5%6Greywhisk^!G;^*#l57/1,2607.74,9642.04^-7Nreywhisk^*G;741,^)E-^B2%942^+o9^>1EChief^,1%Greywhisker
]=])
TS.Guide:Add([=[

#forever
#disabledungeons
<< Alliance Mage
#name 20-22 ADV Redridge 1 Mage AoE
#version 2
#group ADV AoE Alliance Mage
#defaultfor none Mage
#next 22-26 ADV Wetlands 1 Mage AoE
]=], [=[
step
#completewith next
.hs >> Hearth to Stormwind City
.zoneskip Stormwind City
step
.goto 1453/0,635.44,-8863.81
>>Talk to |c#fKeldric|r through the wall
.vendor 1257 >> Vendor Trash. |c#bBuy|r |T134830:0|t[Lesser Healing Potions] |c#bfrom him (if they're up)|r
.target Keldric Boucher
step
#completewith Bank
.goto 1453/0,637.59,-8889.81,10 >>Enter the Stormwind Bank
step
#sticky
#label Bank1
.goto 1453/0,614.33,-8932.92
>>Talk to |c#fNewton|r
.bankwithdraw 4371,1941,1711,1478,1712,3012,1180,1181,3013,2998 >> W^%!cthe following items ^!%4your bank:
>>|T133024^!%VBronze Tube]
>>^!%a943^!%VScrolls]
>>|T13262^"%WCask of Merlot]
>>^!%a377^!%VA Simple Compass]^&#v^"!s Burnside^#"a^'"N^S"C>>|c#wNOTE: You need 12 stacks of each cloth (|r|T132911^!%VWool Cloth]|c#w,^#%d2905^!%VSilk Cloth]|c#w,^#%d2892^!%VMageweave Cloth]|c#w,|r and^!%b2903^!%VRunecloth]|c#w) to do^!"ucloth turnins later. You'll get these naturally as you level^%!ldeposit 17056,2592,1015,4654 >> Deposi^!!G^.'hint^"!o^)'I291^"&>Light Feather^&&l^0#B^%'D97^%+Man Wolf Flank^&&I43^"#@Mysterious Fossil^=&(^/-h#requires^2)@79.80,-8829.57,12,0^+%V716.77,-8847.23,12,0^,%V93.2^!,[91.33,12 >>Travel toward^!%.Roberto|^%*Qrequires^2)@81.28^!*#8.01
>>Go i^!%o^!!nbuilding^,%8Roberto^%%"bBuy a^%"e^4&c^*1;|r
.collect ^".U,116,1^&%p^#!V Pupellyverbos^U%U86.25,-8815.41,8^.#A84^##.20.34,4^.#A87.46,-8818.01,6^-#A854.42,-8965.28^"#D^"++Jump up o^%'Ftorch, then drop down to^!(Vunder^'/s^&+.With Shadows on "Fair" or "Low",^!(Vin^!!vmiddle of Derek^!!vDinosaur's feet (the lighter part o^!1+ dirt) just befor^#!wlue void, then walk stra^!'(forward^,+.There is a small chanc^!"fdying using this method^!.[ can also^"!`^##~Mage Tower norm^!.Aif^!.:wish|r^,%U61.95,-8990.47^"6!^/)tLarimaine^B)W847.4^!1I91.99^,(dLarimaine^!6vrain 3561 >> Train^!(:576^"/5Teleport:^'#O]
>>Total Cost: 20s^&'OLarimaine Purdu^#+Q^+%T61.95,-8990.47^,(dJennea^!6vrainer >> Train^"3Wclass spells (Blink, Evocation, Frost Armor r3, Mana Shield, Conjure Water r3)^#!DDo NOT train Blizzard yet^!(A^)#\1g^&#K^""Z Cannon^1-,Charys^,#-87.22,-9017.80,10^.+Q71.36,-9013.14,10^.+Q68.8,-9004.27^/,>877.00,-9008.03^0+T63.96,-9001.40^/,>928.62,-9010.10,15^-+Q962.6^"%e0.73,15^-+Q949.86,-9009.380,10^-+Q942.34,-9001.49^!,>>>Ex^#3V^''<^+#-948.6^""v4.50^5&VCharys^%&4^*#,948.6^""v4.50
^);u^4.g^&!t^'4B2^%C[419^&;/^!<`^%*v^!(|]|c#b^%;h485^"8#^#CI^!(c^%C:|c#b^%;h48^#8%^-CB|c#b,^!;<^&4851^"<!^!8U Bel^*3ver^0C%^#(@ON'T go below 18s 31c^*3f7031,2,344^(3L^"!t Yserian
.itemcount^#@Q^*=l^1';^P!U^&!t^'4Btwo^%C[419^&;/^!<`^%*v^!(|]|c#b^%;h485^"8#^#CI^!(c^%C:|c#b^%;h48^#8%^-CB^~&H26^g%B<^%#T^*-JAdai^-2{52.40,-892^!+&2^/,M29.01,-890^!;,2^.*2789^!-&8904.59,2^.*2758.31,-8878.78,2^/,M10^"CH832.44,2^/,M27.5^!8)50.19^0*Y822.1^!7c65.6^6)3Adair^2(o822.1^!7c65.6^B#"^%!s^&P+316 >>^%Oi non-inte^!&m^%(C^-K&^=O6^=+_money <0.183^'&Y^!!s Gilro^#P~^#*N^1%t^O!T^%!s^&P+316 >>^%Oi non-inte^!&m^%(C^-K&^=O6^='4money <0.263^'&Y^!!s Gilro^#P~^1Qo^+2*2.3^!Bo03.220,^/"O72.70,-8682.39,20 >>Run up^!%Bedg^!?v^%W. instead of going around^0(e766.64,-8623.23^-WOristoff|r
.accept 343 >> Accept Speaking of Fortitude^&"BBrother Kristoff^C"-737.74,-8571.6^1)L736.26,-8558.06^2H_^"6>8550.36^5GsBaro^34l71^"6>8550.36^EFwBaros^!;P^!Lb 399^!;Eurn in Humble Beginning^'<JBaros Alexst^%9O^,U78.26,-8342.2^-O9Billibub^(*{5519 ^/L=^2Y:^+*5if its up^(\kBillibub Cogspinner^D26^/%f453^"+T533.33,3^./l405.03,-8486.8^10Z442.94,-8427.47^0/n43^!J=-8381.66^0/n383.6^"!:5.6^6MpMil^"V"^/!Q383.6^"!:5.6^-''Mil^#Zc^%"9^"&\^%"+^4&M^&&f^!Q\^#&U^%&/Paxton^&!mMilton Shea^D+u^?#g^@%.^?%O50^#+F39.51^0%g551.02,-8658.3^1#}509.8^!Sw19.71^0*t518.3^!P<22.040^5#2Felicia^2"o518.3^!P<22.040^,"GFelicia^+;Ahe^%'N84^";'^'cZSeasoning Herb^*00e^!0t^%8_2665,1,90^(8HFelicia Gump^C&A508^"#d803.04^1&.75^!Hw8741.370^0&.603.58,-8771.67^1&.30.4^!#<47.41^1%g32^#;n63.5^1;c494.5^%7E7^#V!^+&J95^#\670.44^/I050^#Vu956.31,40 >>D^)UN^!T,^!3h^"5Q|c#fDunga^&:V^8!P29^!'-^!#>945^!!.3^/:tthe Goldshire In^".G << ski^-!S^#(6^'Ow^"(6T^&!>29/0,398.7^!Hu85.76,5^)%e29/0,125^#Jn79.9^,<*29/0,-139^#TZ10.09^0!\-158^!OT^!Bn52^+Ms^#!*74.32^!bf1.39^"Ms>>Tak^"5IMountain Pa^!t.^&*`^""'^(W[^#!*86^#_D74.9^#o\^/*i^""'^-*L^!!*8^!`/9460.0^-/9Dobbin^+G3^&EQ79^"35Skin of Sweet Rum^9aV39^.a7Barkeep Dobbin^%`m^+o4FarleyHome^,!V6.23,-9462.580,0^!MJ^**#arley|r
.home >> Set^"T"^"t2stone to^'"f^&(eInnkeeper Farle^7:p^')@^5"m^W'l^d&[^')@^5"m^-&L^,">^'&f^&5.^!4O^%4}^-4C^&4Z5^(4NInk Supplie^(:g^+4B^0!9Theo^A'T^O'{40^"@Q916^!jU^/'W464.48,-9142.4^,-9^"&Q701^!GM9538.960,15 ^=-'th^%g%of Azora^2)|Dawn^-!81^"%_9541.04^0):Dawn|r upstairs^&?c95^!{g^JHT^,S[^"muMino^1S? and^'S+^%s0^!SB^-Qw^TVg1s 38^,J7138^&#EDawn Brightsta^/>M^%>:^+)tDawn2^-!81^"%_9541.04^0):Dawn|r upstairs^&?c$#1&+9^0"q9^H"[^&D7^"!{^0)q72^"F*9553.08^"GY^&!2^+!GTheocritu^!G+^#*f9^)@CA Watchful Ey^'.HTheocritu^%/y^&,#^!&~^?.-^+!t31^!(t159^!)410544.3^,8f31^!(t164^!Dv10533.15^"2EGo I^'MJ^%;U^A!j54^!!@09^/7DHann^4Ai2798^"K1ott^"v@Moonshin^,K!^,{D2^665Ha^#;T^,"!Viktori^-!1164^!Dv10533.15^+.W^#!(^.!F^!2D^&iB^%;U^9<N^#!(197.61^!!@85.35^"Bl^4MN^*7d^#!(200.85^!!@93^/q<El^%q%^#"u163 >>^#"gRaven Hill^&"w164^'!>Deliveries to Sve^'6a165^'!>The Hermit^&%`^"!S Carevi^,S8^%!~72.67^""V6.07^.&werbl^!!M^#-}3133^kQFHer^!S`aubbletump^6+-^,")32^!p9^!"U1.75^,!e^#%3^)!L7^))jLook To The Stars^&7+17^*6}Look To The Stars^&!*17^)6QLook To The Star^'6:^#%3 Prism'Antras^<jB^4+*^P#P^\""sQuestTurnedI^!"P^3#i66.09,-1077^0,pMar^!@h^&"V^!""^A"G7^B"!Blind Mary
.isQuestTurnedI^!"P^3&u58^!w810513.8^-([^'Me.fp Duskwood >> Ge^"*,Duskwood flight path^.LTMan^#}e^+)zKzixx^.&o36.49,-10139.49,6^00U375.8^!/I072.35^"g[^/D0^!!H^-IU^%&#75.8^!/I072.3^-'N^!!H^+,14^',!^Au;^!+Q^"8Z^;tk^=ih^)(;827^(1Q^"!H^2&175.8^!/I072.3^-'N^!!H^+,14^',!^Au;^!+Q^"8Z^;tk^=ih^)(;828^(1Q^"!H^2&1$#&#Q9^3!G^#..^2(S$"'#S^y{~^.!o^"{Oif needed^1%3<1^.!Y<1^,!Y9,<^2!F^+.kGnolls
>>AoE |c#eTarantulas|r. Loo^!/Em for |c#lCrisp Spider Meat^!>fAoE |c#eGreat Goretusks|r. Loo^!/Em for |c#lGreat Goretusk Snouts|r^!"(^!8#97^!D`|c#l[Chunks of Boar Meat]^*=~081,5,92,1
.mob +Tarantula^(b{296,5,92,1
.mob +Great Goretusk^'=|76^!Yp90,1,1
.mob +Great Goretusk
.skill cooking,50^&4=^*.jGnolls
>>AoE |c#eTarantulas|r. Loo^!/Em for |c#lCrisp Spider Meat^!>fAoE |c#eGreat Goretusks|r. Loo^!/Em for |c#lGreat Goretusk Snout^!A}^&=z08^e%J^+#1<^'#"^&+H3^!+>907.75,-9625.90^,4*3^"VO93^!zl9592.880^,4*3^!+>938.3^!HF91.4^.i{Park^"ht^#7+2^!Uw^#6zEncroaching^%"g^%(*Guard Parke^"3>^'cD^"+UAoE1^'+I3^!+>912.31,-947^!kz60 ^"!zthe^!!tRedridge Mongrel^&&/c#eRedridge Thrasher^!!1isOn^!6E 24^"65^4cD^."f$"8&l^*(6^%!)^0+5^D*~^4"h^!HI^q)U^.(6^=*~^*2;^%%c^*%)2238.1^!f"43.6^0pUd^*_d^"%~^%>&^1%o^&&(6^'%{Assessing^"Ywhrea^'EoDeputy Feld^-|n^"%!2234.89,-9435.06^-&BArien^%<1^(#Q^"Z-s^);~^(#Q^%!?^)Ae^!"3^.DHri^(*?fOslow^),*^!*c^#|hlackrock Menac^'U%+Marshal Marri^/%&98.28,-9283.90^'Cf2^,L&Lost Too^!+[^%eY^!b:^##6^+dz^&e27^(Lqethban Or^'f9^%"&68^"bI279.27^&"J+Foreman Oslow^3"419.70,-9260.^.K-Kare^+Q7^%65470^"PyMi^!vgPick^.v[^"WJYou'll^!5L this^!&<lat^,vM901,1,125^)8Iaren Taylo^#?y^+!iConac^#}P^%\H1^'%:Solomon's Law^/#A6^!V%9215.85^(W6iliff Conach^#1F^,!0B^""m^!'K^#0[pWanted Pos^#!i^&&4^(%;Sel^!<NFish^-#A172.59^!#+1.02^'&68^('1Wanted: Lieutenant Fango^/%'151.53,-9247.12^')Lockmaster Bare^%Ub^-cOrcy^-1,215^#uv225.8^%b|^/Z:^+!/Darc^!J9^&&49^()n Free Lunc^'G[Darc^#nZ^,#@145^"({211.36
>>^<"Eni^!6<^'!~1^(/hDry Tim^!pi^#P,16^(+WDry Tim^)pi^%wKaniel^#ch^0!B45,-9231.34
>>^:"EWi^!vB by jumping ^!)/^![ianni^!#<down^%hS^#+d^!Z!^%+TThe Defias^%p_hood^&!WWile^!a&^",}^3*?07^!p!9351.66^,"7Sh^!h\^'+?74^('aHilary's Neckl^),mSh^&cS^-'D5^!|>-9360.78,9^/8a2^%p%9386.56,9^/8a2147.41,-9308.0^3!\090.96,-9373.82^1!51986.76,-9324.3^!9N^-!12246.40^!##9.92^1!52309.57,-9376.2^3!\397^"/{363.97^#.ySwim underwate^",Acheck^!#Ispawn loca^!H7. There are 8 loca^!H7 ^!8b2 spawns up at once^!.{Open^&,<Glinting Mud^&8;it^&8.^."E^&.{This has a 5 second cast tim^!`d^%8j^!"U^3?J2205.58^###52^-`z^!"D^)yN^""S^%#{^7"E^"!;^7HM2$#;A>$"[>t^(EU^*=+^(mg^2Bt^#>`^YBP^&"F246^'%f^-!`^""u^.!@^7'n3$%wS)3$&1N+^%<2^!=t^%1F^+=g^%<Q3^(@9Vis^#{eHerbalis^'JG^.SJ^+,M3^/259.06,-9790.24^1!c2242.71,-9792.70^2!d2271.14,-977^!{q^0!b2321^!|D9776.63^1!c2512^"7K603.17^1!c2209.06,-9790.24^1!c2242.71,-9792.70^2!d2271.14,-977^!{q^0!b2321^!|D9776.63^1!c2512^"7K603.17^?+|,^6+P^"f\^*!9Po^!Gzs^&9&Remember to deadzon^!A1|^!+.^'!6Po^!Gz^01D^#*.^/1)^*1?2^#*.^&!5Po^(Gz^aS*^)B3^`Ph472.1^!<>66.72,-1^"DW^':n^-9kSunken Chest^19K^!KO's^!Lybox^P9&^"IT^54J^,"#445.6^!MD40.75^"(}^'1MMurloc Flesheat^!&z^&'qMurloc Sc^"0h^-12some o^!l`^!"HSpotted Sunfish^'7WlMurloc Fin^+&w1^"uP^&0`468,8,1^!/V^!&7Murloc Fleshe^!"}^!&7Murloc Scout^3%~^)Qi1^-=s^&U<^&-~^-F,^)Sq^#-V8^(IsThe Everstill B^!&.^'zS^?QL40.1^!N148.14^-Hoori^!%@^#nB>> V^"nATras^(IZorin Songblade^)`w89^>\(^5D8232.350,1^1IA97.9^!O324.68,8 ^!*/i^'M/Town Hall^2"g377.51^!Pa9.46^3/q403.56,-9173.5^30c415.07,-9034.28^3/#09^!*69067.7^4/%99^"*?078.4^30;772.3^!O326.8^#'~^,"a808^"4u313.58^2/#791^"0!355.86^2/#838.1^!GG50.5^3/q840.1^"Pb0.92^2/#854.01^#O26^#'~^,"a867.69,-9183.2^3%|924.13^!&'9^5!9928.9^!!@31.7^#%|^'-l^'cwOutrunn^#3s|c#e^'cwRenegade^)-M^'cwGrun^1-6thei^"/DBattleworn Axe^"3O^,-jTidecall^J-Othei^"/D^E,m^'-lDire Condor^0-5thei^"/DTough Co^!(m^3=Oer ^9>%thei$"'=f^'!l^'9!ystic^2I~Brut^!&e^5"=Iron Pik^)&elIron Rive^!!&^"5SBe careful as^8'<^!59^#fw2149^!fkNet]|c#w^"&~^+#B^!59^#fw2154^!fkKnockdown]^)8m0,1
#loop
.lin^1kK,37.16,45.20,^"@n41.34,4^!W:40.64,42.89,39.26,59.36,44.56,59.79,42.05,62.58,41.46,62.57,45.48,59.36,44.56^>-13^@,j3^1,B41^")5163.43,3^2+{1.90,-9143.45^2!8859.4^!7V20.19^2!8868.77^#.@85^2!8929.34^!!i5.31^2!8929^#/433.51^2!8859.4^!7V20.19^#!8^C8i^-/m1^"g%328.06,4^20c9.95^#0F87,4^10;89.1^"0"0^!"S^2/s1^"g%328.06^*I'0^%HK^<%%43.25,34.03,47.37,34.77,47.37,34.77,49.97,33.60,51.90,39.75,54.81^!#@6,54.70,44.93,57.63,46.48^=7w^2(8^,7=^2(8^,7=^1&2655.60^!7`1.50^3)+697.5,-9150.5^3'%760.6^!'.63.72^2&375^%vb25.5^4'q21.8^"@G^!9c^%%i^/O#^<"H52.26,3^!eh54.08,3^!vb54.98,40.31,56^!)}1.36,57.26,47^!!U4.7^!*\58,52.67,42.73,^"5S41.55,52.26,36^0)M70^!&_-9104.36^2&3744.8^!(C2^!*3^3%u^!!J-9158.6^4%*03.6^!&#73.8^3!G81^!-!-9264.21^3&>759^%@&4.9^4!G14.2^!!P93.6^3-C667.^!!P76.6^3,.^3!V^2USdisable^!hpbox^(+_89,1
.disable^!hpbox^(+_89,2
.disable^!hpbox^<>9^"D%^02?^"D%^,8N^"D%^/8p^0D%^)D#^'7W^"D%^(1a^(g:^);C^3g:^+e9^!9[^,e%^!9?^1Lm^(YM^,5=66.2^!?n10.8^4Uv70^"UZ155.4^.?=$".9g^-#Q^,#0^+e9^!9[^,e%^!9?^2E+063.1^!&D09.62^"NB^"E?^-}|reanna^(t'92 >> ^#HO^&*0Goul^"G&^"I(92 >> ^%Hy^&*0^'!H^"LqChef ^#!u
.itemcoun^%5A
.itemcoun^%0@
.itemcoun^%*j^*a%^6&a045.3^"0Y5.8^-O8Marti^!Sw^%N|^!a[^%!2^2aM^&ae^(zjDelivering Daffodi^(NV34^'NHAn Unwelcome Gue^(a<Martie Jainros^2&w^0L.1955.5^!v+81^4[/192^#F~343.5^.S)$",n*^2iU10.7^!NO88^"|yKill^"D-ellygrub^&DCKite h^!aHward^!%hfence north of^!&6Lamar|r. Jump back^!*Wforth to safespot her^!|%out taking any damag^"z~^0D:ellygrub^#C:s^"C1337^!C(Charge]^&ne6025^!C(Tremor^)Bv34^%!8Bellygrub^&#`Lamar Veisilli^3)P^K&N^!%"^&_2^L#q^.#+0.0^")66^5N#024.9^!7@45.0^2Nn^Y*"^+!/^i!m^Q*"$"<)A^?Z:03^!iS-9101^&jk$#;1d1994^"lF037.0^3_u017.59,-8984.62,4^!2Yravel to^!-eRethban Caverns^)c2347^%3Y^:Be18.95,24.50,21.62,2^!Cy21.89,15.06,20.21,1^!GD18.82,15.03,16.06,17.08,17.48,19.55,16.05,21.04,18.95,24.5^/&b82^!>I8929.740,2^1'Q40^![{8918.45,2^1'Q46.03,-8793.06,2^1'Q09^!M.876^!_+2^1&d79^!*i8792.62,2^1&d19.47,-8822.30,2^4'{29,-8858.07,2^1&d19.25,-8879.64^3!7^2#u^0*9Drudg^!WJ^7[V^%'*Ore^#a9^*)B^&uN^.Y+^.*7B^%uW^7[V^BY?Mi^"tt^!pHCoppe^!1*ns|r i^"pMcave^0[V^!)1^%'*Or^+oF34^!On^+sqDrudge^/(}^+sqB^!uW^2(k^'smB^!uW$&c&g^W+t.xp 21+14365 >> Grind ^"!.65+/25200xp
.is^!0gAvailable 92$&c&g^b(*571^,'=571^0'+TurnedIn^%&j^Gzu1978.7^!#"75^!v-^.cS049^![Q8823^!#I^-cS1970.2^!#G24^!"4^.cS033.00^!#o3.37,-^-cS1930.76^!(%8.63,-^.cS305^#t'71.01,^!HSLogout Skip out of^&.a (o^".bEAST side)^"C6to Lakeshir^8F~subzone 69 >> Return to Lakeshir^#80^.@Sri^(/@fOslow^(F62^)NI^'Y/Menace^'N*9^'MLTharil'zun^&Eg+Marshal ^"!1^-#729^%cJ83.90^&F489,1^(F)The Everstill B^!,F^-#7268.5^!j'79.27^&Eg+Foreman Oslow^2Ft242.4^!J359.00^,!@Verner^(Q5118^'MLThe Price of Shoes^&EgVerner Osgood^2Ft172^!=B9261.0^-FLBaren^)NW27^)P[Selling Fish^'N*50^(Q(^#W`Poachers^'NU50^)P[^#W`^'!H^;"j^%#+Dockmaster ^!":^#(~sticky^%V<Kimberly^."l58.6^!"T3^!+"^!-3ve^!{t>> Ve^!{tTrash. You can sell^":5T134708^!MQMining Pick] now if you w^!!m^##*Kimberly Hiett^3"q55^"mu225.84^"YOI^!YH^!)BInn^,"IDarcy^*UN^)&7^3Tg^##*Darcy^EFj146^#%_46.54,12^0/a67.0^!"T20.34,12^!=2^&C(^!OO^+Y8$"uYw^6%Dhs >> Hea^#WUGold^(0%^%"t29/0,8^!tF-94^!oD^,"EArgu^!LL^%&%^!,-^)-q^-+z^&,5^(.w^'03^"+a^&!7Smith Argus^>%E29^!2)58^#2C01.52,1^)5;29^!2)74.32,-8881.39,1^)5;29^!2)86.4^"1|4.91,1^*Jj^&#0Paxton^-"}29^!2)86.4^"1|4.91^,"EPaxto^)*u34^**f^(Aj^(_26^*"!^%01Kristoff^&!7Brother P^!"/^1%PCharysEnd
.cast 3561 >> Cast^!-V5763^"_*eleport: Stormwind]
.zoneskip Stormwind Cit^2+<CharysEnd^#a:===PAY ATTENTION===|r
+|c#wRespec^%PSFrost AoE spec|r^!:d<22,1^+"f53/0,867^"kl012.6^-"@Duma^"&crain ^!#* Tra^!5.izzard^([4ginor Dumas^!:d<22,1^1%PCharysEnd^&"a53/0,887^",T017.80^+#N53^!',^!v3-9013.14^+#N53/0,868.8,-9004.27,8^(#K53^!',7^!%&9008^!Q.^(#K53/0,863.9^!"-01.40^/![928.6^""O0.10,15^-!6962^!=_8990.73,15^-!6949.8^!"-09.3^2"G942.34^!!A1.49^!![>>Ex^#kZMage Tower^+!494^!{4-899^!EM^4)}^""o^%)\^+#!BankDeposit^"%yDON'T Go below 1g 43s 30^%%S>^4%I94^!{4-899^!DD>>Ente^"M`building^,%"^""o|r^&3{1307 ^!&7bBuy|r^"3K851^!'0Lesser Mana Potions] |c#band|r ^"3K831^!'0Hea^!6>Potions] |c#bfrom him (i^!<|y're up)|r^)sy482^!T2^&3warys Yseria^#-h$#:#>^)sy4828,1^(3zarys Yseria^#-h$#:#>^)sy482^!Z[^8#i^#@@^4/_$"<#=|c#b,^&"B^4!g|c#b^"_Fa^#"B251^"plCloth Belt^:!M^"_Fif needed^,!0^!'f<1^)!-^!#q<1^)!-4829,<^;#l^870^"-w52.4^"Iz^!-A^*Lt^"-w29^!I2^!6b28^+Lu^!#B789^!/A8904.59^+Lu^"!C58^!oN^!OL7^1!S810.33,-8832.4^,Ss^#!i7^!BJ8850.19^02t822.1^!;,65.6^61KAdair^&1,^"'QAdairX^&!*^#!i2.1^!;,65.6^B'&Adai^!In^&&N1^!:4^#&@ non-inte^!pG^%%k94^"8{Scroll^@(K^#"jAdair Gilro^?B|^#49^!Tf-8803.220,^.2q872.70,-8682.39,^!LwRun up^!&zedg^!=}the wall instead of go^!yiroun^,I*^"'w66.64,-8623.23^,%B^%?t^*@b^!#}^(@L^=?|^&?t^*!.^!"%638.26,-8342.2^.NYillibub^(%.55^!Ca^%#w^%+73024^!#SBronze Tube^,#Fif its up^(#(Billibub Cogspin^!CD^()y371^")~^-aw174^C"l522^!yA8352.80^"!l ^+s5Deeprun Tram^6"l^"=[^%IwDeeprun Tram whilst spam casting^%+6816^"++onjure Water r3]^#!/^![eIronforge^!"Yak^0!tto Ironforg^,Jn55^!G(249.87,-4793.3^-B_^'#o^)%|175^j%jGearcutter^i#p^)<d^&"|5/0,-977.98,-4^#.(^!\p^'+MIronfor^!mon^#}q^&"|5/0,-997.66,-4886.4^-JIBailey^!o||c#wNOTE:^!Q<need 12 stacks of each c^!0{(|r^!!F91^"1PWool ^!0|]|c#w^%1_290^"1%Silk ^!0|^+!A892^"Wyageweave^"!'^&!A^!b}^"!7^"0FRune^!!e^!!A) to d^")E^"!e^"-<s later^!Y7'll ge^!Chse naturally as^!W_level|r
.bankd^"#Y 17056,2592,1015,1083,2665,1922,1284 >> ^##Z^!#(following items in^#)Fbank:
>>^#!Z7^"7wight Feather]
>>^5!Z
>>^!&;970^#7wan Wolf Flank]
>>^!&;277^!!0Glyph of Azora]
>>^!&;849^"!0^&J<Seaso^!WpHerbs]
>>^!&;629^"!0upplies^!v9Sven]
>>^!!876^"!QCrat^!.GHorseshoes]^'*}^!"9 Stonemantl^%d!^"7m^8*S^,)M^!&-withdraw 465^!%VWithdraw^2%I^!+nyour^*%,44^#=AMysterious Fossil^?!D^,)`15.2,-4606.38^-i.ilsta^#38^!N%356^"Yk^!N%^"Pc5^""v^'PS^&)u^'!DMilstaff^"P4ey^%!)^**cFlyMene^bOc^1)e28.48,-4614.62^-efDink^DN6Di^%)h^5/"Star^L4T |c#wto c^#44as much w^!4,as possible before taking^"'6light^3Nw^!!+^#(.^%#:^,3:15^!:e-4820.914^,"&Gryth|r
.fly Menethil >> Fly to Menethil Harbo^(1gryth Thurd^%h<^"3{Wetland^!a&^'5OWetlands
]=])
