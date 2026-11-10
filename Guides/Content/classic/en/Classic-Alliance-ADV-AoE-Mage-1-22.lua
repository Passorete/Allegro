-- Tempo Suite · guía de subida de nivel. Licencia: Guides/Content/LICENSE.txt
local _, TS = ...
if TS.Guide.lang == "es" then return end
local faction = UnitFactionGroup("player")
if faction == "Horde" then return end
TS.Guide:Add([=[

#classic
#tbc
<< Human Mage
#name 1-10 ADV Elwynn Forest Human Mage AoE
#version 2
#group ADV AoE Alliance Mage
#defaultfor Human Mage
#next 10-11 ADV Dun Morogh Human Mage AoE
]=], [=[
step << !Human Mage
#season 2
#completewith next
+In Season of Discovery, you should NOT start outside of your race's starter zone as a Mage, as you will be unable to get your first rune here (|T133816:0|t[Engrave Gloves - Ice Lance])
step
#completewith next
+You have selected the Advanced guide. This is the fastest guide for the fastest class in the game (Alliance Mage). As such, there will be a lot of niche mechanics used as well as highly difficult AoE pulls. Stay persistent while you learn! Good Luck!
s^4%0.goto Elwynn Forest,48.45,45.80,50,0
+|c#wKill |c#eYoung Wolves|r. Loot them until^!!9^!#o10 copper worth of vendor items|r
.mob Young Wolf^"%2.goto Elwynn Forest,48.171,42.943
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |c#fWillem|r
.accept 783 >> Accept A Threat Within
.target Deputy Willem^"%2.goto Elwynn Forest,47.48,41.46
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |c#fDanil|r
.vendor >> Vendor Trash until^!!9^!#o10+ copper
.target Brother Danil^"%2^4%}26,41.93,15,0^5%~923,41.60^`"bMcBride|r inside
.turnin^%#cTurn in^/#Q^%#i^(#_Kobold Camp Cleanup^&!=Marshal McBride^"!'^G't97,41.14,10,0^3#&9.26,40.67,10,0^3#&9.66,40.15,10,0^3#&9.44,39.89,5,0
>>Jump from^!)mstairs to^!)mrail^3#&9.66,39.41,10 >>Travel toward^!"#Khelden|r up^"!o^8'{^'!C^_')Khelden|r
.train 1459^!&&rain |T135932^!1EArcane Intellect]^&%:Khelden Bremen^K%!^D"Z^@##^B#K^)+[^5!9^&*j$";+y5261^(+WEagan Peltskinn^(.4^00-^E%V6.10,42.57,7^6#.6.59,39.35^V3-5^;2K (including^"7farmor)^J2-^q/`>>|c#bBuy 10|r^!&:2794^!&1Refreshing Spring Water] |c#b^!(whi^!!-^3.f
.co^!%~ 159,10,7,1^P.294^!+?^`#`^!((^!,k^"2C^%(7^%26^0((^#(>3^)6k^"&= Across The Bord^('u^/((^5'Y>>^%&Ll^+&C an^!)hlTimber^2&>^#<5ir |c#lTough^!%. Meat^!"tFocus o^";{|c#l^+&C
.^%'Q 33,1^.%9^!%8Timber^(%.#loop
.line^/#{01,35.68,47.70,35.04,49.81,35.14,49.82,36.23,49.18,37.16,47.01,35.68^5%#^&"&3^69a^(!y3^69a^(!k3^69a^(!_3^69a^(!O3^69a^("(3^"57^&,G^#7`Vermin^%)n^",HLevel 1^!,C^#7`Vermin|r if possible^*##^!(Smob^%7aVermi^%1q^7"B9.32,37.91^!9o4,37.88^!-'^!!L29,45.6^!,U05,46.03,40.91,48.0^!5?55,49.32,37.91^51/32,37.91,3^89a24,37.88,3^69a^("h^7!;^("Z^7!;^("L^7!;^("@^7!;^-!o$#"+I^2!6^{-{33,^*,v^V,=$"+6~^m5l^:4w15^T4U$"'ED^)!i^2Cc^#2U15^(2KInvestigate Echo Ridge^'2W104^(2KGlyphic Lett^(!C^3CC^9/E25,36.41,47.39,35.77,47.35,34.06,46^!.&2.42^!3g5,32.77,50.11,34.9^!5+25,36.4^4/77.25,36.4^9-17.39,35.77^:2?35,34.0^92@6^!.&2.42^;4%5,32.77^7,f50.11,34.9^;4&25,36.4^.,>^%1:Worker^+*n^"%e^(0gWork^&7u$&10K.xp 3+11^!J{ Grind to 1110+/1400xp^33Q^+9Z^H3@$"hEi$##.}^",G^%,o^<,:2^)I4Skirmish at^*!M$%LZL^%jd^9Y,^pU\^#7v^#1v^%!d^.1g^"Tf16^,T[84^"h\Frostbol^=[+^&pY$".#*^%bp762^!-k^%(+pell Research << ^!pg^s!w$%u[+18^('9^#1Bhood of Thieves^:_q^'yb^!94#label CALEENCI^,%WRedBurlapBandana^3:p2^!8.8.79^5:s5.43^!qM7^+:#Defias Thug^3GZ^!&34939:0|t|c#l[^"'.Notes: CALE ENCI]^&MKNOTE: Y^2w8^!&E^#2Y^Av` |c#w^!tN^#w<can only^!w#a^#2Y373^"&+Comprehension Prim^#22win^/weing^!wM|r^'yt^'1d203751,1,^!'>^%9PDef^%%L^%,=401760,1^!'5^',q^('/requires^G&u^",;401760 ^"#[Use the^#"?^C%)^!!vto^"z0^H#2
.use^#!;
.itemcoun^'!<^)?1^#&|^w&Z^=&G3^5*#53^!2U0.52,3^5*#55.09,49.00,3^5*#^)%l3^5*#53.8^"`I5^"!;^7E45^!0349.29^("c5^!":^"D79,54.58^!!j2,55.15,47.86,54.76,45.96^!":1,44.79,,5^!0349.29^2!65^!0349^:Bi^'"b^8AK53.8^"D7^8Bg54.58^!!j^8G?55.15,47.8^8Gh54.76,45.9^8Gh53.81,44^!"W^6Fs^!0349^&Bi^F+g|c#lRed ^"#q ^##k^,Ec8^1.-^"+"optional^.31$"**Y5^A)I5^A)#5^A(W5^A(150$&*1b^0)<$"p4L$"/<k^%IB8,^*I:^5;A^#;V^!?n^%;Hounty on Garrick Padfoot^'ZP90^)s"Milly Os^!y<^G{CLaborer
+Equip^&%\5145^!"`Militia Quarterstaff^#&31159^)&&1^!Q!^"&&Stat 16,QUALITY,<7^"&&Stat 16,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<2.7$#F~K21^;Pu^ED~7.76,31.62,40 >>Go^#OA^!!Gmin^&ad^!8B^%!V^4T=99,30^"DO^7CP32,28.84^:!F58,26.57^8!F9.95,25.74^7!F50.27,26.83^0c=^#!q^+5U^"#6^([a^%!q^6&b50^!zy9.35^`W)illy^)O?^#);^%*:^,)-^')C^)h2^!)-'s Harvest^'U0^*),^0"wHarvest^9;-3^#|@^":d82^!3f8,54^!2M8.10^!842,49.58^!2+5,50.68^!842,49.58,54^!2M^"!Q^'!t^586^&!q^9?6^&!e^9=P^&!V^:>C^%!0^:=+^%!<^:>C^%!0^9=P^&!V^9=+^&!q^&d75+117^!06^(d#75+/28^'cn^/;3^/)g$"/"3^"!Q^'!t^586$%)'a>>^%=[ |c#pBuckets of Grapes|r^%~Aground^#<zThis has a 5 second cast time^+~)904^97k57^!!\8.25^),h^,5Z^&=ahi^'Az^#5Z's Head^*,I6^%,:^-5Z^)4z$&o/?$"3#g$'F5P$"68.4 >>^*=S^)<}^'=;5 >>^#=,^!)c Manif^<<u$"6J\6,^!yQ^&I9^7H`^7Gz^4@v$"'{221,^*=Y^5yE^#=;5^)=1Report to Goldshir^hy09.1^!KT8^;~J55,41.56^:tP39,40.98^;t+^!KT1^;~%20,41.81^:tP5^!sh46^:tP33,40.93^"sa^!HI^&{|^2!69.471,41.586^"s6 ^/s0Neals^:qt9.471,41.58^`#dNeal^!EZ^'(>5^!%p^&v3^3'Z^%I;Neal^"{t^2j;^'Zt^5(?1429^#bo^!"q,12^&%Y1429^"zd^!'G146,12^&%Y142^!b!2^!NF.633,12^&%Y142^!b!510,40.095,6^&%Y142^!b!691,40.230,6^&%Y142^!b!595^"{(3,6^&%Y142^!b!324,40.492,6^&%Y142^!b!43^!~f8^<&*661^!~e02,12^"NAdown^"%(, then t^.#O^+|6|r
.isQuestC^%5*^![P^6!;^4#1661^!~e02^f~_^#|/^//b^!"V^*/H^!b!Researc^'[}^+!/^9"k^3"85.5^!g%7^`4yFalkhaa^!"n^#/#215^)~:Rest and Relaxation^&(GFalkhaan Isenstrid^9P~42.105,65.927^`Y9ugha^!"n^#(q^".z^%(a^2.k^%\u2^(.wThe Fargodeep Min^/.VDughan^8*-3.283,65.721^c8Miam|r through^!AOwall^%jiente^"lCInn^'"#^!'a^#!p^#Y(Candles^&!TWilliam Pestl^848home >> Set^"j"Hearthston^!kL^'"-^`&Erley^:0*3.771,65.80^`8NFarle^):+2158,^!!v^'"?^0%;^#_Y29^!;j^)_M.^!_lBuy^%`981^"i(Ice Cold Milk^"ehdown to 2 silver^!"'^"&*Innkeeper ^""-^;(75,66^"N+Jump onto^!&[Chandelier^(0:
>>^)"9Zaldimar^0'!^#nIe^!eMT^!nF^!%Gclass spells (Fireball R2, Fire Blast)^&&-Zaldimar Wefhell^#Lz^5*[4,67.2^`5URem^!"(^#&O47^(&FGold Dust Exchang^'(ORemy "Two Times"^1%qBoarMeat1^)N(Stonetusk Boar^1wwT133970^&t}Chunk^!MZBoar Meat]^"Lu^"k6769,4,8^&T2^+!C^"!p^\#BBernice|r^!(_^!Aaa^("Z8^!(A^#"GLost Necklac^'"/+"Auntie" Bernice ^!!Cfield^2#g34.486,84.253^&"W8^)1BPrincess Must Die!^2#g34.660,84.482^&".+Ma ^!!Cfield^6+o^/gSTunnel^!g;^.!2c#l^&"@|r^!(_|c#l^+,9^*Lu47,1^)T=^&v6^,"8^:-*132,85.72^`:`B^,K~^"%u^%.e^,%g^%#h^)wYPie^!!wBilly^'@5^!JyMaclur^+ol^'(S^4-#16,89.6^`/hMaybell^(9j^##h10^)wYYoung Lover^'2&Maybell Maclur^#1j^4*`36,89.3^`61Joshua^*z1as much^@3s^#8Tcan afford ^0yL2^!=3^+y6^#"I^"!'^,%L^:)K$"<.3^1"-29.840,85.99^`!jTom^"/J^#&H^#"i^%&;^+"Y^%"p1^!O<^#"bSpeak ^!)CGramma^&"KTommy Jo^*+3^<ZL31.15,85.36,33.08,86.64,33.51,85.22,32.17,83.88,31.15,85.36^3081.15,85.36^7\033.08,86.64^7\033.51,85.22^7\032.17,83.8^8\W31.15,85.36^%ck$"[&3^+0q^l2t^!G||c#f^"!h^/Ed^"1w^%)=^,1i^%2!^)ZVBac^!![^+1a^a7A^#!(^#(}^(K?^-(j^&/n^);:Not^!C#^#Ck^'5k^"!9^@7094^!%`6$%/5P^*MG^,'g^%'}^-AWtoot^'3%^07o$#Z5G.itemcount 1179,<8^1%3^"L\^1%Q9.00,82.27,15 >>E^&Ji^,Lh^0%2Goldtooth^;#w^%#5^%#kMin$"7#[^)!6^!">^*>f^:#z7,80.87^)a[^.#m71,79.92
^%#Lone of^!#Elarger open spaces in^.Tm^'!D2^&vq^Ci739.95,78^!g"^'aY^,'~0.43,78.^+a_^,'~1.73,78.03,40 >>^.eHe^&"{^%OI^#>`^((L^1(&1.73,78.^!O!^&"m^&"{^2~u^#.G's^&?M^*!Y8^!!I^!~;^&"z^=5\9.14,82.87,39^!D14.79,37.8^!9G40,36.76,83.19,38.02,81^#w!14,82.87^5%`14,82.87^88w9^!D14.7^8{}37.8^!9G4^8yG36.76,83.1^8{}38.02,81^!w!^68u9.14,82.87^.8M$"w)` << ski^Go61.29,79.85,-^4JL1.7^!+F49,-^4JL1.91,7^!&,-^4JL0^!>[0.12,-^3JL39.90,8^!sV-^4JL0.86,81.24,-^4JL0.32,79.31,-^3JL39.30,60.48,30 ^!2swPerform a Logout Skip^#;P^!,Zcave by jumping on top of a shredder^!k: floating log^"k; crates, o^"0Eminecart light^#;P^!,Zcave^#k:log ou^"[mback in^%2vwAlternatively, run b^#4q^&`>^&*+^0!Hsubzone^#4[Retur^!bd^'f9$"0_t^#;'^"\V^&v[^0\G^%\`^)gMA Fishy Peril^<\6$"6kc^!0F^&:wA Fishy Peril^&:`3^)Y&Fur^!v7Concerns^&;)^"iy^%:v^1ij^#:\7^)O#The Jasperlode$"~i[^%#u^*%_^-n}^%o4^*Oshipmen^!qmStormwind^(PF^*((^.F\^&O}^)qQC^"K%ing Kelp^:nm$".lv^'@H35^@@7^0?[^-?B^%K&^!>l35,432,1^Tj096^"&_^`CMrog^*"}^&F@^##K3634^!#@Small Brown Pouch^/#.^%Gorog Hamfist
.money <0.05^J?K43.24^!!j6,10^5>B2.88,65.52,^"&JExi^!7L^!'~^6"-50.45,62.69,50^48Y51.09,64.75,50^48Y52.66,64.95,50^48Y54.10,62.74,50^48Y57.48,63.21,50^48Y56.37,66.5^*81Murloc Streamrun^"7Y^&7mMurloc^47UCrystal^!,+ Frond^&6IBe carefu^!.+^8!ehave^%*C307^"*8ncreased Movespeed]^(<[11^!)Bmob ^0!a^"<5^"!>^J&_61.66,5^!(f^!%U^'Ip^-/~^6%A61.19,51.4^8F[60.68,50.84^7D=60.40,50.16
>>Follow^#7/ddle path^%F'cav^!{[c#wBe carefu^!.+^(=`Geomanc^"!Lca^!=.|T135812^!'L^%ty^!'6w(Ranged Cast: Deals about 30 damage)^*<n76^LKG^C#H^B#p1.81,53.89^#Oz^%+O^F%?73.973,72.179^`g(homa^!Bq^#2y^"7,^%2i^/6|^%73^)U%Fi^"_2^"n|Guard^'3J5^)2CProtec^"+MFrontie^'-)Guard Thomas^J&074.89^!:u0,4^5DS72.59,65.60,4^6!F1.61,60.82^"//^#.da^#.`^"kt^"!5 Be^!gN^!9|see^&.?Prow^"Ic^((!52,2
.unitscan +^"kt^"!5 Bea^)("5^&,N+Prow^:_e72.65,60.33
>>Click^!"K|c#phalf-eaten body|r^!Cche ground^#)@This has a 5 second^!(o tim^!N*^%#d^*8d^:#%4^)<~Discover Rolf's Fat^2VMBears^3!C8.78,60.94,70^'J!a^#.`^"kt^"!5 Be^!gN^!9|see^&.?Prow^"Ic^((!^{&_81.382,66.11^`:ORaele^!CP^%)h5^*"yA Bundl^!Y{Troubl^'AdSupervisor Raele^#79^2gI^%4)^!%CBu^!?B Of Wood|r a^")Jbas^&Y{trees^E#|^&!*5545^%-n^2"89.79,55.51,^""y^.Vcp^#"aCorps^!#TisOnQuest 4^#8S^2"89.79,55.51^%!o^##h^%99Lurk^1:9 Forag^"4iguarding^2!u^"#1You may^!9! to kill^!at^!NNreset^!9T^69JLurk^'4i^"8w09^!t'[Backstab^#4CMelee Instan^&42d^!%L^#3~^"g9behind)^,:4 Forag^/4i9^#B'Drink Minor Potion^#4CSelf^#46H^!4.for^#4*65^(3~^-+E^,!o^\+#^#",^#*7^2)a^&H'^)E*Repor^!Ds^*/#^6cP8^!W=55.18^!hM8^!8<8,79^!922.31^!hM6,5^"|:0.88^!8<8,8^!W=55.18^!(76,56.70^!Yz^!1O03,80^!Cw^!YO81.27,61.59,81.58^!Bm^!`"79,6^!Yw83.25^!8k2,83.48,59.19^!`G7,59^!|9^!W=55.18^3-.^!W=55.1^8|180.88^!8<^8|179^!922.31^7`A8^!Y25^!|:^6`@80.88^!8<^8|18^!W=55.1^8|179.76,56^:`D8^!Y~60.03^7`A^)&e^6!:^)&V^6!:^)&I^6!:^)&=^6!:^)&1^6!:^)&%^6!:^)%u^6!:^."9$"P0~^w3#^#)+^%1|^'_:^O7a^"q7^8;:9.457,68.78^`CLSara^(8!83^*.Fd Linen Goods^'7Lara Timberlai^8O575.05^!@)4^5)"^B@L5^!hm4.57^8?z6.66,76.68^8?z9.27,79.44^7?z81.57,76.85^8?z^B@L$"?#,^a@f^"*!Deal 51%+^%7I^"&*^3@T^/@5^#jPpu^":#m to^%*Wf^&`m^"B"|r^&8q^!Qwmore efficientl^!go^,?~^,?L^&?m^0?cmob ^?Cw^~IS^"MS^%-v^4ME^"!'^":A^%-v^.:4^&N-9^)Gjeliver^#:+'^#:5^'f709^2:?Gryan Stoutmant^(-Z^*M(.xp <9^:AS^~"%^"MS^%-v^4ME^"!'^":A^%-v^.:4^&N-9^)Gjeliver^#:+'^#:5^9M1^69z7^!\m76.94,68.68^!'M9,68.23,77^!Lm7.8^!>_76,6^!|Z82^!!30.71^!{H8,70.6^!>O66,71.51,78.96,70.95,77.25,71.3^!!177,70.95,77.25^)!B^3%Y^(!@4^5bw^)!54^5bw^%!).78,4^5bw67.8^!>_76,4^5bw6^!|Z82^!-E^5bw70.71^!{H8,4^5bw70.6^!>O66,4^5bw71.51,78.96,4^5bw70.95,77.25,4^5bw71.3^!!177,4^5bw70.95,77.2^9!o^-&@^(hDDefias Bandit^4go^'7MBandana^%1-^!0\T134939^!HQ|c#lWestfall Deed|r]^#1aUs^"~I|T134939^!HQ|c#lWestfall Deed|r] to star^")|quest^*0"83,1^(o2972,1,184,1
.disablecheckbox^"/>Defias Bandit^)LK83^*9-Dee^%G6Us^"~I|T134939^!HQ|c#lWestfall Deed|r] to star^")|quest^(7i184^+w_lbrow's Deed
.itemcount 1972^9+U69.89,79.52^)hEPrinces^'goher^!&~^#6VlBrass^!yhar^&7\Remembe^#6=te her using^!"Pfenc^+AA88^%Y+^%!2^:S8^q>V^#/e^"=V^'/U^C=F.is^!#KC^'%@^!!g << ski^%!cRedridge Mountains,9.62^!(L6
.zone Redridge Mountains^(Sointo Redridge Mountains^*#Q8^!!g << ski^2Un+|c#wC^"P7ly f^'i@road^%0GAriena|r. Avoi^"7!Tarantul^&,Y|c#eBlack Dragon Whelps|r en rout^!'(mob Black Dragon Whelp^"&q^%!)a^D#P30.59,59.41^_&8^%!=
.fp^4"uGe^")I^0"tflight^!o(^&%%^"!= ^!<Efeath^%;&^1hQh^!"bHearth^!7~oldshir^8kP43.283,65.721^_&8Willia^"zO^"%H1^"y"^%%<C^"+)ing^!t@^')<1^))1The Escap^'=f^#!l Pestl^#"}^\"NDughan^''zfArgu^*p:^!;(^&ZH^5:w^#;W6^)!TT^0qc^%!72^*;)Westbrook Garrison Needs Help!^Z><+Marshal Dughan^3"v2.105,65.927^)><^)oaElmore's Task^&#s+Smith Argu^3Jh41.706,65.544^:"|16,89.63^_"OMaybell|r inside^()1^!(W^)&@^,(FMaybell Maclu^%*J^\!bMa^('7Berni^"3P^%1u8,^*1l^%37 Must Die!^)#p Stonefield^2"(34.660,84.482^'1w^*pFGoldtooth^2"(34.486,84.253^'"h"Auntie" Bernice Stonefield^=@v31.15,85.36,33.08,86^!Y!3.51,85.22,3^"a;^"[T1.15,85^!0I^0"&31.15,85.3^8Yn^*"3^5!9^*"'^5!9^*!w^5!9^/!Fxp 9+482^!Z"Gr^!w1o 4225+/6500x^#3U^!"mtusk Boa^*nc18^#)'$"V"[^*"3^5!9^*"'^5!9^*!w^5!9^/!Fxp 9+482^!Z"Gr^!w1o 4825+/6500x^#3U^.%}^+A-<^8@|24^!I[4.45^abtiner^(+~^#1j^%*\^=1Z^#*%Deputy Rain^%6u^\,wFarmer^&A@^(,3Ver^"7~^#0"6^-4IForgotten Heirloom^'-_^"AL^&~4^-A>^%*%Farmer^&A@^#!u^%B#,59.95,19.35^'MN^!28^(1c^!A}Stew^'0%5^)n>Poor Old Blanchy^1"/1,1^!>n^&"G^!#K^("8^0+n$"T%K$"A"E^'"H^!#K^:"81,1^!>n^5<u>>Ope^"vQ|c#pSacks of Oats^-vV^1KAHandfuls of Oat^'_u^Giw151^%M8^e'ESalde^&?D^!e:^"J0lma^(:%^##k9 >>^(&/Killing Fiel^(I[^%%dSalde^&<e^'#"6.04,31.23^'?0^*>P^3#|38^>%*2^!A1^##[Gor^".5L^!>qPi^(<~Salma Salde^&<e^'#"6.42^!E02^8"j|c#wBe VERY c^"G8 of^!FKHarvest Watch^!eA^&FOHarvest Golem^-F4^,#(6.33,47.52,20 >>^#H4towar^",C^!C)|^e1c^!C)|r,^"EEanuvin|r,^+&tLewis^0?z^"C@^/c|^0C)^%*c^)#YThe People's Militia^'#9^0C)^6!G^(B5^)#YPatro^"&9^%!B^'#9Captain Danuvi^4#"47.62^',618^)*WA Swift Message^.!I7.002,47.169^'#9Quartermaster Lewi^*Q3^)!B5^!~'64^beH^)90^%#,^'|[^,"w^%#32^*#*Continue To^"Oiwin^'60Tho^8O[^}"#^!90fly^"Oi^!qD>> Fly to^"Oiwin^'60Tho^8O[^!"#^&qIClassic,63.10,65.18,2^'bp^&qIClassic,58.13^!QT0,2^'bp^&qIClassic^!"W6,61.83,2^'bp^&qIClassic^!!s5,64.79,12^&;`^&qIClassic,56.20,64.60,^!&<^/([Morg^'.=^?!c^`KWorg^!.=^''q,^*'fShipmen^!,U^/%)Morgan^*Sa^,!c City,55.4^!Mf26
>>^)%VKeldric|r
.vendor 125^!IB|c#bBuy|r^"du830^!dkLesser Hea^!*tPotions] |c#bfrom him (if they're up)^!'u^"#zKeldric Bouc^%VU^9\%^,!c City,51.68,59.86,8^/!f City,5^!":60.41,4^/!f City,51.59,60.15,6^/!f^"!F39.17,76.58^"(h^"5sJump up onto^!;Mtorch,^"31drop down to get under^'!+^&:{With Shadows on "Fair" or "Low", get i^";Nmiddle of Derek^!;MDinosaur's feet (the ^!_|er part o^!#9 dirt) just befor^"jzblue void,^"31walk stra^!_{forward^&4z^&!*^"!F38.61,79.39,1^34VJennea^#'{^,aw^&!*^"!F38.61,79.39^,%IJenne^"fJr^!D5^#d[in your class spells (Frost Armor r2, Frost Nova, Polymorph, Conjure Water r1 & r2)
>>Total Cost: 15s
>>^&nDyou may want money^!A4^,*W (3s each), Bronze Tube (8s each)^"93level 5 food (20c per 5)^&*'^""J Cannon^T)j36.30,82.90,6 >>Go through^#AJeen portal^M0j57.32,59.15,1^<0)7,57.90^;.e7.81,54.73^:.e60.05^!)10^:.e67.54,46.8^#'i^4-n71.01,48.62^:.e74.31,47.22^544Os^"1.^93n74.31,47.22^,)UOs^#1.^%2S^#93^'iE^#9"^+22^&9;6^)91Dungar Longdrin^'d2Osric Strang^N6e9.20,40.75,1^'TM^.!267.03,40.27,1^'TM^.!264.49,36.75,1^'TM^.!264.97,29.32,1^'TM^.!251.89,13.1^<4a1.76,12.08^544Grima^!,t^:3n^'!n^,'1^'!H^(Dw^*eD^,jI^%IY5^!fO^#&3^!!3pike^!U1^!m;^'Nk^#!H^#jJ^;7w25,7.07^,'1Billibub^(765519 ^!2{bBuy a^#6y3024^!6l^(-C^,6Mif its up^(6/Billibub Cogspinne^*ZP4371,<^!{qney <0.0^"w-^F,D63.89,8.25^"F\^%w[^#3UDeeprun Tram^6%b^!vfRid^"1MDeeprun Tram whilst spam^!L`ing^#6y2794^!6l^,4J2]^%f7abel Mont^%ZTIronforge,76.41,51^!d"0^!9c^+>onty|r after taking^"9Jram^',<6^+,1^#!PRat Roundup^(>)nty^%L3Us^"!Y^!%:942^!!&Rat C^"MC's Flute]^%TK^!K>^#!PR^"TP^#8B^*"-^'SG6661,^'Z8^%!QRat
.use 17117^%L3^+>onty^),p6^",1^'t=^"!ORat Roundup^(>)nty^"~qskip^,"`^#&=^!~oIronforge >> Enter Ironforge
.is^!YuAvailable 31^*oVIronforge,67.83,42.4^-+n^'*G^)+S175^k+CGearcutter^=*H^.!V17^%l2^5)q^(!59.93,34.13^"'3^.!;3.03,30.09^"'3^-!;57.78,35.11^"'3^-!;55.49,47.74^5<HGryth^+.3^'!555.50,47.74^.-dyth^!I9p^+!zGe^![2^(!zf^!=g path^(,Nyth Thurde^"8D^7)t^'"[49.11^!_y^#-,^"!'^'"[44.08,46.6^*MK^'"[40.84,44.59^)M!^'"[35.30,32.76^)M!^'"[27^!;/1.06^)M!^'"[27^!oM^!EY^3#+Dink^5"k27^!oM.5^-3[Dink$#dA4Dink^<!@^*%Y25,12.7^4'622.59,3^!Tl^3&I0.40,5^!;3^!&I^!Cf^"`}^"IJuilding^#!(^'%Y18.14,51.45^5&*Firebrew^%%i^#3kIFHS^#!(^'%Y18.14,51^"tt^*gbirebrew|r
.hom^!)5Set^"#yHearthston^!>P^(.p^#!KInnkeeper Firebrew^1!@BankDeposi^%!)^(')3.05^!U;1^6'59^!Lf^!+O >>^".w^+),Ba^%!B^"!'^*')9^!Lf13^-7{aile^!03bankdeposi^#,I1611^!|{^#"}^!"(following items i^%QMbank:^!YF^43D^!YF132763^!3>^!Cf's Crate]^'<c^!!;^"|W^#eP^0N-^(!d6.35^!Gs8^#!kDun Morogh,5^"105.71^"&8^&Q\on top^%Oaside^!o!the vault. Logout^!JA to Dun Morog^!/?^G4_15.16,85.7^*-QDun Morogh^!T)4,49.56^#5)Dun Morogh^!4uxit^(#a]=])
TS.Guide:Add([=[

#classic
#tbc
<< Human Mage
#name 10-11 ADV Dun Morogh Human Mage AoE
#version 2
#group ADV AoE Alliance Mage
#defaultfor Human Mage
#next 10-12 ADV Darkshore 1 Mage AoE
]=], [=[
step
#completewith Rudra
#label Dirt
.goto Dun Morogh,59.84,49.56,40,0
.goto Dun Morogh,61.36,47.07,40 >>Go up the dirt path
.isQuestAvailable 314
step
#completewith next
#requires Dirt
+|c#wKite |c#eVagash|r down to|r |c#fRudra|r
.mob Vagash
step
#label Rudra
.goto Dun Morogh,63.08,49.85
>>Talk to |c#fRudra|r
.accept 314 >> Accept Protecting the Herd
.target Rudra Amberstill
step
.goto Dun Morogh,62.57,46.14,0
.goto Dun Morogh,62.78,54.60,40,0
.goto Dun Morogh,62.82,55.73
>>Kill |c#eVagash|r. Loot him for th^!%`lFang of^#%3|r
>>^:%g^!"z|c#f^'!` Mountaineer|r south of^!"zranch. Make sure you do 51%+ damage to him|r
>>|c#wRemember to get The Tundrid Hills explore xp and pull^!"z|c#eSnow Leopard|r to^!"z|c#f^'!` Mountaineer|r if convenient|r
.^%&. 314,1^/%8^Q#uturnin 314,3 >> Turn in^P#(^+&/Ghilm^"%iRemember to save|r |T133970:0|t|c#l[Chunks of Boar Meat]^"+Ewyou^!&+for leveling^'!I1:0|t[Cooking] |c#wto 50 later|r^6,4^/#B6.34,50.92,5^3(i7.72,53.66,30,0^(+h^%%YIce Claw Bear^+%CIronforge^,%+(m^&&eto deal^-&Sget credit)^&&?Be careful as they cast^#!I5853:0|t[Ice Claw] |c#w(Melee Instant: Deals an additional 4 melee^#&M)^%+9Ice Claw Bear^#!~sticky^%+&^"!h^/#B8.40,54.45,0,0^,#&^!!h^!"mrain 2550^!"[rain^3'Q^&)0Cook^#!y^4*=8.43^!!W6,8^2&H8.53^!.g4^,!LKazan^%#cbBuy 15^##?2815^'#4old Milk^!#'bfrom^#,9.collect 1179,15,432,1^&)0Kazan Mogosh
.money <0.0395^5*>8.43^!!W6,8^2&H8.53^!.g4^,!LKazan^%#cbBuy 10^##?2815^'#4old Milk^!#'bfrom^#,9.collect 1179,10,432,1^&)0Kazan Mogosh
.money <0.0260^5*>8.43^!!W6,8^2&H8.^F#A^\&7^E%P13^#%&^'7b^"'J^+#8Mehr|r^!1M|c#fStonebrow^(6+43^!/F^#5uThe Public Servant^&")+Senator Mehr Stonehallow^2!667,55.97^&6)432^(5zThose Blasted Troggs!^0!69.084,56.330^&")+Foreman Stonebrow^1,|Bonesnappers^)41Rockjaw Skullthumpers^&*VDon't go out of your way to ki^"7A^#&|^#6G^#&fmob ^1!a^G2v70.7^!"V23,30 >>Ente^"9fcave^*<m^*!{^."o70.9^!:V31^4:N70.83,53.17^4:N71.9^!2C48^4:N72.55,51.5^5:O72.62,52.56^1!m^)!{|r insid^"1gcave^B0N2154^!'>Knockdown^3/tStuns^!3Q2 seconds^!/7^&6I433^%6=^%!a^(!{^4(Y^+&},0
#loop
.line^)!-69.93,57.29,70.57,58.61,69.68,59.37,68.36,59.57,69.16,57.51,69.93,57.29^/!369.93,57.29^"7|^.!270.57,58.61^"7|^.!269.68,59.37^"7|^.!268.36,59.57^"7|^.!269.16,57.51^"7|^.!269.93,57.29^"7|^@(q^M'y^+4|Fras^18c8.8^"*M6^04FFr^!"S
.vendor >> Vendor Trash^&)SFrast Dokner^0J2419^""H^+!g^(1b^&1k^"1q^&AO^#09^%A=^40+^7/L^>/p^"AL^#1J^%A=^11<^:0a^>1(^,29^5"39.33,55.46^,!hDank^):*75^+9y6248^!)@Min^*9ZDank Drizzlecut^*,UShortcut1^,-APilo^3-/35,55.28,5^5&<2,54.75,12 >>Tak^"/}s^#"- up behi^#'E^##,^03I^"!q^'#k^(".^+"42^32?7,50.70^4DA72.90,49.79^4DA77.11,48^!L:0 ^(KLthe nearby^**;Ambush^"0+^=CNs|r that can patrol on^"J\oad^NC,^*)iAmbusher
.unitscan ^2CC^-#q^%".2^B3E81.23,42.66^4DA83.01,40.31^"8j^!%Ua^"O:carred Crag^!Km^!#frough^!#Mtunnel^C5k337^"Echarge^#50Self^'5#Increases movespeed^!4p3^%4j,^!#6ing 40-100^*GC on hit. Onl^"5O^!-lat ran^(G8Scarred Crag^!Km^*)5^4(k83.89,39.19^,*5Hammerfoo^!.O^%<>19^,=ELost^%(l^#)K^!'; Hammerfoo^#)6^1!c37,37.02^52=9.67,36.17
>>Click^%%*pDwarven Corpse|r^%#Pground^#5kMAKE SURE You have a free inventory slot.^!(-Mangeclaw|r will not come^"YGi^!@H do not ^##S^"+kxt que^!4l^#W:EMEMBER You're ki^!TE|c#eMangeclaw|r bac^4#m^%28^"#J^)2*^)#9^&#S7^(#HA^"#''s Reveng^#>o^/"E8.41,37.80,6^5([^(#}^&6QMangeclaw^6Z1Mangy^!MB^+Yehim a^#VZway ov^"SQ^-#h^O*`^'6/17^%6"Mangeclaw^N#/3.892^!#k88^:*z^&&C7,1^)&9^/%c^;!Q^#+FT^!-g^-5=Barleybre^08c^+.I^2%)^(.n^!.=Run^#&b^/-t^,/QT^!-g^-5=Barleybre^08c79.61,49.94,2^3%*1.1^"2M6,2^3%*1.60,50.01,2^5%*59,49.18,2^%<`^:.6en route^0!44.26,48.93,20 >>D^"1H^%5Y Skip. ^)bWdrop^"-[^#3Nly^:1a^"!JLoch Modan,19.01,61.^!'l$#K42zone Loch Modan^#<+vel^0%; to Loch Modan^;1a^,mjgelfuss^"`+Tr^#L>^!!u^(7fElder Black^%_ko^!azeForest Lurk^"d{n^#7CBunker ^!"*you (r^)'h^De)^!0>^%ey^-!Us|r^%06ir^#%m402^"%c|c#lBe^#h!|r]^#&0^!0>^%ey^*!:s|r^%06ir^#%m44^#%d|c#lSpider Ichor|r]^"&0fCobbleflint|r|c#w,^"bE^!"|gaw|r,^&EUWallba^!gZw^!SPassist you^)Y03173,3,418,1
.disablecheckbox^'Y.3174,3,418,1
.disablecheckbox^""P^-!U^""P^*!:^*,\Cobblefli^&Ch^('"22.071,73.127^,-fCobblefli^"je^#1n22^)w#In Defense^%sgKing's Lands^&2p^(AL^*!v^""%op^"iY^7A(^)!b3.27,75.65,12^&/7^)!b3.62,75.42,12^&/7^)!b3.12,73.93^"F0 ^'Wp^"'v. Go^%C9top floo^+"'^'({^/!h3.233,73.67^/ou^#(y^(!,26^)7\^!qtrogg Threa^'<#Cap^!-m^'({step << ski^8YL^)!b1.49,68.1^*0(^)!b0.86,6^!bD^(/9^+,y50^!}'^#79Go^"7/^&-z^"6b^+"C^/!58.84,61.48^/!632.19,46.95^"78|c#wJumping Logout^!3c ^!g+^!%Drazie^*\'^'/YThelsama^!Q;isOn^!Q~ 267^7aJsub^!0&14^!'u^%/no Thelsam^63#32.93,49.5^*`"^(!/34.49,47.44^)\n^(!/37.05^!|~^*`"^(!/37.39,45^,_\^(!/37.12,42.7^-BbKadrell^%-/fKadrell^#th^"H`s alo^#v1ma^"=ulsamar^!HO^*H<6^()uRat Catching^&*%133^)H/^)-5Stormpike's Task^2->^#!U^<gB^)"23^#e69^-U4Thorgru^!gtfp^(!0>> Ge^"1~^'!/flight path
.fly^(MI>> Fl^!4W^&MH^&)VThorgrum Borrelson^##t^!%7^'MH^*%.^&MH^)%g416^D);^&MH,43^!eZ9.5^#:f^""8^&MH,38^!,?1.43^)(3^&MH,33.70,76.24,1^%&[^&%+ward^!%D^),?sp^!E,^0-@^2!M^##>^'?~^#!5Pos^!}@^"n"character until it looks li^"Yky're floa^!JI^#L:edg^&3Imetal railing.^%,@skip ^*@#^++_416
]=])
TS.Guide:Add([=[

#classic
#tbc
<< Gnome Mage
#name 1-10 ADV Dun Morogh Gnome Mage AoE
#version 2
#group ADV AoE Alliance Mage
#defaultfor Gnome Mage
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
.destroy 6948 >> Delete^!"s|T134414^!%THearthstone] from^"%wbags^!&9it's no longer needed^"%2.goto Dun Morogh,29.927,71.201
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |c#fSten Stoutarm|r
.accept 179 >> Accept Dwarven Outfitters
.target Sten Stoutarm^"%2.goto 1426,29.529,73.286,0
.goto 1426,28.117,75.088,0
.goto 1426,28.557,72.487,0
.goto 1426,29.529,73.286,60,0
.goto 1426,29.054,74.608,60,0
.goto 1426,28.558,75.781,60,0
.goto 1426,28.117,75.088,60,0
.goto 1426,27.562,74.33^0!a7.793,73.123^3""^&"h^!!=>>Kill |c#eRagged Young Wolves|r. Loot them^%*2ir |c#lTough Wolf Meat|r
.^%'{ 179,1
.mob Ragged Young Wolf^#(%^#-_0
#sticky
#label^%'m^-&U30.08^!&?563^_&7^!'l Pridedrift|r
>>Vendor Trash
>>|c#bBuy 15|r^!'G279^"'?Refreshing Spring Water] |c#b^!',him|r
>>|c#wGrind extra |c#eRagged Young Wolves|r i^!,c don't^"*senough money|r
.collect 159,15^&#t^-#>
.xp >6,1^+%l2$%(%D^""/Make sur^".3save 10c^!&Zlater^8!<^-#>
.xp >6,1^#%lxprate <1.^o,/ and^!#CBalir Frosthamm^""}turnin^!,-3 >> Turn in^20~^#15233^(1+Coldridge Valley Mail Delivery^&173114^(1+Glyphic Memorandum^&"g+^+0`^<2K^'160^(1+A New Threat^22L71^!24^'"h+^,!0er^+"A>1.09$"42Lturnin^!,-3 >> Turn in^20~^#15233^(1+Coldridge Valley Mail Delivery^P&d^06S^(?H^))0^+9fEnterAnvilmar^,3b096,72.545^,3B6.620,73.54^-5h5.722,72.261^,3B4.878,72.329^,3B4.100,73.749^,3B4.920^!4q9^-5I1.813,72.584^+3B19.578,72.0^.6)0.627,70.415^,3#ockjaw Troggs^'(1eBurly Rockjaw Troggs^,2/0^%1|+Rockjaw Trogg^*2-0,2^"1z+Burly Rockjaw Trogg
.isOnQues^!%P^>3M26.73^"#K52
>>Ope^"AW|c#p^%!=Footlocker|r o^#AWround^#8Qit^&As^!?+939:0|t|c#l[Spell Notes: CALE ENCI]^&06NOTE: Y^2Cvtrain^#1e^AC> |c#w^!A0^#C{can only^!Caa^#1e373^"C;Comprehensio^!/Em^#1<win^/DCing^!D/|r^'EQ^'/f203751,1,77667,1
.train 401760^#/2 << ^!EL^)3Htrain 401760 ^"03Us^!?1^#1e4939:0|t|c#l[Spell Notes: CALE ENCI]|^!8=wto^"?y^#1e^AC>
.use^##-
.itemcoun^'#.^.-J^"=W^+,|#optional^1I-^+?Q792,68.804,12^.?U642,68.375,12 >>^",} ^&,v^>(98.709,66.366^_03Marryk Nurribit|r inside^&/=^%.*^%/+^/-w^'"b^%.2^!#"^(.&^"!wResearch^'"b^%/<^!#"^)//^"!wResearch^'"b^#"J145^!C4T^!"H|T135932^!!AArcane Inte^!#2]^&-d^,#a^6)`^#'A^"(-Equi^-KtObservations
.equip 10,711 >>^!(SEquip^(),2961^!!@Tattered Cloth^#(.^#'w71^G)q#requires^#(.Equi^-KtObservations
.e^#(41^%)7^%(5your^%=y961^!!@Tattered Cloth^#(.] with^J(E^0)n^)'L^4'+Ta^'CG^2&d^!&-xit^'&#.subzoneskip 77^2;D^+"/^#3B$&T8Z^"'E^)!~^)+S2.60^!<|43^`E(^!", Keeneye^(A3^#@T^%.~^D@E18^)@QThe Boar Hunte^'V423^)?w^=@E^#."^!", Keeneye^%"9oo^+UG2.27^#'Y^-&;0.924,70.393^,%@2.662,69^!Qq^-&935^!%H59^-&v2.27^#'Y9,^.'Q1.209^"&}6,^.'Q0.880^!!j70,^.'Q0.924,70.393,^.'Q1.330,69^!&z^.'Q2.035,69.231,^.'Q2.662,69^!Qq^.'Q4.317,68.02^0"y4.754^!!Z57^/!3^#,g1.19^0!4^*#d^!!2^(+#Small Crag^!&w^,*D83^%*3Small Crag^!&w^5`O$"((q^#',^%'_^.&{^9&/^!)3^1-v5.07^!Z:71^`H*Grelin Whitebeard^*'q^*66^F'T^!4u^(-6Troll Cave^&#H^.!{^6k9^(&z^!N}mane Troll Whelp^-&\2^%&I^!N}mane Troll Whelp^5&26.73,79.72,30 >>^">7the cave^*/_82^5&27.30,80.85,2^'a`^+=n29,79.85,2^'a`^+NS34,79.09,3^'a`^+=n29,79.85,2^'a`^)&&7.30,80.85,2^'a`^+=n29,79.85,2^'a`^+NS34,79.09,3^'a`^+=n29,79.85,2^'a`^)&&$"6"S^A'*^#BZ^'%`^"=)Clear a path to just befor^"mOFrozen Lake roo^!TE^+&_,10^P&M^(!C5^3!7^("S4^3!75.78,78.31,4^3!77.12,78.68,4^3!75.95,80.39,4^3!75.78,78.31^A'* en route bac^;/"^+%E--^!!O^2!F (x14)^=%4 << sk^.CQ^"w~|c#wI^)dtknow how to logout skip, watch this video^"yu|^"2/ << skip
>>^</&^&bDNori^-fO|c#wBe Awa^!%dat "Scalding Mornbrew^&.1" h^!zE5-minute ti^"b-^1dO^!dg3 inventory slots^%Q+se ^".`s/^".&^!,b^&0m2,^*.T^--l^%8v1^!tY^(-tStolen Journal^2!t076^"5d3,-1^'e-^/3S^&b636^)>m^7#S^0!64.9^!uj96,-1^'e-^,%!^"*v^>%L$"y"}076^"5d3^'e-^43S^:2+^4(z^?-39.67,79.68,^(I+^%1bCave. Run thr^!p[the^"1t^!_Cleared (without figh^!\Kif possible) toward^!!&^)1W^"25|r^)7N218^4"D30.48,80.1^!VLc#w^!-G^#a_^3.D^!28 front o^!,<^!%n^&.LGrik'ni^"!'Cold^&zphi^"zd|c#l^."V's^%#/^)*jcareful as ^!2-sts^#N>584^![%[^!,~ Shock^"\h(Range Instant: Deals 10^"-! damage^!+'slows movespeed by 50%^!%=8 seconds)^*-_218^%8JGrik'ni^"!'Col^""E^4,bRybrad^%<&L^!1wSkip1^3(J^!(~5^3(K76,69.66^"=\|c#wPositio^#dVcharacter until it looks lik^!7Uy're floa^!'<^#g6edge of^"8'liff abov^.7U, then^)1z^&3v^%SY^4&h^[1@^&@S^"*>^)*b^-*-^%*F^*?nSenir's^,V6$"w.(^3(i^&`)^)(I^.(P^4f49,69.04^7@263,68.43^".V^,fP^+%s,3364^"!'^%HE^"(W^1=066,67.74^,%_^"(Y^!(~bank|r
.vendor >> Vendor Trash^&!@^"(Y^!(~bank^,%t,3364^"!'^+%\Durnan Furcut^!~I^&%9^.e-^'dp^#"1^&cM^8"!^'"95^(".Bring B^!&)he Mug^2=177^!ew7^'!@Durn^)#"^Hjf^#d)e^!#~^"ho^"->lass spells (^-hZ,^"/wbolt)^3!L^'kn^&!.^-h>.is^!#IAvail^!sG42^%[`^'cc^)bU^2-q^!P%25^,#6Balir^"/wham^"<7^'}S0^+}GA New Threat^&!/Balir^"/whamme^!&6^!#IC^(\:^1b_sticky^&[WroggEn^%%j^%b,858,76.48^,lm30.727,76.8^.V:9.280,75.50^!&mwaypoint^&b-^(!|^"H_^,!28.946,77.153^#H`^,!29.716,77.60^%Ha^+!2^+!b^"H_^+!232.814,75.221^#H`^+!231.138,74.048^#H`^+!230^"Tv4.479^#H`^,!2^*!B^!H_^(8IALL^3e9you se^!5e^"up$"Gdy^"0KJ^,#~^70~^%(l^%#D^B([^'4M^=4@^*)d^&3f^,)E^)!-$"N+:^&3f^&)E^#"6^*6-^+"'Mountaineer Thalo^(k6fHands Springsprocke^*7!^"6B^&/K^264^#/'420^N6@33.484,71.84^(4AMountaineer Thalos^(Bu^!}c^&5+upplies to Tannok^2"/85^!jH4^'!k^1#E^1'Q^4viStockingJ
.abando^!&=^!!>bando^,&,^4D|4.32,70.95,^!qO^/".5.65,65.79,1^"(Oravel^&F4^'bcPass^+uy80^!*1^)6T6^%%G^*9yStockingJ^0"/6.51,62.94^"G>^(Cs^)f~^#CPthe^#CGT133970:0|t|c#l[Chunks of^"dmMeat]^'#Pl^&fP Ribs^4C!they^!Bd^%y.337^!BOCharge^#B?Self^'H*Increase^)G[for 3^%GA, dealing 25-70 melee^%Gmon hit. Onl^"!D^!7hat range^#G9^!8h 769,4,317,1
.co^!8h 2886,6,384^%0'^=lG37.97,61.87^4Ln39.89,59.^!n4 >>^!!'Deal 51%+^%Gmto nearby^!"jJuvenile Snow Leopard^)y)Young Black Be^!"\^#D0pu^"JCm to^%JAfIronforge ^((U|r to k^#JDm more efficiently|r^"/ZJuvenile Snow Leop^!A1mob Young Black Bea^'jVIronforge ^((U^A#i^!`c^.%`43.44,55.64^4dg44.14,52.64^4dg46.021,51.676,^!/L^%+C^"QI^!q<harek^#_u^/%a46.021,51.676^,0qThare^!C-^%/U0^).;Tool^"VWSteelgrill^'p[harek^"!sston^+pD^8*F49.426,48.41^")yt^"PC^0#L^'bC^!(+m^&V~to^!'M^-%1get credit)^!(g^*2cellowfiz|^'{2317^).:^#*E Jetsteam^<"!Pilot B^%"!^1H3Stonegear|r,^%"(din|r,^&6@Loslo^'d-^:#4^@){i^"fJpulled any ^M"e^'!s^!8)^(\NGrizzled Den^'3M^"!(Stoneg^!!4^0#U622,48.612^&5~^#%Q^&NU^9%B+Beldin^*%:^-#U50.45,49.09^&!t5541^(!gAmmo^!%>Rumbleshot^7H}^-#U50.084^"#E0^'3MLosl^!!ydg^!yV^,Ie31^#yF^;{=^)5U^&0CLarge^'2%$#s5K^#=:^H2E^!(>Large^>2%5^!o#^!+t^4-"50.37,53.^&D~^0#h18,50.9^5!b45.37,49.5^#I"^13d69,52^8!>5.18,54.3^%Ik^.!45.16,57.8^%J2^z!~18,50.9^5!b45.37,49.5^#I"^13d69,52^8!>5.18,54.3^%Ik^.!45.16,57.8^%J2^z!~18,50.9^5!b45.37^k#e^)-7^12i^%,{Ice Claw^%2\^-,_thei^"k!Thi^#2` Fu^D2~^%,{Ice Claw^)2\^'<_^32Gs|r^N1z^A+e5853^!+9Ice Claw^#+.M^!*>^,ilan add^!g)al 4^**@^/)o^#MA^/4.mob Ice Claw^"4"^#6Zoop
.line^*!|1.70^!6G6,51.08,52.42,51.43,53.^!W&.06^!)-6^!'{6,50.8^!6A12^!(F0,48.21,46.93,45.^!V_.04,44.07,52.50^%'[5.59,42.78,56.86,44.45,59.33,46.31^!CH5,46.26,59.49,48.08,59.0^!5340,58.97,48.30,56.86^"52,54.7^!4)61^!'12,51.43,53.2^0_&51.70^!6G6^4uv51.08,52.4^5uw51.43,53.21^4uv50.06^!)-6^4uv49.56,50.8^5uw48.12^!(F0^4uv48.21,46.93^4uv45.^!V_.0^#GZ^1?1^'&|^9-|^"&j^3!9^)&d^5!9^'&S^5Dy^'&F^5Dy^'&:^5"&^'&.^5"n^'&!^5"&^'%q^5"n^'%e^5"n^&%V^D#Z$%n9<disablecheckbox^Z=j^-JV^6I@^&oy^!H{^&`!^/Hl^&Ej^!zn^#CBEvershine^;HB$,j0d.xp 5+269^!QvGrind to 2690+/2800xp^9>U^,.n^+O2InnLS1
+|c#wUnequip^#~Uurren^&?e148^!16Staff]^1O8^%kFcast 1459 >> Rebuff^"?b932^!16^-~@]
.cast 16^!-FRebuff^#?b4^"?W^!o. Armor]^7[o83,52.3^-[HRagna^!oj^%-O84^(-EBeer Basted^'1o^&-1Ragnar Thunderbrew^H_Z6^!D)1.99,1^3!m7^!Cb2.08,12 >>Go insid^#ZC^/!i7.21^!,J19^-w1^"&+^)tS160,^+tE^0qT^%b`^!&*^+v1xp >6,1$"2"H#sticky^%b?^5qH47.21^!,J195,^"99^*cF^!&*^)tS160,^+tE^0qT^%b`^!&*^*v1^4!8^'!S^-u;agis|r upstairs
.traine^!W?Train^#&flass spells (Fireball R2, Fire Blast)^&"gMagis Sparkmantl^H_WGolorn^2"a3^!5852^/:Dm|r
.home >> Set^"!jHearth^!hN^!#0^')Y Distillery^'l6nnkeeper Belm^:_V^'|i^7%;3^!5852^/:Dm^%=lbBuy a^%=H80^!>H[Rhapsody Malt^!=2bfrom him^+;s84,2^'l6nnkeeper Belm
.itemcoun^%;U
.money <0.005^/|q^5%;^@*b^%:(^"*3^%#@^N*&^%&6C^(#K^u%~20^&%#15^'Q|old Milk^1#b^"Aw1179,20,312,1^6#>^'"n58^v&!15^&%#15^'Q|old Milk^1#b^"Aw11^!}9,312,1^6#>^'"n457^u%~10^&%#15^'Q|old ^A#2^G%|33^%%J^"1S^#93^n"2^\#L^G"i20^v"9^'&b794^"*jefreshing Spring Water^8#.5^)&!^')w^!"o<^A"c1$"%%K^\#N^'*[^S"b$"%*-^\#N^'(H^S"b^&'y^w'`^\#N^&&*^S"b^#,% << ski^-;/SenirO^2#446,52.60,-^0OC47.13,54.91,35 ^"Y7Jump up on top of the barrels on the wall behi^"YO^#"d. Logout Skip to Kharanos|^%Fe^+>y^6:|6.7^!n(72,-1^,"s^":|^28A56^#WlSkinning Knif^"W`^2!~7005,1^,,O^":|^"=@beard^*.@SenirO^26W726,53.826,-1^,"sSeni^)6%42^*}JSenir's Observation^'5MSenir White^)"\^/F)^'*B^#%N+E^!L;the^:#\
.use^!#%^)(W^"##^"(WStat 16,QUALITY,<7^"(WStat 16,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<2.^.*I^#%N^4ZA42.57,54.80,41.8^!NI51,42^!&{2.68,42^!'>1.96,41.91^#Me42^!'>1.96,42^!&{2.68,42.57,54.8^3QI57,54.80^5ES1.8^!NI51^5ES2^!&{2.68^5ES2^!'>1.96^5ES1.91^#Me^4EQ^?!i^A"0^+"w^.zAWendigo^)hJWendigo^:yhWendigo Mane^Eg658^#Q{^"POBreath^*uyCas^&ud6-10^")a^%uB^!gLhave i^#f@d^&v449^(PUResistance]^*e93,1^)T)Wendigo^"SnWendigo^5I/4^!"/6.^!M@Ope^",@|c#pAmmo Crate|r^%,Bground^#h,it^"g~c#lRumbleshot's Ammo^&g5This has a 5^#f(^!eN time^*IU5541^3S)Ammo^0"V0.60,62.24,45^@n_Juvenile Snow Leopards|r en route
>>^%&E^/nS^+&;^Bm=^.nQ$"dln^4jl^."T0.682,65.130,^!.NTravel towar^"2*He^%Gz^0jQJuvenile^*&J^"Z&7-1000^!2L^.Q.^&Ld$">'O$#!%J^}"#^*&J^"Z&7-1000^!2L^"LuTurnedI^!Ma^HYz^-'*^/!3^K"sxp <^&!m^);O^7'A^&"o^,:w^'"J^#:\5541^):P^!/,for ^'.Y
.vendo^!\;Vendor Trash^&:0^""J ^'.Y^G[BTundraOne^/!437.98,61.90,5^23H35.11,56.78^"&}^.!335.62^!jC3,5^23H36^#Au^%ku^"&/Deal 51%+^%#Tto nearby^;&W^%&[^-nvs|r, then pull^"8>to^%21fIronforge Mountaineer|r to kill^"8>more efficiently^!1W^&,l^,~;^)!-^*+k^%,1^78D^F1h^,~;^)!-$#-1;xp ^!}:^&o5Level 7^&,2^&f'^!#J|r before tal^!})to him^'L2^1'C^I/6^E3a^3.,$%}*+$#@%V$"b*l^06L^#uZ^82E4^!G%1.6^-l'^%*?^'{T^!u{^%{D^"*? MacGrann's Stolen St^)36^"*? MacGrann^6(v^!~2Kite an^!"p^!bmlaw^!&-^!%Kwar^!DMc#fRejold^'B:ry to ^#{Qthe quest^&*7^#@*^!bmlaw^!&-|r d^#tIget quest credit^FEt53^'hqlaw^*K2^&)3^"J|an additional 4^*(Q)^&!JMake sur^!'Yd^0,|ge^(!S^!&[^*!w^"#A^,s#^#"P^%)tfMarleth^)qk18^)9mEvershine^(%79^(%+A Favo^"EsEvershine^(%75^)%+he Perfect Stout^&#[+^""Q Barley^"p~^.%m0.19,45.73^(%7^!UD^#%'Bitter Rivals^0%o0.186,45.53^'Vb+Marleth Barley^!p~^3IP30.45,46.01^0|,Keeg^*`Nu^!aW10^!11^Lns^5?>^;paKeeg Gibn^.d:10^*p150
.isOn^!,1 319^S!WKeeg^*`Nu^!aW5^!11^Lns^5?>^:n?Keeg Gibn^.d:5^*mo25
.isOn^!,1 319^1*7CaveLS^0!Q3^!Wf7.5^6426.85,45.48^"!C^(6t^*,<^!7t|c#eElder^*5q,^&5d^5L,^%7`Cav^(?u^!.lElder^+5q^%UC^4?VFocu^%h%^"/Ie^,8@^664^*,<^,5N^k-o,^&5dElder^+5q$"d>_19^%_\+^+22^(!,19,2^"28+^,"}^)!-19,3^"28+^+82^'!+^"Bimob +^,"}^G@q$"w(`$%}&#$")*%^5@(^4yH^4HG8.00,42.77,3^!7HGo insid^"<k^!&(^01+^'yH^"?i^6(!8.32,43.36^<wf^!7H|c#wPerform a^*vWinsid^"<kcav^"&1eleport bac^!32^(vF^B3p^*sd^5sP^#7Q28^!Ac^#7C^!h&mane Hold^JqiRhapsody^1~y6.9^!EP9^!:h^1_Z7.19,52.02,^!E(^&&%^5"W7^#M052^,"2^"}q^'93^&8y00^!)iRhapsody Malt^"8Wan^%nG2800^!)iThunder Al^2|(^(/'2^'8.2686^!{d1^(7vInnkeeper Belm^)7a2886,6^:.`^"%LRhapsody^3~y^"M/52^,"2^"}q^0|Q2800^!)iThunder Al^8|(2686^!{d1^(7vInnkeeper Belm^)7a^!#G<6^Hf6^"3j2.40,8^4'K72^!T)3,8^"')Downstairs^Hf67.65^!y:^-)/Jarven|r downstairs^'Eb0^*ETDistracting Jarven^&!DJarven ^#!{^8B_47.72,52.7^!3<eep mousing ove^![k^!swGuarded ^(!{ Barrel|r downstairs. Wa^#sL^%s{Guarded ^(!{ Barrel^"QAbecome Unguarded
>>Click^&s|Unguarded ^(!{ Barrel^*Ed^!*Y^%EN^,CH^&Ia^!ie^#.cReturn to ^#Hm^b,z^\Gm^;Fo^-(;^(CE50^b,z^[E%^:D(^-(;^'CE125^7#w^(-4^2':^?-Z6.83,52.36^"k4Exi^"FeInn^)5[287^75J^%!/^-S(a^,oo384^*(4eer Basted^'F8^&"`Ra^!nq^)*{^%08C^(1.^H,Z6.65,47.42^"bw^!Vs^<bj^!9'Tracker Wolve^&>vWinter Wolve^*>[^0b&. P^oaf^3=T^!9'Tracker Wolves|r hav^&#I15^".y^%;9d Aggro Ran^&;P^"!3^!@3 is i^&!<by about 8 yards^!@.mob^"b5^(!ff^"?(^'#Lf^"?(^-#3^<bu^4'W2.91,45.17,2^3yH2^!<v5.27,4^!WORun^!*Ohe ramp^%wv^%L[^':JSeer^.;W^#)1#requires SeerRam^2%o^#E,^%L[^(:Jeadhunt^!"Mpatrol^."), as he patrols between a^""C sta^!B>r^!8&c#e^':JSeer^5CT^-[y2222^!!BShoo^"7dw(^!!-d Cas^&HE8-15^(bt^'<~287^%Eo^1#'^*;oShimmerB^2%s07^#K/^!+0^1%q11,44.63^"+1^/%q1.67,43.53^"+1^/%q1^!%U4.37,2^3.81.48,45.01,3^3.81.08,44.86,3^3.81.14^!\g4^"+1^1~434,42.84^"+1^/C#9.67,39.87,2^3KI9.94,37.70,2^3.81.84^!o:3^)K#^.!|^7vbSh^!&{wee^"k!Ope^!OZ^!:J^#&}weed Baskets|r^#O\ ground^9!=^!&{wee^(k!his has a 5^#Lb^!(B time^D(a6048^!(2Lightning Bo^#CN^2("15-30 Natur^)hj^)K#5^/'IS^&,7^+*?IB^#On^AsS^/Mf^H}U^2S`^,qY^"'G^-K4^G1_^"a17.2^5+c3^"B21.8^#,L^(0%tw^!8m^1T`^-Vy^!M`(if^!&)'re up)^C.U^sT<85^_S@^#Q5^3!e^",|^##G^1~&85,53.71,50 >>Travel^)1*^/OB2^;qkAfter loo^!Buit, remembe^!50jump-^!?9his attack^!p.avoi^"1#Daze^!)v^#!K^%-8tree lo^!|Vtemporarily evade^#AO^4m88.51,53.93^#&PIf^!'5Old Ic^"Qa|r^"9J^&&m, kite him^%7-^!T`o^!&a^!&i, th^(4~wa^!9;ve it^(G2hi^!;J^!u"lose, then^!!I^"TCdow^!-6n go^)"L^!TBo^!&a^!&i^'-c|c#p^(z6Meat Lock^!5S^1-7^#G.|c#lMacg^#z2Dried Meat^'4N^=,T^)#V^!A6mob Old Ic^)Qa^S{0^&Ep2,^!K5^%D9^"!6 ^(#QStolen St^!qJ^#>7^"!6 ^%#Q^5!k^"7~9.7^#Bj^.!e29^!HK3.8^5-g28.91,50.05^4-f28^!Bl5^!6#^2-d28^!fj1.75^5-f1.30,39.17^5-f^"7~9.7^#Bj^.!e29^!HK3.8^5-g28.91,50.05^4-f28^!Bl5^!6#^2-d28^!fj1.75^5-f1.30,39.17^nfZ^buSR^(.l^!,ba^!*{^+!g|r ^"*>^-!1^&cZthe questgiver if possibl^58L$#Pk-3^c1G$"6omdisablecheckbox^37G^8dk$'I.9$'q.?^5{W^-a~ejold^'I+f^#h7^*;H5^,;:he Perfect Stout^&hZ413^(hL^#K| Stout^(;F9^);8A Favo^"4SEvershine^'hZ^!bg^/hIBellowfiz^0)-0.189,45.725^(;F^*;9^/hA^/),0.186^!O93^'dCRejold Barley^8kU3^"G-6.01^,;aKeeg^|gS^#SK^#:gKeeg Gibn^Cl.^N"O^ek.^+!/Keeg Gibn^Cj%$&N3/^\W'$"9Si^a0z^'V6^@UsExplor^0P525.12,49.54,3^2gq24.94,50.61,12 >>E^!h}^&T'^!'Tthe north^!LP^4&m24.29,50.80^5!v3.31,51^"o+^&!*^1cGs|r in^!LO^%K/$"!j[^.'3^#Q*^"k<^!%y^8k|^"!0^WiY^7#Z3.01^!wW4,8^2!y2.90^!wW9^#'4C^"')ly WALK^"QHon^#:%nook below (do NOT fall^!QH). Walk^%'+ly^&QH nook until you^"Qfredit^1'6^#Q*^,!Lideskinn^!PUbelow^%kDmay be ^!%Jto^#UI you^%PPnook if he's^"YY to ^("=Get ready to^)'Z4414^!'HHearthstone]^,&&^"_5 << ski^7_0^'@f^"}P Logout Skip soon!^%[J^+*cSenir2
.hs >> Hearth to Kharanos^7~o38,52.52^,4<Belm^*4)a^&3k0^"w'Rhapsody Ma^#gZ^,3E^(+/2^'uInnkeeper Belm^7~o5^"#c8^,4<Magis|r upstairs
.trainer^!7grain your class spells (^!!ybolt r2, Polymorph)^&3#Magis Sparkmantl^!_D^-LP1^#@Z^2&'^,&Wo s^'~.397^!#\|c#l[Chunks of^"33Meat]^"whw^%)Cfor leveling^##h3971^"2Vooking^"-8to 50 la^!,.^5"k6.83,52^".J^*@Oagnar^)@+84^)=aBeer Basted^'33^'<~agnar Thunder^'<f^%ut^#%t^."d6.726^!5O2^-\P^!%u^(@+^!'%^)=a^((qold^&>_29^!=b^#>KThe Reports^&!?^!%u Whit^)\}^1jD^!_G145^!?&Rebuff^"Jt93^"3;Arcane Inte^!?(]^%!068 >> Rebuff^#Jt4^"Jk^!": Armor]^1FO^&D2^(F5Stoneg^!L2^'%620^+"H^2D<^#!c+Pilot^9D349.426,48.410^(Ce^!EB^)EjGrizzled Den^0#29.622,48.61^')}+Pilo^!EUnege^8pD^!'CDeal 51%+^%7Nto nearby^!.nWi^!5MWolve^!L}^!g-pu^"gv^!gQ^#.qfIronforge Mountain^"w, that CAN b^*2H^#.&roa^!isk^#o9m^!?b efficiently^&3UIf^!3~don't se^"9g^9!w,^!2a this step|^#wN^'"Bf^'/p^1!q^1#(Rudra^%*6Dir^0v~59.84^!;w6^4:Y61.36,47.07,40 >>Go^%n0dirt path^G-n^!"o#requires Dir^#"lKit^"4eVagash|r^#5Fo^",TfRu^#j+mob Vagash^**;Rudra^/#d63.08,49.85^-+Cu^#j+^%JG1^!*~^#(mProtec^!pLthe Herd^'*Wudra Amberstill^41a62.57,46.14^2%S2.78,54.6^5@P62.82,55.73^)@-^%#%^#E7hi^&E-^!E!Fang of^#"[^&'h^6#.^&'K^'"9^)&L|r south^%:cranch. Make sure^#'[^-)V^"6!^/ZH^!o8he^"o5id Hills e^"=% xp^!,K^%)#^.Yt|^!3%^%'J^'"9^)&L|^!YEconvenient^,Tn^&Ba^)"Z^Q"?^&+'4,^*0p^N(D^4>OGhilm$"O9)^14'^.!c6.3^!G@92,5^3',7.72,53.66,30,0^(*+^%"{^-a~^=.l|r (m^&%(to^!IG^-#u^'@y^2DG^0E6^k`O^%/n^+c_^"%_sticky^%/Y^"'6^/#~8.40,54.45,0,0^,(Y^!'6^!(C^!@c255^!`@^"@d^2&,^&'oCook^#'7^4(~8.43,54.46^3Hg68.53^!-G4^-Z&azan^*Bf15^\[W5,43^!~|^%Wgazan Mogosh^)WT39^5WE68.43,54.46^3Hg68.53^!-G4^-Z&azan^*Bf10^`[W^C#A26^5bW^n"Z^\%*^E#C13^#"u^'6[^"&=^,GAehr^->hbrow^(5&43^)gG^!ggublic Servant^'<PSenator Meh^!g5nehallow^2"I67,55.97^'gS3^!>A^&@~ose Bl^"BzTroggs!^0"I9.084,56.330^'<PForeman^"<Abro^%HA^*1ZBonesnappers^)9!Rockjaw Skullthump^!?<^#/<D^!?dgo out o^!?kr wa^!QH^&@4^*5C^#%Pmob Rockjaw Skullthump^3>O^31K70.7^!!C23,30^.[L^*;cBonesnappers^/!\70.9^!9K31^49D70^!IQ3^7d,71^#[Z48^49D72.55,51.5^59E72.62^!O'^*Z;Rockjaw Bonesnapp^ZYy15^"Q5Knockdown^34WStuns^!882^%ec^+dy433^-&H^(!q^4->^+%[,0
#loop
.line^,(M93,57.29,70.57,58.61,69.68,59.37,68.36,59.57,69.16,57.51,69.93,57.29^2(T93,57.29^"6Z^1#V57,58.61^"6Z^1(S68,59.37^"6Z^1)D36,59.57^"6Z^1(S16,57.51^"6Z^1(S93,57.29^"6Z^@'O^M&V^+9SFras^1=;8.8^"/)6^09!Fr^!(.
.vendo^!Z_Vendor Trash^&..Frast Dokn^%!*^,TY^'0=^'{~^!0L^&@7^#.u^'Nu^2.d^7.,^>.L^"@4^#0*^*{U^,/s^:/=^>/c^"!'^&0nFras^1=;9.33,55.4^-T[Dank^)8e75^+8T6248^!'}Min^*88Dank D^"Ngcut^#!(^#\'hortcut1^,1y^!U*^2*p35,55.28,^2oa70.52,54.75^"o=Tak^".Nshortcut up behi^#&2^#!u^"!'^*1v^!U*^("VShortcut1^&\)hortcut^0[y70.97,50.70^4Bt7^!j=49.79^4Bt77^!vV8^!Ju0 ^(J+^!gg^'T?^%(7Ambush^#SN^ESocan^#S=^*S2^MA[^*(<Ambusher
.unitscan^:PQ^.&'2^B7y81.23,42.66^4#y8^!pb40.31^"7C^!#Ga^"M|carred^'wJ^!"Vrough^!"@tunnel$":zc40-100^Ny=mob Scarred^.wJ^"%n^4'\83.89^!{W9^,)(Hammerfoo^!-,^%:w1^!aj^(;{Lost^%'_^#(>^"\*Hammerfoot^0Up419^42j81^!667.02^56}9.67,36.17
>>Click^%*"pDwarven Corpse|r^%)Iground^#&:MAKE SURE You have a 1 free inventory slo^"P4^!a#^"0u^/Ukyou're go^!Qso k^%W*Mangeclaw|r bac^4"J^%0u^""+^)0f^)!v^&"37^(")A^"!c's Reveng^5|y78.41,37.80,6^5':^("Z^&4yMangeclaw^6W_Mangy^!Kh^+W4him a^#U+way ov^"Py^-"E^O)=^':i17^%:[^&"b^7)#^4(K3.892^!"u8^-vA^4%\7,^!o#^%%>^/#l^6)"^)*;T^!,T^-4-Barley^!pL^<-J^2#2^(-\^!--Run^#%k^/,c^6#W73^!1<7^2,N^2,~s^'8PeElder^'*Fs|r$"U,5,^&"y^*ZZ^,"_^o[Txp 9+54^"YGGrin^!n{5450+/6500xp^1Zb^!(F^,"n^;10^&4t^&&=^)&C^-4b^9&'79.61,49.94,2^5%V1^"7v6,2^5%V60,50.01,2^5*k59,49.18,2^%An^:3\en rout^DG<$"G"K|r^0#j4.^"{093,20 >>D^"=~^%<6 Skip. ^)h|drop^"ms^#"kly^J&z^2;n^J+U$"T"Y^''o99^,'c99^,'N^;86^:-36.278^!>\12^-|g^&&'^*.E^*DhShimme^!Ifu^)8e^)wOStout to Kadrell^&3k^(B.^)"-^45!6.7^"{S^5Vc86^#{236^#"z63^!'P^'"j632^'"[$#-&+^?"NCragB^-3;Cobblefli^&J?Loch Modan,16.45,58.5^*+QLoch Modan,19.59^!v9^#2:$#l@d^'\y^(%121.14,71.62,19.06,75.46,20.91,77.67,21.14,71.6^%N<^(%121.14,71.62,3^'Os^+%106,75.46,3^'Os^(%120.91,77^!D.^'Os^(%121.14,71.62,3^!Osxp 1^+(uLevel 10^)5jBlack^(5oForest Lurk^/Je^2&"Rugelfuss^"v(Tr^#e;^!#n^(L{^"5dBlack^%uho^!wveForest Lurk^"|"n^#LWBunker ^!%nyou (r^)/u^Du*^!?s^%uz^"5dBlack^&7O^#?iir^#)n402^")d|c#lBe^#~u|r]^1!S^*"S^*!.^#)n44^#)e|c#lSpider Ichor|r]^"!Sf^(+_|r|c#w,^"y<ravelgaw|r^&=YfWallba^!~Ow^!kGassist you^)p'3173,3,418,1
.disablecheckbox^'p%3174,3,418,1
.disablecheckbox^M%4^#+|^9+\22.071,73.127^,15^(+_^(Kb22^)0AIn Defense of^!!GKing's Lands^20%^)+_^;jM^)%o3.27,75.65,12^2+{3.62^!,I2,12^2+{3.12,73.93^"_E ^'oo^"):. Go^%ZNtop floo^+#G^'*>^/!33.233,73.675^,"j^&*>^)"L6^)M1The^"d. Threa^'Q9Cap^!;y^'*>step << ski^D!H1.49,68.1^51520.86,6^!yC^7130,62.5^#0nGo^"Fg^&)C^";!^!!L << ski^%5\^),[8.84,61.48^/!432.19,46.95^"0m|c#wJumping Logout^!Ap ^!~-^!&vrazie^*t)^"65 to Thelsama^!jTisOn^!Wt 414^);_^+!O9^!L-5^*v%^)!O4.49,47.44^);9^)!O7.05,46^!c.^2"j37.39,45^,u`^)!O7.12,42.7^-Y|^#<*^%.Sf^#<*|^!/Ww^"azs along^!"4ma^"TJlsamar^!ak^*<v4 >>^&<c^.<2^&<H6^(%NRat Catching^&%\133^)YO^)(dStormpike's Task^2(m^%<*^(;\^)!O7.18,47.13,1^6&;2,47.8^-qgBrock^&4JHe^!gvbe^%'\or out^&'Ybuilding^(+U6387 >>^#"-Honor Student^'.fBrock^"n2see^&0>^/!?3^#|89^-mLThorgru^!~vfp^(#B>> Ge^"3D^'#Aflight path^&#16387^(#%Honor Students^&">6391 >>^%"Q^!'Wo^'fe^&!eThorgrum Borrelson^G.A33^#|89^-mLThorgru^!~vfly^(fe>> Fl^!6!^&fd^&!eThorgrum Borr^("W.zone^+!VT^!8+^,!D^'--6391^<"Q^&!@,55.81,38.35^)[!^&!@,51.83,29.77,1^'=e^&!@,4^!el28.23^"37^!/0^(-O^%&l^#"9^&!@,51^!C!6.30,^!=7T^!8+ towar^"7zGolnir^%pa^""8^&!@,51^!C!6.3^-'OGolni^)wA^##4^%#T^0#&^'&`8^'#0Gryth Thurden^>yBGolnir Bouldertoe^)-/291^<"Q^&!@,^.%u^-!1^.&_>>Exi^"*z^7%O5^#2274^6%+ryth^6#h5.50,47.74^-#Aryth^*#,^!"M^%"v^,"A^%!v^*"@^E!I55.07,51.36^3&P49.11,56^,l!^'!+46^!|=0.5^*5M^'!+44.12,50.37^)5L^'!+39.55,57.49^5%+Bar^!j=^2#e39.55,57.4^-0wBar^!j=^%%i2^*)qThe Repor^(2(Senato^!TBin Redston^#nD^A(;4.4^!8I0^#`M^0"a08^!"t0^4"g0.84,44.59^4"B5.30,3^!NE^2"A27.60,11.0^4"h27.17,8.58^5!~Di^'~L^-!T27.17,8.5^-jfDi^!~L.traine^!)#Train your class spells (Frost Armor r2, Frost Nova, Polymorph, Conjure Water r1 & r2)
>>Total Cost: 15s
>>^)p) may want money^!DhH^#SDPotions (3s each), Bronze Tube (8s each^#k*l^!Nh5 food (20c per 5)^&'PDink^9BDIFHS^"Ma^)c9^)?S^#y!Candles after setting^!"P^&JT14^!JHHearth^!'6]^6'1^F1O1^!Af51.45^5#bFire^#\I^)D%IFHS^.#;1^!Af51.4^-CIFire^%\Ihom^!3ESe^!I>r Hearth^!'6^34*Innkeeper Fire^&[3^,@O^'#41^"*02.80^#3U^'bO^(EZ^!&.op^%LH^%&&^#&-^!Yk.^%&:skip ^*bS^-Di6
]=])
TS.Guide:Add([=[

#classic
#tbc
<< Alliance Mage
#name 10-12 ADV Darkshore 1 Mage AoE
#version 2
#group ADV AoE Alliance Mage
#defaultfor Human Mage/Gnome Mage
#next 12-14 ADV Loch Modan Mage AoE
]=], [=[
step
#completewith DeathlessSkip
.goto Ironforge,15.16,85.70,20,0
.goto Dun Morogh,59.84,49.56
.zone Dun Morogh >> Exit Ironforge
step
#completewith next
.goto Dun Morogh,53.48,37.50,30,0
.goto Dun Morogh,54.04,38.60,30,0
.goto Dun Morogh,59.43,42.85,150 >> Travel to the skip spot. Hug the left side of the mountain en route
step
#label DeathlessSkip
.goto Dun Morogh,60.18,43.01,12,0
.goto Dun Morogh,60.42,43.75,12,0
.goto Dun Morogh,60.71,44.18,4,0
.goto Dun Morogh,60.95,44.16,6,0
.goto Dun Morogh,61.45,41.68,1^2%F61.76,41.50^4!i1^!&z1.63^4!i2.01,41.30,8^4!B79,39.71,15^5!B8,36^!%)^3".1.46,32.76,15^4!B38,28.92^4%H60.91,22.82^4%H60.51,16.20,5^4!g52,15.81,5^5"-4^#'B15^5"O1,14.35,8^4!g64,13.89^7!D0,13.27,1^2%F61.52,12.58,8,0
>>|c#wD^"*h^&)y^),`-> Wetlands^!*c|r^#!)Eat to full after each fall if you don't feel confident|r^3"65,1^"%>0 >>Carefully drop down^+*?side
.isQuestAvailable 983^"*)^1"580,10.33^5!O0.61,9.73^(":Wetlands,18.79,72.53^)%~Wetlands,18.70,70.97^)%~Wetlands,18.50,69.39^)%~Wetlands,17.62,68.35^)"`Wetlands,17.00,67^!'z^'%|Wetlands,15.96,67.1^*&!Wetlands,15.07,66.41^)--Wetland^!!A31,65.47^0!4^!!A10,63.72^"!U^Z'{Be c^"&4 of |c#eSludginn|r (rare) before^"&y^'&*oward^!&!coast (if he's up)^&'CBe c^"&4^%08|c#eBluegill Raiders|r^%0`west when^!&yr^!'(^!0Zea^&'CAvoid^!&!|c#eYoung^%!)s Crocolisks|r when crossin^"0Gsea. Wait for them to patrol away^&&\^#!(s,12.69^!*o7,15^+0jMenethil Harbor
.mob Young^%!)s Crocolisk
.mob Bluegill Raider
.unitscan Sludginn^9+b^68&^'"D^!+059^"+/^0'c0.63^!5B0,10 >>Go in^!63the Inn^)+H^'"D0^!)a0.20
>>Jump on^#%'Chandelier^!&%stairs
>>Talk to |c#fSamor|r throug^"#iwall^##\NOTE: To do this, bind "Interact ^!7zTarget" under Gameplay -> Controls i^"+vOptions menu^&#`I^"%DBoat has just arrived,^"6Lthis step|r
.vendor 1457 >> |c#bBuy|r |T134831:0|t[Healing Potions] |c#bfrom him^!%jthey're^#%a.target Samor Festivus
.money <0.0^*1@^&&:9.49,59.69^-%Yhellei|r
.fp^-(s >> Get^!"u^,(q flight path^'!Dhellei Brondir^1'[DarkshoreBoa^.'B7.89,56.22^T#!+|c#wCook an^%"-3970:0|t|c#l[Chunks of Boar Meat]|r |c#wyou have ^!!bout^!&S(there's a campfire^#&V^!!Gitemcount 769,1^2&F7.89,56.22^,%YDewin^7%C^Y"w3^u)0^!"" Shimmerdawn^0(&^4&7^&AZ^9&(6.09,58.45^23S4.50,57.02^"8!^&.u^&1h^&&)^!!V^6-S#requires^,&*^!%"Start spam casting^##q2794^!(vConjure Water r2^!(awto conjure as much water as possible|^%&>^#AW^%&(^-"L4.25,57.21^%D?^%&(^!.zak^",Hbo^"8}^&&)^+Aa^%!7^#&>^*#pWizbang^%<e^%!7,35.73,45.23,60 ^%1sf^"(T^!!@^%6_'re closes^!!=^!5_^(!3^/#[^#&>^*#pWizbang^"#CKite 2-3^!63Pygmy Tide Crawl^%6q^!%3|c#fWizba^!#-(Remembe^!6muse^##+5848^!"}Frost Nova]|c#w) Kill^"5J^&6_accep^",tques^!>;mob Pygmy Tide Crawle^%"7^/#[^#&>^6Ii^%!7,36.77,44.28,0^!9(^))(Laird^%/qbBuy up to 20^&*j18^!"}Longjaw Mud Snapper^,'G^(-~>> V^"-yTrash
.collect 4592,20,983,1^:9\^`"t2,44.52^*PT^)"=84^#L1^)Bb^*"=1,43.8^#E|^!8Dup^"7H^%&btop floo^&D2^)"=98^!Kk4,8^.+8^*%D^*((^6'V6.98^!Kk4^,"%^&%@
.^##I983 >>A^"#HBuzzbox 827^&,|^#%@ Cranktoggl^7Oj>>^%#`^8%jyou kited. Loo^!*Am^%ADi^!63l^#!: Legs|r
.^%!j ^#'I^:*2^@&i7.44,43.1^5&97^!-8^!L%^3&77.39,40.13^">E^/#cThundris^&#Fsticky^'-}lmondBags^/#07^!QF0.5^-)"Dalmond^('{4182^(3j^!/H^(6c63^"/sSmall Brown Pouche^#(-as^!!0need/can^)2{almond^)2[500^1'D54^*I'^'#(7.39,40.13^,"oThundris^)"V54^()Gashal'Aran^'!+58^')GTool^!<Cthe Highborne^&"C^%!5 Windweaver
.skill cooking,10^%;B^5!C an^"%TAlanndari^""G^%!)54^()Gashal'Aran^'!+58^')GTool^!<Cthe Highborne^&"C+^%!5 Windweave^0+*^(!N^%!*2178^')GEasy Strider Livi^1*27.6^!!K66^&"C+Alanndarian Nightsong
.skill cooking,<10^%;B^)-(^'%,^C''8^!YD39^4&/8.58,42.6^*Qd^(!,9.05,43.23^4!89.37,43.49,12^3+derenth^(+E^2"#^,&Uerenth^*&@Tharnariu^*&)8^(%wHow Big a Threat?^(%0erenthi^0+!9.37,43.49^(#N1^(#BPlagued Land^0+!8^!1{3.41^)%0arnariun Treetend^%--^.!2^'5.$"m4}^(G|^!!E<20^G3T6.2^!8i89,5^2'y^!cy45.78,5^2'y5.86,47.35,5^2'y5.74,48^!d<^48;25,49.90,5^"7v^!4~^64t$"@4L8.23,52.84,75^&YDU^&=K4335^!"9^'#L's Hope^"B'on a^!4uRabid Thistle Bear|r. I^"Fja 50-yard range^1Vbas^!EP^!BO^%C?91^"68Rabi^#5~w(Instant Melee: Reduces ALL health regen by 50%^!#}10 Minutes^!K;^&#Z2118,1
.use 7586^(Z/^/!q^4*-8^!%U3.59
>>Ru^*_yFurbolg Camp^'a8not attemp^"g*^!Pmth^!"G^!_8ackwood^!1<talker^,#`4^+Mb^*"n63,56.34,6^4.U80,58.29,6^4.U38^!iP5,6^5.U^!b-39$"L"P$"v(D40.3^!aU7^.;-ysha^*8m^(B0The Fal^!eiAmeth^#8K^%Y*entinel Tysha Moonblad^2AWRelics^"J[^"dvpul^!S0|c#eLady Moongazer^'f`if s^#f(|^)bTLady Moongaz^3*YF^"T<^&+pCursed^'8#^(2teWrithing^'8#^0+Q|c#l^&8" Relics^&(9^&"(Wai^!#3^*!tonly ^(Ygi^!O,r ^#ij^'+,5^!&`mob ^-!|^"0i^/!\^4&22.65,63.15
>>Click |c#p^3%<|r o^"dVground^#(7This^%(M second^!'{ time^++053,2^4&23^!%v8.70
>>Click |c#pThe Lay^+%4|r o^"dVground^#(7This^%(M second^!'{ time^++053^&;j^"Co^!"/^P&,turnin^#%JTurn in^`%=^""_^#*o^."P1.76,57.96^38[43.11,57.5^49#43.82^#0`^28Z43.58,59.9^49j^"@662.92^38[42^!0>3.4^48\41.21,61.64^38[41.76,57.96^\)N$"L(B^06n^/WyVile Sprit^!"c^(EwAsterio^!zt^~`,^'!+^5,l4.17^!>;^-n;Asterio^"N@^%(n4^!c=^#(a^3Jg^!vb^1Jn^#(>Asterio^#t)^+!P^"JgF^"!>^+4J^!0Hicill^!id^#03may be^"0#^"#'He^!){s^#436197^"Nphadow Bolt^#3zRanged Cast: Deals 55-70 Shadow damag^"jO^'/zicilli^#t)#loop
.li^)cI^!Y87,36.5^!BH47,38.11,44.02^!;p5,45.01,39.62,45.61^!<Y^!E@18,37.5^!E@86^!\t6,46.91,37^!!*5^!!06.0^!!(^%!;^1&F^&!;35^1+*^(!135^1+*4.02^!;p5,35^1+*5.01,39.62,35^1+*5.61^!<Y1,35^1+*5.18,37.51,35^1+*^!E!36.96,35^1+*6.91,37.11,35^1+*5^!!06.01,35^1+*^(!=3^"B/^&)|^,()^&*Cild Grell^:CeGrell Earrin^!C:^4:N^1"5^(@A6016^!)fPoison^#)S^!?t ^#?}^%)@3^#), every 3^#6/s^"?I^%60s)^3"!^)@B621^"AZCrazed^#)SSelf ^#?}: Increases attack speed by 20% at <20%^#?a^+?:955^%/9^),f^".}^&!t^f,Y^!+F^;+h6^J+E^0#&50^!"G0,4^4#*93^!a?8,4^4#*94,38.04^6!:43^!+Z6^4!:6.67^!ZZ9^4!:7.36^!\n3^4!:7.77,37.2^5!`^!gY36.76^6!:^c!g94,38.04^6!:43^!+Z6^4!:6.67^!ZZ9^4!:7.36^!\n3^4!:7.77,37.2^5!`^!gY36.7^*6mDeth'ryll Saty^4Ok^!(GAncient^!:,stone Seal^DLM2222^#5Soo^85C15-25^)4y^(+-6^%*~^,!e$'H4W.xp 11+1100 >> Grind to 1100+/8800xp^D1|^#Fn^%=Q^`1O^!0D^;0f7^K>5^6t01^.!C^(sa^0~v^/sC^.d,^-q5^.c_352^7p\40^>p>^&0u^!zY^%GY^Oo>^7nK^2#t^&qT^,&O^+t{^#!m^#s1^%!`^2s"^%%G^3q@^'i;5469,5^8q,^Mn0^%!m^!mO^&&(^0mC^&mY^)D,^0mC^#%m4761^(%c^1!5^Mm1^#!m^#lQ^&&(^,lC^&lZ38^(%cCleansing^%!OInfected^/"I^Ls%^,+3Gwennyth^/!36^#2S^!gA^)%`Gwennyth^(`c352^(tOWashed A^!!(^&"fGwennyth Bly'Leggon^%Sm^.!2^!eg45.5^-q3Cayla^"(ufp Auberdine^!-he^"K`Auberdine fl^!fbpat^')}Caylais^!5'feath^/(%Gwennyth^-IYone^0"P$#"nY^&EqYoung Reef^(!,^st"^!3fYoung Reef^,s2^=#b^!T`^";>Save^%m,T13388^"iCMurloc Ey^%i9you loot ^!wc^%G4Greymist Coastrunn^!!& and^#m(Greymist Raid^!!&^'w=730,3,3^&UJGreymist Coastrunne^#S!Greymist Rai^'(#^0#b^#3L^5#=38,50.88
>>^%;q^!;`Beached Sea Creatur^8is nearby^!!;Greymis^.#{hav^%%a230^"Um^%Jzd Move^!Jg]^NeH352^7sK^')z$"y(8^1-P4,46.26^*f"Buzzbox 827^*1Q^)cwBuzzbox 827^&,y1001^',jBuzzbox 41^5sI6.7^!-<07,12^3(_^@-=^#"m^#2z^%"`^,2j^%6a68^("=^e2j7^!EF2^-1wLaird^%(ZbBuy up to 40^%+j91^"baLongjaw Mud Snapper^"+Lb^!+<him^)*U4592,40,4681,^'4ALaird^7#O8^!C55^4!a^".w3^"l0^*1serelle^"9T^%7.6^(t#For Love Eternal^'1*erellean Whiteclaw^1`.Gwen^*H6^%!P^!6ksh^"*Y^&{INOT go out of^&df^%+Ks^+,y100^!%#^!K{^.!V^6ij^.#C2.91,42.24,1^1F`32.41^#m~2^!<wRun along^!.8dock^%i-^%.nSea Turtle Remains|^5*F1^!516.33
>>Swim underwater^-.wSea Turtle Remain^++1^#%'^5#m1^!,E7^54c5.80^!GV^55J6^!P&8.63^64b13,50.13^64b58,53^74e5.23,53.81^65(22,55.37^6"%70,57.0^5;t$#7#;22,55.37^6"%70,57.09^%L<78^"&H^&L,7825^+K|^N8q^'?g^2*m7^!.a8^d.Y^"#Z^)AI^M36 << ski^3vhEquip^".,new creps (Equip^"+'T13253^#poandco^!unBoots])
.use 15398^)JV1539^!<9itemStat 8,LEVEL,<1^7Mv04^!Q'3^#.C===PAY ATTENTION===^&.E^#!S^"<gfShaussiy^&.EIf this is^".,fir^#9# doing a Hearth^"[CBatch, watch^!+'guide^!."it below^&.EOpen^!+'"Set Hearth^![C" menu, then^)Z{441^"=UHearth^![C]
.hs >>^!=BHearth^"[CBATCH^"=5^'C7to Ironforg^!-v^#'dInnkeeper ^%#f
.zoneskip^'!/^)%a^&!.,27.17,8^/IgDink^!(5raine^!UHTra^%~Tclass spells (Fireball r3, Dampen Magic)
>>Total Cost: 12s
>>^&|iyou^!y0want mone^"3wa^"7h02^"!uBronze Tube] (8s each^"maThelsamar flying (1s 10c)^'U7ink^+'D^"%Y^&!.,27.22,8.58,-^%Q}^&!.,67.83,42.47,-1^&UO517^!*6Logout^!'< o^""Jpillar abov^!0wfDink^!}( che^";sfCogspinner|r^!"ga^"7h02^"!uBronze Tube] i^!4# wish^)&/4371,<1^0\!418^697+^!I`tart spam^!)"ing^%EY79^"!SConjure Water r2^"I5to conjure as much ^!7% as possible before taki^#8+^"N|^#7V << Gnome^.#&5^!lg47.74^-.Gr^+Pp6392^';MReturn to Brock^'-aryth Thurde^*p'^'"|5^!lg47.74^-.Gr^#.3fly^(#~>> Fly to^'#~^'-aryth Thurden
]=])
TS.Guide:Add([=[

#classic
#tbc
<< Alliance Mage
#name 10-12 LAUNCH ADV Darkshore 1 Mage AoE
#version 2
#group ADV AoE Alliance Mage
#defaultfor none
#next 12-14 ADV Loch Modan Mage AoE
]=], [=[
step
#completewith next
+|c#wNOTE: The Launch route contains quests that are VERY difficult to do solo. This is specifically for either heavily crowded servers where you can group up for the harder quests, OR players who have mob taggers|r
step
#completewith next
.goto Dun Morogh,53.48,37.50,30,0
.goto Dun Morogh,54.04,38.60,30,0
.goto Dun Morogh,59.43,42.85,150 >> Travel to the skip spot. Hug the left side of the mountain en route
step
.goto Dun Morogh,60.18,43.01,12,0
.goto Dun Morogh,60.42,43.75,12,0
.go^.!C71,44^!!V^"!'^.!C95,44.16,6^"!'^,!C1.45,41.68,1^2#+61.76,41.50,4^"!'^,!C1.84,41.63,4^"!'^,!C2.01,41.30,8^"!'^,!C1.79,39.71,15^"!'^,!C1^!#Z6^!"i^#!(^,!C1.46,32.76,15^"!'^,!C1.38,28.92^4#-60.91,22.82^4#-60.51,16.20,5^"!'^.!C52,15.81,5^"!'^.!C74,15.16,15^"!'^/!C1,14.35,8^"!'^.!C64,13.89^7';0,13.27^7&v52,12.58^!!:>>|c#wD^")ODeathless^(!0 -> Wetlands^!)J|r
>>|c#wEa^!,lfull after each fall if^!+zdon't feel confident|r^2!665,1^"#>0 >>Carefully drop down^+)*side
.isQuestAvailable 983^7(o80,10.33^5&v0.61,9.73^(!:Wetlands,18.79,72.53^)#~Wetlands,18.70,70.97^)#~Wetlands,18.50,69.39^)#~Wetlands,17.62,68.35^)!`Wetlands,17.00,67^!,o^1!`5.96,67.1^**u^'!25.07,66.41,2^'#.^'!25.31,65.47,2^'#.^'!25.10,63.72^"!b^Z&|Be c^"%5 of |c#eSludginn|r (rare) befo^#1q^(%,oward^!%"coast (if he's up)^&&DBe c^"%5^%/#|c#eBluegill Raid^!1&^%/Hwest when^!%zr^!&)^!/Dea^&&DAvoid^!%"|c#eYoung^'&SCrocolisks|r when crossin^"/3sea. Wait^%1\m to patrol away^&%_^'!22.69^!)p7,15^+/SMenethil Harbor
.mob ^5"G
.mob ^,#<
.unitscan ^%%H^9*d^66n^'!F^!*259^"*1^0&e0.63^!4D0,10 >>Go in^!4}the Inn^)*J^'!F0^!(c0.20
>>Jump on^##)Chandelier^!%'stairs
>>Talk to |c#fSamor|r throug^""kwall^#"`^#9=^!8Uthis, bind "Interact ^!6eTarget" under Gameplay -> Controls i^"*yOptions menu^&"bI^"#FBoat has just arrived,^"59this step|r
.vendor 1457 >> |c#bBuy|r |T134831:0|t[Healing Po^!"=]^!!Cfrom him^!*pthey're^#*g.t^!"l ^!#Y Festivus
.money <0.0^*0O^&%I9.49,59.69^-#jhellei|r
.fp^-(& >> Get^!"(^,(% flight path
.t^!"l Shellei Brondi^2<{DarkshoreBoa^.&Q7.89,56.22^T"1^!?FCook an^%!<3970:0|t|c#l[Chunks of Boar Meat]|r |c#wyou^"=0from out^!%e(there's a campfire^#%h)|r
.itemcount 769,1^2%V7.89,56.22^,#jDewin^7#S^Y)13^u(M^!!@ Shimmerdawn^0'C^4%U
#label^;%G6.09,58.45^22t4.50,57.02^"7?^&.6^&1*^&%F^!#m^6,t#requires^,%G^!#@Start spam casting^##32794^!(7Conjure Water r2^!("wto conjure as much water as possible^&C&label^'%G^-!m4.25,57.21
.zon^)#L>> Tak^"1ebo^">9^'!I^2!V^#%b^*#5Wizbang^%<*^%!H,35.73,45.23,60 ^%17f^"'yboa^'6&'re closes^!>8^!5#^!!D^"!V^/#!^#%b^*#5Wizbang^""gKite 2-3^!5TPygmy Tide Crawl^%66^!#T|c#fWizba^!"M(Remembe^!62use^#"K5848^!"@Frost Nova]|c#w) Kill^"4n^&6#accep^",8^!II|^#3vPygmy Tide Crawle^%!Y^/#!^#%b^6Hu^%!H,36.77,44.28,0^!8H^)(HLaird^%/6bBuy up to 20^&0-1^"#ALongjaw Mud Snapper^,,i^(-F>> V^"-ATrash
.collect 4592,20,983,1^:9(^`"=2,44.52^)+(^*!g84^#KW^)B,^*!f1,43.8^#ED^!7mup^"6q^%&,top floo^&CY^)!f98^!K54,8^.*a^*#m^*'M^6'"6.98^!K54^,!J^&#i
.^#"s983 >>A^""qBuzzbox 827^&,D^##i Cranktoggl^%%}^,+qlmondBags
>>^%*"^8+-you kited. Loo^!)fm^%@ii^!5Ul^#)D Legs|r
.^%!0 ^#&n^9)T^8(f$"m(C^(4v^!&w<20^!!7 <<^!3N^*&JlmondBags^B&17.8^!Pi39^4%[8.58,42.6^*E,^("J9.05,43.23^4%[9.37,43.49,12^2*,Terenthi^&\v^+&%Terenthis|r an^")zTharnariun^*(|4^'(lHow Big a Threat?^&(T+Terenthis^/!39.37,43.49,-1^&(z2118^'(lPlagued Lands^/!38^!+A3.41,-1^&(T+Tharnariun Treetend^#&I^'"u^B"P44,43.1^5+\7^!2[^!QF^3!77.39,40.13^"Cj^/*)Thundri^'\vsticky^'3A^'"_^.!27^!Wk0.5^-.D^#!Y^(*|4182^(?-^!:j^(B&63^";5Small Brown Pouche^#+.as^!-Gneed/ca^!&s^%>8^"!W^)=}500^1*E54^4,D^'"A^,!0^(!|^&&n5^(&dBashal'Aran^'&o5^(%aTool^!Aethe Highborne^&%&^%!| Windweaver
.skill cooking,10^%@d^+!/^'!|^&')Alanndaria^*&s5^(&dBashal'Aran^'&o5^(%aTool^!Aethe Highborne^)%&^"!z Windweave^00H^("A^*+o7^("%Easy Strider Livi^15P7.6^!!)66^*+)^("b Nightsong^-#B<^'#2^-!=4^!6{34.64^'Etyou find a^!3eRabid^!lEtle Bear|r,^(<E4335^!'D^'*y's Hope^#@|hen aggro it^1UWas^!DH^!AG^%<A91^"'ERabi^#'.w(Instant Melee: Reduces ALL health regen by 50%^!3210 Minutes^!D=^&2n2118,1
.use 7586^(Q1Rabid^!lEtle Bea^7jp^/=7Vile Sprite^,<nAsterio^!_2^~BF^(!;^*;ZBash1^/&A4.17,36.2^-PVAsterio^",iurnin^#)? Turn in^4)2^!Y~^1)8^#&~Asterio^#VC^+!d^")1F^"!N^+#h|c#eLicill^!L"^#_.may be u^'_VHe^!#Ss^##M6197^"-:hadow Bolt^##7Ranged Cast: Deals 55-70 Shadow damag^"Lm^&"*Licilli^#VC#loop
.li^)Eg^!=S7,36.5^!7}47,38.1^!mC02^!:Q5,45.01,39.62,45.61^!7#1,45.1^"w,1,45.86^!A-6,46.91,37^!!(^!fS36^!qF^'!;^1&D^&!93^(n3^)!E^&!-3^(n3^)!E02^!:Q5,3^(n3^'!E5.01,39.62,3^(n3^'!E5.61^!7#1,3^(n3^'!E5.1^"w,1,3^(n3^'!E5.86^!A-6,3^(n3^),291,37.11,3^(n3^'!E^!fS36.01,3^(n3^2!E35^!BY^!'5^0(8^#/VeWild Grells|r^7?,Grell Earrin^!>c^40\^1!{^(0A6016^!)KPoison^#);^!/t ^#/}^%))3^#(p every 3 seconds^"/I5 seconds)^3!f^)0B621^"10Crazed^#);Self ^#/}: Increases attack speed by 20% at <20%^#/a^+/:955^%DD^),Z^!,a^'![^426^K,)^"gl^:+L6^J+.^0"j50^!"00,4^4"n93^!;J8^7!A4,38.04^6!A43^!+>6^4!A6.67^!Ez9^4!A7.36^!8t3^4!A7.77,37.2^5!B^!Ac36.76^6!A^E!I8^7!A4,38.04^6!A43^!+>6^4!A6.67^!Ez9^4!A7.36^!8t3^4!A7.77,37.2^5!B^!Ac36.76^)(wDeth'ryll Satyr^3(E^!."Ancient Moonstone Seal^D<I2222^#57oo^85(15-25^)4Z^(*m6^%*a^,!F^.89alF^a*5^!))^;)G^!mk^W)#^(Ha
.xp 10+662^!)LGrind to 6625+/7600xp en route bac^(AL^(JG^3Cc^'H`^.AS^)JG^#)V^#I2^&)H^,I#^&EE3^!!=^##fClean^!|E^#F<Infected^(H/^5NB^1Vk6^!Ze05,12^1M&5.7^!!o7^-K[Cerelle^+G&6^(Z7For Love Eternal^&#PCerellean Whiteclaw^6@A^((P^2Y-^yWi^,L7Gwennyth^1Vk^"9H5^-%ZGwennyth^(G#352^(FsWashed A^!!{^&#PGwennyth Bly'Leggond^#D6^0"?34^!"*^-_ICayla^"O&fp Auberdin^!m0^%yTAuberdine^2y<Caylais^!-lfeath^/he^&"H^,B@one^0Qw6.2^!e+89,5^2T#5^#?:78,5^2T#^!<(47.35,5^2T#^"&G8.20,5^4dZ25,49.90,5^"d7^;#z^&8.Young Reef$"!#e^!"zYoung Reef^5hk^4&=^#+'^!v&av^!t+^%W}88^"M{Murloc Ey^%Moyou loot^"|o^%?OGreymist Coastrunn^&"i^"}"eGreymist Raid^!"G^'d-730,3,3^!Lomob Greymist Coastrunn^%!KGreymist Rai^&-.^'!+^'&=^#2)^5&%38,50.88
>>^%"@^!"-Beached Sea Creature^8?jnearby^!"`Greymist Coastrunn^""ihav^%K9230^"G7^%=Bd Move^!=1]^#3\This^!{.a ^%>;^!3A time^*!y3524^5P"^(%k$#&#*^71E8^!,,3^"1#Run^%T[the Furbolg Camp^#%+Do not attemp^!{Ef^!.p^#)Kc#eBlackwood^![otalker^,!y^6#N40.30,59.7^.a9ysha^*\{^(3pThe Fall of Ameth^+8OSentinel Tysha^!.Tbla^%/|^+)mAnaya^"P(Avoid pulling^"Opady^!.Tgazer^'Ocif she's^"OO^(NFady^!.Tgaz^&!3^*)lRelic^/'#42.45,6^!ZW^*,%Anaya Dawn^"%a^&"Dher^!"7^";uaya's Pendan^!SF^'&B6^!(\^&"a^-![^1"FFall^)!iCursed^'d&^*N@rithing^'d&^0);|c#l^&d%^#"3^&,0^&!fWai^!#6^&d%s|r only i^!;Gy're i^!ZQr way^,@G^&-uCursed^)d&^!J7rithing^(d&^3&32.37,61.82
>>Click^%,Mp^%AfFla^!*W^M*}957^6&62.65,63.15
>>Click |c#p^3%>|r on^!'=ground^N*~953,2^4"O3^!,28^"@I^+"+Lay^p!u953^%"Q^#3;^!'Q^P,D^&EB3 >>^%B>^_+U^"3:^5)H1.76,57.96^38W43.11,57.5^48~43.82,58.2^49g43.58,59.9^49g^"tH62.92^38W42.38,63.4^48Y41.21,61.64^3!7^(#9^\-L$"L,@^##Y^"0c^-!1^(/0$"G/"^2yt45.25,53^!Nc0 >>Go insid^!;Z cave^#&|^"0U|c#e^)jSs|r,^!,5Moonkins|r,^&'#Raging^!*b^"!(^'OL(if possibl^"SVisOn^!{q 958^6\T7^!!v08^2'c^"Y61^"!n^&&\^%@w^#!, Oracle|r^4!f^+>3it^+kC00^"c&Wrath^7T"30-45 N^!>A^%S_,^&c09^"c&^!FUir^#sZ^%Sz^,bh20-30 N^!>A^#S_, ^!sQ44 N^!>A^%bUover 12^&b6,^%@T^!c,8^"acRegrowth^)aT^"SpH^!Sifor about 150^#S_. Rare, but run^"&4^!,hppen^!q!^"!QYou ^!5hoS hi^9%Lbeh^!VYhe rocks^)%~mouth^%TMc^!CL^"+D^+&1^C'=4^!l?^EYO7,^)18^@s[^+OMDalmondBags^/tw37.45,40.50,^"I~^)1WDalmond|r
.vendor >> Vendor Tras^'LbDalmond
.is^!'7Availabl^"BM^4BE7.40^"}D^.UZ^"}o^*1E8^)17^;~5^1}q^,@*^=%269,4^#0`^*&;lanndari^"Y~^&\>7^)!tEasy Strider Living^'%Zlanndarian Nightsong
.itemcount 5469,5
.skill cooking,<10^6HJ9.37^"4W^-"<erent^!'~^'""8^*{4How Big a Threat?^'C_8^)zlHow Big a Threat?^&C_4761^([h^1!D^&!Lerenthis^7[!4,46.26^*9CBuzzbox 827^)"%8^*%tuzzbox 827^&C_1001^'COBuzzbox 41^7HI7^!_007^4bg^B_3^#"%^#\b^%!t^,\P^%#F68^(!P^e\P7^!}q2^-[`Laird^%.AbBuy up to 40^%TP918^!-{Longjaw Mud Snapper^"T6b^!T&him^)S>4592,40,4681,1^&"zLaird^6!:^fbo^%"%^!a{^%!t^aamGwen^*pI^%"O^!*Fsh^"Z7^&Q3NOT go out of^&>!^%T5s^+DF100^!#7^!n;^%"O^!*Fs^'bH^*!.^2;/32.91,42.24,1^1pl32.41^#AB^"kgRun along^!.`do^!k<^&QI|c#lSea Turtle Rema^!9c^4#&1^!`w6.33
>>Swim underwater^-W`Sea Turtle Rema^!9c^(;s^##:^5#%1^!U/7^5`I5.80,45.8^5a46^!sC8.63^6`H13,50.13^6`H58,53^7fS5.23,53.81^6"F22,55.37^6!:70,57.0^5g`$"L"P58,53^7fS5.23,53.81^6"F22,55.37^6!:70,57.09^"qz1+78^,qn7825+/8800xp^UZj^'kP^1!567^!-y8^d-q^"*D^)7e^M3% << ski^2-/+Equip^"-vnew creps (Equip^"*pT13253^"e~Sandcomber Boots])
.use 15398^)8~1539^!J?itemStat 8,LEVEL,<1^7<=04^!?)3^#.1===PAY ATTENTION===^'UY^"!?^"aGfShaussiy^&.3I^#A#is^"-vfir^#Q* doing a Hearth^"~<Batch, watch^"QSuide^!-lit below^&.3Ope^"QT"Set Hearth^!~<" menu^#BO^(}q441^"ivHearth^!~<]
.hs >>^!@>Hearth^"~<BATCH^"iS^'oUto Ironforg^!3Z^#'PInnkeeper ^%#S
.zoneskip Ironforg^*8KIronforge,27.17,8^/w+Dink^!(%raine^!BqTra^%PSclass spells (Fireball r3, Dampen Magic)
>>Total Cost: 12s
>>Reme^!&6you may want mone^"3fa^"7V02^"!dBronze Tube] (8s each)^!LKThelsamar flying (1s 10c)^'B`ink^+'4^"%GIronforge,27.22,8.58,-^%@EIronforge,67.83^!O<7,-1^&Bz517^!*&Logout^!',^%YNpilla^!G@v^!0ffDink|r to che^";cfCogspi^"Nt^"GC^"7V02^"!dBronze Tube] i^!3o wish^)+s4371,<1^0HD41^#K0^1,{^!v~tart spam^!(king^%qy79^"!?Conjure Water r2^"L0to conjure as much ^!6m as^&Qy before taki^#7t^"};^#7B << Gnome^."n55.50,47.74^-.4r^#-}^#?+6392^'>}Return to Brock^'-Jryth Thurde^#It^-"m55.50,47.74^-.4r^#-}fly^(#i>> Fly to^'#i^'-Jryth Thurden
]=])
TS.Guide:Add([=[

#classic
#tbc
<< Alliance Mage
#name 12-14 ADV Loch Modan Mage AoE
#version 2
#group ADV AoE Alliance Mage
#defaultfor Human Mage/Gnome Mage
#next 14-16 ADV Darkshore 2 Mage AoE
]=], [=[
step
#completewith next
+|c#wAs you quest through Loch Modan, save ALL of the |T133970:0|t[|c#lChunks of Boar Meat]|r you loot for later|r
step
.zone Loch Modan >> Travel to Loch Modan
.isOnQuest 6392 << Gnome
step
.goto Loch Modan,22.071,73.127
>>Talk to |c#fCobbleflint|r
.accept 224 >> Accept In Defense of the King's Lands
.target Mountaineer Cobbleflint
step
#completewith next
.goto Loch Modan,23.27,75.65,12,0
.goto Loch Modan,23.62,75.42,12,0
.goto Loch Modan,23.12,73.93,12 >> Enter the Bunker. Go to the top floo^%&F^1"U33,73.675^,%1Rugelfuss^)#s67^(#dThe Trogg Threat^&#7Captain Rugelfuss^1"sRugel2
>>Kill |c#e^%#.^!&ks|r. Loot them^!&Qtheir |c#l^!&jIntestines|r
>>Kill |c#eElder Black Bears|r. Loot them^!&Qtheir |c#lBe^#&h|r
>>Kill |c#eForest Lurkers|r. Loot them^!&Qtheir |c#lSpider Ichor|r
>>|c#wRemember to kite them^%%*^(#.s|r if needed|r
>>|c#wBe careful as |c#e^%#.^!&ks|r cast|r^!'+2337^!'!Charge] |c#w(Self Instant: Increases movespeed^!#:3 seconds, dealing 40-100 melee damage on hit. Only^!!hable at range)|r
.collect 3172,3,418,1
.mob +^*!z
.collect 3173,3,418,1
.mob +^-%B
.collect 3174,3,418,1
.mob +^*#V^5()6.67,56.94^)#eStonespli^!(M^!''s|r and^!"!Stonespli^!(MScout^:#H^"''Stone Teeth^8"8Stonespli^!(MScout^-!k222^!!UShoot^#!IRanged Cast: Deals 14-20 damage)^&"8This is a hyperspawn area. You should not^!)5 to^!'~ from here^"'"^",E 224^&%h^0#}
.^%,G 224,2^#%f^0"T
.^%,G 267^&%h^0#}^#%f^0"T^c1Uturnin^%0gTurn in$#[0V#label^%,;^Y3j^%%)^"3#^%#w^L2s << ski^D#(1.49,68.14,20^2")0.86,64.46,20^1")19.50,62.56,30 >>Go back in^#!ETunnel^!!5 << ski^0%k18.84,61.48^/"'32.19,46.95,30 >>Jumping Logout Skip^"'e^!!Urazier insid^!/J tunn^"7yThelsamar^)7g1339^6#,$(v2)3.57,17.93^"*9^'D;Algaz Statio^*D(^');^/!34.13,18.20^,-{Got^"&\.vendor >>Vendor Trash^&-3Gothor Brum^*D(^');^/!34.764,18.397
^!+BUpstairs^,-{Stormpik^!3y^#-[353^)-OStormpike's Delivery << Human^&-_1339^)-O^)0bStormpike's Task^&?I1338^(?=Stormpike's Orde^'?J30^)?>Filthy Paw^30lStormpik^#Cj^+)1Entrance$(d(|^,)"xi^*5@^"7O Ra^<B}^"6!Rat E^!%8^(?<416^%!=^"7O Rat Vermin^"!;^"7O Rat Kobold^"!;^"7O Rat^%?Bmob^#7P Rat Forager^"!;^"7O Rat Geomancer^"!;^"7O Rat Digg^%!)^#:n^&(p^/6{5.47,18.95,4^+.5the e^#(o^%=DMine^),T307^"!'^#:nG^!!U^.6z5.45,19.94^4;k36.42,20.7^5;l35.24,21.98^4;k35.90^!>9^5;l34.88^!4@1^4!836.1^!!?97^4!836.23,24.8^6!_4.93,24.89^4!8$"N"S34.88^!4@1^4!836.1^!!?97^4!836.23,24.8^6!_4.93,24.89
>>^%'H^!'5Miners'^!"m|r on^!#6ground.^!*oThey share ^!Fmpoint^"-z^/+W^!Y_^*'\^'%Q^,+35824^!0~Quick Flame Ward^)0q^"MDGives 10-^"0> fire immunity) and^#!(5824^!0~Fire Blas^,MT^&0e^"M>20-30 Fir^%0!)^(,}307,1^++1xi^0Dt^.*eExi^""N^8*2oop
.li^*`n,34.38,17.67^!&I4,15.34,37.15,10.53,39.38,10.92,38.46,14.43,39.6^!*a12,39.84^!"\3,37.34,26.82,37.15,24.53,38.85,21.25,37^!&f8.88,34.38,17.67^2"v38,17.67,4^2D-35.44,15.34,4^2D-37.15,10.53^5!C^(#>^4!B^(#2^4!B^(#&^4!B^("v^6!B^&"g^9!B^""U^4!B^("M^6!B^&"?^4!B^-!t^23`^&Ts,^-(B^"2O|r,^-(B^"28s|r,^&V2^/1q^L3G^57S^.2C^-7-15^"[[Thrash^#,h^"<ts 2 extra attacks e^!B}10^%<;^#;N$"/8t$)iMP^&4|$"1OE^&4|^qN'07,^!a-^%LI^MK<^44p1.01^!0@4,32.69,28^!4N^!9J31.55,36.78,33.19^!0l5,32^!3Q8.15,38.16,33^"/P.53,29.87,5^!:T29.58,46.54,29^!ZF^"0D7.09,40^!:69.03,33.44,27.19,29.01,25.77,25.60^!aa4,22.20,31.01^!0@4^0._1.01^!0@4,35^24V^)#E5^7?Y^##45^4@!^'#+5^56y^&"{5^45B^'"n5^24V^("d35^2d2^("U35^2d2^("H35^2d2^("<35^2d2^("035^2d2^("#35^2d2^(!t35^2d2^(!g35^5gl^&!U5^24V^*!.^+43$(O5@.xp <13+5500,1 << Gnom^2a@Boas^+<(angy^&1f^&%6^%?l^h(TGrizzled^+'b^&?m^e'gCliff^'&u^&?m$%i&|^/(D^%!)^F*7^0'6^Q)p^)&*^6)?>^5)%^2IG8,47^!;:^"Gv^)9ZBrock^'%zfJern^&#L^!SCcan be^%vNor out^&vKbuilding^(9C6392 >>^%9/Return to Brock^'(y^%8w+Brock Stonesee^!).^0H[02,47.80^&i1436^(i%Ironband's Excav^#;k^0H[23,47.37^&8y+Jern Hornhelm^O&#^&!@^+%;^*#zHe^G#g^I"(^#!6^*!.^&&#655^*%t.is^!@>TurnedI^"#4^&~k^"p<$#g>N5^3N;^(#\^4!8^(#N^4!8^(#B^4!8^(#6^4!8^(#*^4!8^("{^3!8^)"n^3!8^)"b^3!8^)"S^3!8^)"F^3!8^)":^3!8^)".^3!8^)"!^3!8^)!q^4!8^.!Cxp 13+8675 >> Grind to 8675+/11400xp^&+=^"+Z$*g+.654^++:654^(+)^+D.^)VI^*4?^#*q^/bE^.!J46.14,6^!%i^3!O49.35,67.3^5&'51.91,68.0^5!Q6^!h}66.05,2^*Y*war^":(Aldren|^"YO^(*v^0Ck^.!J6^!h}66.05^,6CAldren^(V}1214 >> |c#bBuy^"pw^#>|491^!>pWise Man's Bel^"o7bfrom him (if it's up^!=F^#4OAvail^!=T298^,*|^+6B^%5=^(:-Magma^!V~^#;H298^(;>^';( Progress Report^'=3Prospector^&;4^0#P5.94,65.62^&?6^#;A^%?&^D=i6^!}'66.66^'=3^"!+ Fellhew^)'A436^.0p^#u<^%;&P^0#P5.94,65.62^6!M^&;J298^(;>^';( Progress Report^&:{Prospector^&;4^/:G436^P'166.07,70^!QY^2%_73.23,70.89^4m877.25,68.20^4!882.11,63.22,1^2Y083.48^"#o^,+;^!#_Daryl^/*z^"%<^4*V83.48^2#oDaryl^)#N57^(#@A Hunter's^%*W^#"uDaryl The Youngling^)%_^/(b^46a79^!&%5.91,76.70,74.44,74.74,69.21,77.03,60.55,76.09,57.94,77.39,55.98,79.63,59.85,79^!&%5.91^/!379^!&%5.91,4^2Y076.70,74.44,4^2Y074.74,69.21,4^2Y0^)#&^3!7^)"v^3!7^)"i^3!7^)"[^3!7^."0^2`buzzards^*vW257^%ME^'NWuzzar^!)U^&%#5^"k.^K)9^z'T^.!2^@&5^#,e25^,j-^M%U^!%!C^%vQ^0%3$*_BO$*Ih7$*wU-780^+U*780^(Tu^/E@
#sticky^%FsKadrell^2'{93,49.51^4H-34.49,47^!B}^3!O7.05^!Sq1^4H-3^!AM45.17^4H-37.12,42.79^,=`Kadrell^%/GfKadrell|^!0@wpatrols along^!Owmain Thelsamar roa^!Jj^%M#16^+=:Rat Catch^!<\^#<v^(/c Kadrell^=>0$"Vpb^YvE^%Cp^"Q*^%!8^9Pz^#LU301^(LJ^"Pd to^!PGforg^3"p^>u"^9Kl$"j"n^&#>^!!&^Ov6301^(LJ^"Pd to^!PGforg^3"p^>u"^-WO^Q%i^:"F^2%1^Pz|^a#/^"./^@L(35.25,47.74,12^2,<5^!,H8.36,12^!%4Go^%#Sthe In^1|L4.828,49.283,1^3b4Vidra^#Jq^2-I828,49.283^,%2Vidra^)zG1^)Y<^'+0Blood Sausages^(*}^*-H^8!D^"%V^!!f Hearthstove^7">76,48^"PC|c#wDo NOT get rid of any of your extra^#AS3970:0|t|c#l[Chunks of^!?6^!Cy]|r
.skill cooking^""a Cook^!AP3970:0|t|c#l[Chunks of^!?6^!Cy]|r into^!AP3974^!AGRoasted^!?6^!Cy] until you^"AQ397^"fGCooking] skill reaches 10^7">76,48^/PCYanni^%&_^!f\as many^#AS3634^!AGSmall Brown Pouches^"f2as you^!B2/ca^'*kDo NOT go below 45 Silve^!d~^#fp>> V^"!+Trash^)1l133^%:(^/+.#requires^&64+|c#wStart spam^!F*^!,#^"GG79^"")Conjure Water r2^"G3to conjure^!";uch water as possible before taki^#73flight^%)7#requires^89n3.94,50.96^,"_Thorgrum|r
.fly^'.Z >> Fly^,._^#'HThorgrum Borrelson^)1l133^3-a^&.Y,74.64,11.7^-"`Stormpike^(+~^#.t^'+j^0.c^/ffStormpike^)1l301^&-`ski^-'PMonty^1"d82,8.69,-^%f/^'"[56^!e'6.86,-^%f/^("[6.41,51.22,30 >>Logout Skip to^!%l^%2,of^!%lDeeprun Tram^))z^'"[67.83,42.47^,"DCogspinn^*()5175 ^();^%)*02^"&cBronze Tub^"M+^'qw^!qks up^!",^"!TGearcutter Cogspinner
.itemcount 4371,<^'!+^*iEMonty^/"d6.41,51.22^"kC^-0&Deeprun Tram^,"DMonty^(.K666^)4hDeepru^"<MRoundup^(<?nty^.y?Us^""(^"0>42^"0e^%BE^!eJFlute] on^"z?c#f^(!?^!T~n^/"'^'hV6661,1^'e@^'!>
.use 1711^"dk^4!q^".AWait ou^!Uy RP|r^()h^%7j^#!M^%(p^0!?^()htimer 13,^0!? RP^()h^'!V^!BT^#!FMe Brother, Nipsy^(!,^!"Yzoneskip^"(>wind City^"&%^#UO^1"* whils^L,w^,!qNipsy|r on^"&Ether ^6,3^(%D^*HI^7#%^#"u^'.(6662^#1L^()V << Human^""a^,"T >> Ente^#.5^'"M^E3U^")I^+"S,59.96,12.21,2^'>s^+"S,5^!pU11.37,2^'>s^+"S,5^!<I7.07,15^2;9Billibub^+:|^+"S,5^!<I7.0^-+SBillibub^)+8519^k+)Billibub^@*,^4#.8.09,16.55^,"iFuren^(51133^*?o^&4G's Orde^'!WFuren Longbeard^!!&^G&&3.34,19.29^9%"1^!T11^!Z8^7#~2.2^!Yo66^8%"49^!\G4.42^8%"47.86,31^!E0^'BQ^,#'49.18,30.29,1^!Cj^/#Naros^:#549.18,30.29^./=^%D%^-"iaro^!ug^%Fw99^(*DHumble Beginning^'EH^!!O Alexston^K&Y47.7^"Vt1^){E^0":2^!928^){E^-":8^!~f9.00^){E^-%C0.72,51.88^){E^/%C57,55.44^){E^0%m8^!}W6,8^8%w8^!~j41,4^8%w59,60.15,6^5#139.17,76.58^%H2|c#wJump up on^#8Storch, then drop dow^!IWget und^),M^'2&ith Shadows on "Fair" or "Low",^!DV^#3+middl^!4*Derek^"4&inosaur's feet (the ^!Ccer part^%4)dirt) just^&Cyhe blue void^#"+walk straight forwar^'!`NOTE: There is a s^!Fqchanc^!4*dying us^"Clis method. You^!P;also w^#(Qthe Mage Tower normally i^!J; wish|^%T3^-"k8.61,79.39^5MHJenne^,M,^-"k8.61,79.3^-_dJenne^)LI18^*:NMirror Lake^)7%raine^!EwTrain^"HFclass spells (Fire Blast r2, Arcane^!su^"l(r2, Arcane Explosion)
>>Total Cost: 27s
>>^&wKyou may want money^!uWPotions (1-3s each)^!\bScro^!!u50c-3s each)^&-s^""s Cann^M-[36.73,82^!+7^60O37.91,81.92^)Y%^/#@10,80.93^7*i37.49,81.3^9)y8.46,80.61^7*i33.65,81^!)P^6+231.12,79.42^8+432.07,81.50^)Y%^-#@2.63,80.62^!*i>>Exi^"=h^'%Y^4#G2.16,7^!pq^4*eChary^;56^#!(9.84
>>^">=^84YChary^!48^#;81307 >>^!:`Bu^%S{485^"U/Lesser Mana^%'O^#SQnd^#:~483^"U/H^#|;^#'N^):aer (i^!-<y're up^!{[^"'Z<0.0120^&&~Charys Yseria^M&g9.32,71^!v`^76E1.06,69^!v8^76E4.02,69.8^9=846.32,66.93^96G2.45,61.7^:6s1.17,63^!dF^78E1.57,65.46^5'|Adai^!O=^'%-09^*[n^-!11.57,65.46^A'0Adai^)O=1316^(&N non-i^%.L^%%s943^"Zo^"-7^,@c^:%@09^'#~Adair Gilro^'Ku^0Qq^:>253,64.6^9<#52.10,61^!)S^9;~36,63^!)S^6;~51.16,68.35^8<"52.05,67^!I>^3'BRoberto^#-U^&#D^:!>^"\w^B@cRoberto^+c/^%Lj62^!e.[Cask of Merlot^+%6|r
.co^"4E1941,1,116^(PKRoberto Pupellyverbos^LDB^%"C3^:=)^!'H65.26,8^2'AKeldric^,+-^;G|46,65.2^-\uKeldric|r through^!&?wall^'%y25^2,K3^!e.^%,0^8+\^=+6^'%d^#". B^!he^2q*Bank^6"b30,68.1^#(+^',P^'"YBank^9"g^!O%72.9^-MbNewto^!K<bankdeposit 769,^!L%730,7207,^"%o711,1478,1712,3012,1180,1181,3013,688^!F4Depos^#4[following items^"jv^!'%ank:
>>^)kA^"k1^+k*
>>^6M(
>>^!M(88^"L~Murloc Eyes]
>>^"St88^!!H^"9!^!YFask]
>>^9&I
>>^2+W
>>^!&I83^"aM^"nhEgg]^'Y8^!%W Bur^!,~^A-W^(%u^4%N2^"8N$"6#W^6!~^&Y7^!%W Bur^!,~^)S'769,1^.S'1^)S'^"%4^A-W^(%u^.%N^%%8^|#\^Q"<^Q%=730^q#`^*+U^T"Y^q)t^@%=^0#d30^w#`^~"\^o(2^h'*^v&6^p#z^c"o^\&:^{(M^u**^>"_^3"9^\!b^'#J^IBS45,64^&Ov^)8gInn^6=361,65.72^*@4T^(ELllis^"7k^#!DInnkeeper Allis^%P~^5=261,65^"}N|c#w===PAY ATTENTION===^&Wj^#7}|r^"D>llis^!7k^"WgOpe^"Z6"Set Hearthstone" menu^#Y+cas^&Ia41^"(u^(!9]
.hs^#@ew^(!9 BATCH ^!@*^'"Kto Auberdine^:"y^'voDarkshore
]=])
TS.Guide:Add([=[

#classic
#tbc
<< Alliance Mage
#name 14-16 ADV Darkshore 2 Mage AoE
#version 2
#group ADV AoE Alliance Mage
#defaultfor Human Mage/Gnome Mage
#next 16-18 ADV Westfall Mage AoE
]=], [=[
step
#completewith DeepO
+|c#wSave any |T132917:0|t[Light Feathers] you get for later|r
step
.goto Darkshore,36.77,44.28
>>Talk to |c#fLaird|r
>>|c#bBuy up to 20|r |T133918:0|t[Longjaw Mud Snappers] |c#bfrom him|r
.collect 4592,20,982,1
.target Laird
.isQuestAvailable 982
step
>>Talk to |c#fBarithras|r and |c#fGlynda|r
.accept 947 >>Accept Cave Mushrooms
.target +Barithras Moonshade
.goto Darkshore,37.32,43.64
.accept 4811 >>Accept The Red Crystal
.goto Darkshore,37.68,43.38
.target +Sentinel Glynda Nal'Shea^"#h#label^#'a^.!b8.11,41.16^,#cGorbold^)#682 >> ^#!{Deep Ocean, Vast Sea^&!CGorbold Steelhand^4&t7.39,40.13^,#cThundris|r
.turnin 4761 >> Turn in Thundris Windweave^'#54762 >> ^(!{Cliffspring River^&!CThundris Windweave^#&u^+'nMistV^/!c5.87,38.18,50,0^1&n28,32.23,50,0^2!c1,30.86,50,0
>>Kill |c#e^&!Z Threshers|r in the water. Loot them^!'#their |c#lTh^"!T Eye^!%\^%#2 1001,1
.mob^'"/^&!W^4&:8.21,28.76
>>^%!;^!!(Silver Dawning Lockbox|r through^#!Gll of^!!Gboat^",.wUse your "Interact ^!#*T^!#S" keybind under^!!B next to^!!Garrow location^%,0wThis has a 5 second cast time^"+@^"#0 ^"+,^)'q^4#%9.58,27.47
>>^%!;^!!(Mist Veil Lockbox|r through^#!Gll of^!!Gboat^",.wUse your "Interact ^!#*T^!#S" keybind under^!!B next to^!!Garrow location^%,0wThis has a 5 ^>#q^#0Q^-#840.44,28.6^5)1^t)_^-#840.44,28.6^5)1^m)_$"L(e^+*)next^(3Cthe^%1l884^!1aMurloc^!'l^!1Dwyou loot ^!1>t^"!Tc#eGreymist Coastrunn^"#-|c#wand|^!"beGreymi^!2F^!#-^4'L1.91,31.48^-)nBeached Sea Creature|r o^"#&ground^E(+^&0p23^(0eBeached Sea Creature^4'L1.96^!%_1
>>Click |c#pBuzzbox 411^(1E100^*17Buzzbox 411^&0s100^)0fBuzzbox 323^1!}SeaTurtle1^/%v3.67,27.81^%.`AoE^!#BForeststrider Fledglings|^8"yStrider Meat^)7,5469,5,2178^%)9^0!~eling^<"o^(*G^!;4talker Runt^(<)e^!;4talk^!'=^7!b^!;4talker Fa^!!g^+)H^!<pmob^";5talker Runt^")7^!;4talk^8(~^(*GRabid Thistle Bea^!'<^"&9Be careful as they^!%}^#(P591^"(FRabi^%(7(Instant Melee: Reduces ALL health regen by 50%^!!T10 Minutes)^*)J2138^%)9Rabid Thistle Bea^%(}^"09^9"Y4.20,20.60,80 >>Travel toward^2&k^"!p|r^0Bf4725^7/&^%.c^8.V^..6^+-UWarrio^!-f^%&~^&-ONett^9-D^'!T^9,{^"!p^c,Q5^4+i^"!p^1%U^"<L^(%;$"Q)(^"<L$"z'@RedC$#A-+^#D;^,'s50.77,25.43
>>Us^')+4865^!(zEmpty Sampling Tube]^*7z^(!q476^!!cuse 12350^1!5RedC^6%k^w%D^1!5RedC$"l#!^#'*edC^//D7^!NV^!A!40^/1e|c#p^,Ou^"15On^!1/^!P(^#!(^*#&Bash$"D-;^5+nBash^<"p^w"6^3/H7^!NV8.63
>>Run^#T0|c#p^,Ou^&))Remember to pull^&0)Raging^!!4kins^!Dmat are leashed togeth^!\%^(,'811^,Kn^!#|^."P2.37,61.82,175^57kpAncient Fla^"42^''-957^67"^."P2.45,60.66^+P)Anaya^!M{^"C1^&#Vher^!#H|c#lAnaya's Pendan^#%n^%I(63^!+unitscan Anaya^!M{^"C1^4"W2.37,61.82^&@F^#!SpAncient Fla^!42^NIQ57^%Kn^."P2.45,60.6^5GG3.25,62.4^#>\^."P2.53,59.00^4GF$")"-^H"-$"9&"^,05^!5<$"`,iR^!5<$#"Bm^dCp^,PA^.B{^*Ow^%.l^"@}ST^1T@10,62.17^.+G^2D[^NAb^*Lb^5@}loop
.line^+_V74,58.10,39.91,58.50,39.23,63.60,39.87,66.31,39.98,70.55,37.40,70.05,3^!4l67.72,38.50,63.73,38.74,58.1^0TA8.74,58.10,45^1TB9.91,58.50,45^1TB9.23,63.60,45^1TB^(#.^3!7^(#!^3!7^("q^3!7^("e^3!7^("V^3!7^-"-$#AB`^"*/^4#m9.26,56.72,40.21,56.23^!!i6,55.22^!!i0,54.38,40.24,53.47^!!D1,53.0^"#%0,54^!la^-!1^(".^5dQ^&!}^3cE^(!q^3cE^(!e^5dQ^&!T^3cE^(!I^3cE^(!e^-m7Blackwood Pathfin^"DA^&-(Blackwood^!ng^&/S^2%O|c#eBlackwood Pathfin^"DA^)%62152^!%&Thrash^##wCharges 2 extra attacks every 10^#+Ts),^&-(Blackwood^!ng^&/S^)%66022^!%&Gust of^!ng^##wmelee-range aoe stun^+#.985^%)n+^1#C^+!/,2^")l+^1".^142Auberdine^=5|^{CU^60b63,51.2^!/[33,50.00^#ih48.4^!/M73,47.6^!(_49,47.65,41.40^!BD3,41.67,49.47,41.45,50.84^#,g51.25^4,y51.25^4%s8.33,50^6:+^"ig48.4^5'#8^!,97.6^7'#49,47.65^4&[^(#Z^3!7^(#L^3!7^(#@^5"!^+"q$"N=s^"/U^'''^0og62,45.59,15^2LhfGwennyth^,Ev8^4s+3^"/*5.07,12^3oj62,45.59^,~:Gwennyth^*~"^"77^&i)^/7)^'}}^"j?^&i)^1j1^(!N^!c2^:!m^!{A ^%"- Bly'Leggond^4o~36.77^!dK8^,"<Laird^%0obBuy^#N?20^%t1918^!.oLongjaw Mud Snapper^"6}b^!?Phim|r
.vendor >> Vendor Tr^!Li^%%j4592,20,47^"DTt^!{A Laird^E#668,44.05^4"a5.74,43.70^,"<Cerellean^("%963 >>^%!>For Love Eternal
.t^!{A Cerellean Whiteclaw^1-=CliffRi
+Equip^'Yo797^"0)ear of Grief]^"Y'5611
.itemcount^!!1,^#!-Stat 17,LEVEL,<16^M'/Allyndia^*&Q15^%63796^"Enelon Juice^)%t^%T0^"%C1205,15^-%6Allyndia
.money <0.150^#`y^G')Allyndia^*&Q1^%&=2796^"Enelon Juice^)%t^%T0^"%C1205,1^.%7Allyndia
.money <0.100^#`y^G')Allyndia^*&Q5^%63796^"Enelon Juice^)%t^%T0^"%C1205,5^-%6^0"w0^&%\^@YU37.45,43.10,2^23#7^!6?2.40,2^23#7.44,41.84,1^/Z;|c#fHollee^5p\37.44,41.84^,":Holle^)I?729 >>^#I+The Absent Minded Prospector^&!*Archaeologist Holle^5-)7.45,40.5^-)~Dalmond^(+\418^!.j^%!{as many^%,563^"C"Small Brown Pouch^#Bubas^!KSneed/c^#)e^"!'Dalmond^("n0500^%"n>0.2^7%\^[#4^-"I^""3Leather Satchel^/1n^6!h^'!<^#7(^%.c^.!27.39,40.13^,#*Thundri^!>)^&3v6^*4lThe^".dspring^%n6^&O<^!/V^%O.The ^'?KCorrupted^&!jThundris^!?Bweav^5_m37.69,40.66^.)<anndari^"!n^#%A2178^'%7Easy ^%7uLiving^&/c2178^(/TEasy ^%7uLiving^((,anndarian Nightso^,=&DeepO^2A11,41.1^-"ZGorbol^!'O^%5T82,^*%7Deep Ocean, Va^!Wha^'9>orbold Steelhand^I-[64^!,e6,1^4Q=61^!aF1,1^4Q=68,43.38,2^/<FGlynda^7"~8,43.3^-/3Glynda^)%E811^(!_^,j#^'#p812^'".As Water Cascades^&!=Sentinel Glynda Nal'Shea^6"~81,43.89^,te374^"8"^"{@Cleansing Bowl]^"M+^/{L^""2^"{1a^!Cw^!IUwell^)40347,1^&3}^&4.4339,1,481^)zl46^#zi4338^"!\^-+Sarnariun|r,^"+Ierenthis|r^"M,then^!#)Elissa|r upstairs^((c3^)(TCleansing of^!!3Infec^!*7^&)03^*1%arnariun's Hop^'?6+Tharnariun Treete^"KT^/'[8^!;q42^(''^*?UHow Big a Threat?^&"L986^(*WA Lost Mas^!{!^#"!+Terenthis^1F=37,43.49^&"L965^+1#Towe^!@(Althalaxx^2W&^!!B13,8^3L>0^!"k55^'!n^&(v^"%Y Starbreez^"68 << Gnome^2g}^+@B2491^!'VWise Man's Belt^#?{4786^)?n4786^*?\6^%?K2^44%47.32,48^"Al^"ew^9v{^=eI^ovc^')u^*,u^0)4^')I^-0WFragments Within^1,5GrainSampl^>Wb$"GoI^.%24.18,36.2^-M"Asterio^*GN57,^)G@Bashal'Aran^'43sterio^%!6^"3iGrainSampl^/N`5^!tV34.98
>>Open^'kq^&6EGrain Store^'P!it^%Oo^!Oe^'6FGrain Samp^(kUAggro^#-<bs protecting it,^*d}8^#.'Frost Nova]|c#w,^"m<^#"ml^'6F^+"9,^"1Yrun away^(CveDen Mo^")0^'t-mobs^")Fspawn^I~e^'2~2,1,4673^%~+^0,D^3'f^t'0^1(+DenM^/#F2.33,35.94^3DG52.39,36.85^3DG51.58,37.52,3^2U2eDen Mo^#)0^2%{51.51,38.22^)'gDen Mo^#)0^5dDDen M^%'@and he^!%He^%o;Cub^.ii4^"1pRavag^"L,w(2^%&f^/gp2139^%#}^!!&^!!F^*1L358,<^%&8^%?Q^1#N^a!e^%'@and he^!%He^%o;Cub^.ii4^"1pRavag^"L,w(2^%&f^%gp^"!>Split Pu^0!S ^!#Vyour^%Do7^%pVough Dynamite]^+oZ9^%#}^!!&^!!F^*1L358^3&9Talisman$"5%|^0&y80,33.51^70bNut^F0?Nut^&.P :3$"'/cNut^1.Pnor^!c7^P-_3^,-'^0*l85,3^!<7^60aFruit^F0?Fruit^)/l^!"6^%6<^(mearrio^!o8^"6!ggro^Q-`1^?3#^0#G51,33.11
.^!!:16072 ^+Fb471^"v!Filled^.FBnea^""Ocampfire to summo^!D-eXabraxx^!Oh^D!Utimer 20,^4Nv RP^'E&7^*-+^&)>^0#G24,33.08^#!VWait ou^"%jRP^'"/|c#eXabraxx^!Oh>>^!"[|c#pXabraxxis' Demon Bag^%!fdrops o^"#&ground^3"_^%)> of^%Nh^"7w^F!U^#(B^%EDmob ^&"h^6-v29,24.53^*C4Buzzbox 323^(=i100^+nvuzzbox 323^&A'100^)@wBuzzbox 525
.is^!j|C^).9^6-v29,24.53^*C4Buzzbox 323^(TP100^)@wBuzzbox 525
.is^!j|TurnedIn^!.2^G'h3.74,31.52,6^26>4.52,29.55,6^26>^!Eo28.25,6^46c54,25.47,6^26>5.21,22.89,6^26>4.65,21.03,6^,si$":.}3.11,18.10^%++^&0V^.uz^G)w^&`827^'Mb^0u{^3!7$##%P^.!2$"{%P$"H<=$"0.k^3&P4.97,24^"[m^)K3Balthu^!'M^'w~^!m`^(_8^1TO^&Tk6^?Ta^#JNBalthule Shadowstrik^5&S5.36,26.49,5^2!@6.36,27.01,5^2!@8.27,25.30,^3!B^H!s^*ESark Strand Fanatic^0'Y|c#lWorn Parch^!Ti^*')96^!W{^!Btark Strand Fanatic^f%16^I#B^(,h^Y"f^%mIapCav^-YzCapCave1^1")0^!@b4^#I'Go insid^":&Cav^'Z+skip
#requires CapCav^-YzCapCave1
+^+VK^#!s Logout Skip so^!;j^F7o5.0^!=T34^2bo55.28,34.00^2bo55.09,34.67^2bo5^!("35.58^!bo^(3cblu^"3WScaber Stalks|r^+<G^N;f9^"hC^6)+45^!Y/3,12^3'y70,36.30,12^3'y89,35.40,12^!5>Stay^%<Gupper level^%fFcave. Drop down i^!fDre's n^!%HlDea^"!<|r^%<Gupper level^)3dorang^"3WDea^-!W^"%>^%nWend^%",top path^)",^S%8^%=g^*)b^3);$"-''^)!;firs^!Bh^.%W^#nVmouth^)", after^!J\ing^&9O^(![^T%8^+(a^1+f^!_S52^."k41^#"{51^"({^!P(Perform a^*'k^(.fcav^!"CisOn^!Cn^!F{^7-Jsubzone 44^"7V^%\c Auberdine
.isOn^!Cn^!F{^6vj3^!~e13^.tHundr^!Hh^&j@^!Fy^)7U^4J7^&0!Thundris Windweav^58G37.45,40.50^,1=Dalmon^!|6vendor 418^!7V|c#bBuy a^%V363^"V)Brown Leather Satchel^!V|b^!b[him^&"lDo NOT go below 30 Silv^#jE^"/|Dalmo^%{D^-!a^)p~^7tG^)sT9,^+wy^5ya^3yD^0{I^"}w^%{,Barithra^)zy^!=uWanted Post^-pB3,2^*!.^0oQ^/u3^-}w^0%(68,43.38^'6~47^)zCave Mushroom^'op948^'6?Onu^'u4Barithras^">Nhad^/k_3^"s+3.64^(DW4^!(=^#6<WANTED: Murkdeep!^1%)22,44.2^4Jy36.77,44.28^,!ZLaird^%"W^!#8up to 40^%#291^"WgLongjaw Mud Snappers^.)k^&Zo4592,40,72^!da^##a^!!c^6"862,45.5^-=>Gwenny^!_{^','^!JN^'CQ^/JA^%#bGwennyth Bly'Leggond^4@t37^!|@4^",D|c#w===PAY ATTENTION===^'/l^"!n|^!>GfShaussiy^&)[^&\j"Set Hearthstone" menu^#`,^(`z44^#e*Hearthstone]
.hs^%.?Hearthstone BATCH^"n\^&-# to^!\Jmwind City^()7Innkeeper Shaussiy
.zoneskip^!\Jmwind City
]=])
TS.Guide:Add([=[

#classic
#tbc
<< Alliance Mage
#name 16-18 ADV Westfall Mage AoE
#version 2
#group ADV AoE Alliance Mage
#defaultfor Human Mage/Gnome Mage
#next 18-20 ADV Darkshore 3 Mage AoE
]=], [=[
step
#completewith JenneaT
+|c#wNOTE: You need 12 stacks of each cloth (|r|T132911:0|t[Wool Cloth]|c#w,|r |T132905:0|t[Silk Cloth]|c#w,|r |T132892:0|t[Mageweave Cloth]|c#w,|r and |T132903:0|t[Runecloth]|c#w) to do the cloth turnins later. You'll get these naturally as you level|r
step << skip
#completewith next
.goto Stormwind City,53.53,64.63,12,0
.goto Stormwind City,52.10,61.42,12,0
.goto Stormwind City,49.36,63.42,12,0
.goto Stormwind City,51.16,68.35,12,0
.goto Stormwind City,52.05,67.96,10 >>Travel toward |c#fRoberto^-#q^=!d
>>Go inside^!%Ybuilding
>>Talk to^)!-|r
>>|c#bBuy a^%&N620^!%vCask of Merlot] |c#bfrom him|r
.collect 1941,1,116,1
.target ^#!( Pupellyverbos^!#o
#sticky
#label Bank2
>>Talk to^!!-Newton|r
.bankdeposit 17056,5354,2592,6889 >> Deposi^!%4 following items int^"%Zbank:
>>^#'47^!%vLight Feather]
>>|T133469^!%vLetter to Delgren]
>>^5'4
>>^"&K3^"&DSmall Egg]
.target Newton Burnside^!#o^4!e7.03,72.97^:%6withdraw 730,7207 >> Withdraw^2#I^!&7your^"#, << Gnome^"#|withdraw 730,16115 >> Withdraw^2#I^!&7your^"#, << Human^%"c884^",<urloc Eyes^&""788^!!s^"-h's Flask] << Gnome^%"!76^"+oOsric's Crate] << Human^;!c#requires^#%<^F*W1.68,59.86,8^8)+83,60.41,4^8)+59,60.15,6^5(`39.17,76.58^"(c^!&jwJump up o^%*1torch, then drop down to^!1.under^'!Q^%,kwWith Shadows on "Fair" or "Low",^!1.in^!&Bmiddle of Derek^!&BDinosaur's feet (the lighter part of^!&Bdirt) just befor^#-4lue void, then walk stra^!)nforward^%,k^#3WThere is a s^!(jchance of dying using this method^!16 can also w^#'wthe Mage Tower norm^!0{if^!0swish|r^4!Y8.61,79.39^5.7^"%@^#-t^/#;^"+?^%3f^3!W8.61,79.39^,'|^"%@|r
.trainer >> Train^",,class spells (Flamestrike)
>>Total Cost: 15s^&*_^"!; Cannon^9.H5.46,65.26^,!JKeldric|r through^!#Hwall
.vendor 125^!-L^#2i^#2`483^"2SLesser Healing Potions^+2> (i^!&2y're up)^!!5^"*ZKeldric Boucher
.money <0.14^#"8^E*,6.69,57.76^94d7.13,57.6^6"[Woo Ping^%":^5.B13,57.6^-!KWoo Ping^&!5 1180^&!*^"2\32^"/4Daggers^'4_^%!V^L#a7.17,58.8^9;|^";.63.75,20^5"~63.14^!&e5,15^5"~66.27,62.12^5"VDungar^(9p^#0\^1",66.27,62.1^-72Dungar^!!M^!=? 6261^!!?urn in Dungar Longdrink
.accept 628^!2LAccept Retur^!-[Lewi^''ADungar Longdrink^5#a^(0b^1",66.27,62.1^-72Dungar|r
.fp^,"( >> G^"=)^-!;f^!23 path^(8ifly Westfall >> Fly to Westfall^/6Y^/#:zoneskip Westfall^'")^%%A^"7"^0'[^#.p^&!:1^4!}5.9^!&84^#4-^3!|5.85,66.00^75D65.22,75.58,40 >>D^)3[^!27edge below^3%O^"7"^6'[Elwynn Forest,3^!AS50.32,40 >>Exit^'!;^>BZ^'/%^&!:1^#!}Elwynn Forest,42.9^!,_62,3^/%dthe Goldshire In^'&S^""*^"&.Goldshire^!.9^3!V3.2^!%525
>>^!:%^&9zChandelier^!#Wstairs^%6(don't have ^!.G, otherwise j^#:#^!1Cthe Chair^,(_Zaldimar^22C^#*-191^!BN^&){port to^#36^f4+^0Ek^,!N4.00^!!;^-.gDobbins^3Df79^"=aSkin of Sweet Rum^9D639^.CtBarkeep Dobbin^"CJ^,Eg^.'A77^!+>0^,"eFarley^*"K45^'"=6^"Cdelon Juice^8!y205,45,64^(!OInnkeeper Farley^(6p45^,*5^"!'^+#"28.98,61.50
>>Use^#";^4CFa^"./waterfall^#=BThis has a 5 second cast time|r
.use 7207
.^%)( 1861,1^"/J^+"dFarmer Furlbrow^%O|c#fVern^!:2^%014^(%?The Forgotten Heirloom^'%L0^3%@Gryan Stoutmantle^&!M+Farmer Furlbrow^#!(^%,j,59.95,19.35^&"#36^(!t^%!) Stew^'"#5^!6H^#!oPoor Old Blanchy^,!0,59.91,19.4^'&J+^!"Y^'!9^90,^!!\
>>Ope^"Dg|c#pS^%Y8Oats|r o^"Dgground. Loo^!%'m for |c#lHandful^!Y5Oat^&)D^?#m^'#=5^;#1Saldean^#"f^!CW|c#fSalma|r^#Q1^&"#^)!uThe Kil^!=QField^'5`^%!@Salde^&5"^%!),56.04,31.23^&6U36^)6G^%!) Stew^&"#38^(!t^3!D22^(!,Goretusk Liver Pi^%+o^)!t42,30.52^'"7^!"p^&"'^?&C^-!{3.5^!!f72,60^!L(AoE |c#eHarvest Watchers^')deHarvest Golems|r^-%Lthei^"%>^!+-^"%1il^')dlHop^'%)Rememb^!T>^#-1582^"-'^(0K^!_O/^"a!611^"-'Arcane Explosion^!,qwAoE now^*#[9,1^',a814,5,103,1^),a74,5,117,1
.mob Harvest Wat^%Bjb Harvest Golem^?6+>>AoE^!%SYoung^&'L^:%@^+'K^(%[l^&'KSnou^#*}^%%uYoung Fleshripp^!%_^7%=Stringy Vulture Meat^)2V723,8,22^%!w+Young^&'L^'"/731,3,38^%!w+Young^&'L^'"/729,3,38^%!w+Young Fleshrippe^%L~^#9H^!.M^(Uw ^)*5^!&A^(/WDanuvin|r^)Uy ^)*5^!&A^-)w^!AU^&)a^)?(^"(N^#.j^%(B^8.Z^(1m^%/B^)AnThe Defias Br^!>#hood^'36^)-PThe People's Militia^(!@^%,p^04G^.-033,47^",v^%H>^"Gh^'!g^*GV^-Fs^',.7.002,47.169^("%^&4j^)-PPatro^"/2^)DK^)7b^,-+47.62^(!@^%,pCaptain ^#"n^(!@^%,pQuartermaster^"GN^+DC^0,598,52.9^-;GGaliaa^!aF^&343^(!,Red L^"cH Bandana^'/'Scout Galia^#,[^.,52.86,53.7^-L?H^"!`^T?)e^!L*^D>DH^"!`^/=s^.!22.86,53.7^-L?H^"!`^+?)0^D>ve^!L*^+>D0^5>5H^"!`^)=s0^3!72.86,53.7^-L?H^"!`^*?)3^E>we^!L*^*>D3^6>6H^"!`^(=s3^"=f^.!2^K"}^Z%H3^H#g3^e#72^Z"I2^H!h2^4!8^J"}2^Z%H2^H#g2^e#71^Z%{1^H%91^e#h1^Z"|1^H":1^e!i^Z%{^H%90^##h^->mayso$"WD3^+"sOil^(@B^~A;^|@1^@?)^@>Y^/>.^*"qCompass^-%p39.45,52.34^?EF^WDf^oB|^:'y^#)Ge^"A?^9"T^1<2^,(/^!!Pmob^%A@Smuggl^%G~^#A?Tra^!#W^!!6^#A?Loot^%G~^#A?Pillag^,Cw^5#>6.24,54.52^%)O|c#pAlexston's Chest^&"Ti^!zU^!"#A Simple^%#?^P(V399^&'|^"CmOil^.#77.39,50.5^#K=^-#65.56,46.87^""y^-#63.64,47.01^""y^-#6^!cJ36.48^""y^=#6$"d"n$"5QC^zNn^1Me+|c#wKeep an eye ou^&#|eOld Murk-Eye|r. Tr^!n`stay close^%kl^!kco^!zO ridge as to not miss^%b)unitscan^!ZIMurk-Eye^21y30.40,57.93^2&Y29.29^!sy6^5&}62,68.40^3&Y1.07,69^!|'^1&V1.40,72.29^"oN ^%-qGnoll Camps^(&7Riverpaw Herbalists|r,^!"JRiverpaw Mongrels|r,^&%vRiverpaw Brute^;3Znoll Paw^"*cI^"mpfi^#%t^+"E,^!iB this ^"!5^'-'0^&1hRiverpaw Herbalist^"#7Riverpaw Mongrel^"#7Riverpaw Brut^#!7^5"{Fi^#%t^-"EKite him^#oB|^!"Kf^#5h^<!O^&W,^";q^/(;02,86.0^-=e^(!G^&Q2^-jsCoastal Menac^'On^%P*^%;t^!!&^/-E92,83.88,7^1&q4.88,85.82,7^3-m38,84.63,7^3-I92,83.88,7^3&q89,82.28,7^1&q0.33,80.75,7^3'|50,78.70,7^3'|06,75.45,7^1'|8.78,72.58,7^1'|7.84,71.33,7^1'|7^!~19.96,7^1'|6.86,66.^4%`26^!!H5.7^3!@$&*&.^4%`26^!!H5.76^(,+^-(g^!+,hi^&+#^">:cal^!.v^+(g^*0-^!HK^J4K^H-L^)\LK^"H;^#4s^!kg^(dL3,^!u_^%atK^"H;^#4s^!kg^(dL4,^!\L^%at^M,p^:if^#>.Knuckledust^+7|^#>.Highwaymen^P?_^"<_Be careful^!4f^*?l Highwaymen|r^!<B^%I1090^!I&Backstab^"k3(deals double damage ^!Hkbehind)^<?+^*#f^*!.^'"9^2'\44.62,80.26^.':imbooz^!(-^%&}17^*3)underbrew^'&!17^+%ounderbrew^&%MGrimbooze Thunderbre^"{q^1%0^,'U48.77,77.7^39751.73,74.6^3?J52.56,72^&?L$#t#y^W(Q52.08,71.94,6^!?#Travel^#;,^"A\nd of^"p4agger Hills
.isOnQues^!k2^1&>Footpads$"gU?AoE1$#/SMreat^({4^"!'^&Vi^K{kGreat^({4^"!'^&Vi^K{>^<VC^31G^#Q&^0*K^%Q;^QS4^@)S^#Q&s^g)% an^!@yT132149^!(nNet^#(aImmobilizes^!!f9^##ss^=(7^1Q&^&Y1^)F@^!*-^-1l6.6^!Pg99^21.48.22,45.2^3QF45.77,39.19^21.46.49^!S:^31O44.54,34.71,15^0,{The Molsen Farm^@,G^!Ng^03o54,34.7^#QF^9P_^-[L^DZlFurlbrow^)JP^+&V$"')q^&%D^""B^|.l^F-B^S,L^),S^.,"^/#w14,26.6^3Qn46.13,26^5Z(48.74,20.79$#'+Y^4)+^#"2S^*UO i^!Ut're^!Zvat least 10/15 on both^7#<^"SZ^0"{^-.B^&%}^1.,+^.g(^'.@^'&y^-.,^'.@2,2^#%g^3-t^B=n^##I^4<V$#,#0^g.B^31P9.33,19^"F!^&l8^%0.'s Wardrob^'MF^(kq^%0.'s Pocke^#0K^P=H^!y@^1o"at^.lY50.50,21.3^3gL51.70,23.1^#+f^f1*^0?d2,15.0^4C{6.93,12.75^1`{Sc^".~^/`;^!_b^G`#^;\}Scou^-\Q^!!d^5#B36,9.5^39)53.80,10.6^39)55.96,8.22^("[Murloc^"PErunn^+*tMurloc Raid^<*UMurloc Eye^*kp730^*2[Murloc^"PErunn^%(CMurloc Raid^,(.^&DH^/"y56^!'`^)"\^#(;^%DH|r^e*N^()a^%DH^=)J^:(i^#DH^+pt^1%s^*#W$"TJ>^##{^(<,^)QwFarmer^&<.^'&OfVerna|r^&Q96^!go^)WQForgotten Heirloom^&Pq+Farmer^&<.^.!29.95,19.35^'Q95^*Y,Poor^!ZQBlanchy^.!29.91,19.41^&Pq+Verna^&<.^3'z9.72,3^#S(^/'260.2^!tv4^)+-^(;n^,:Z$#@;n^WN;^dMD^"!'^C@M52.84^!y(^3?z^(3O^y3?^'3N
.xp 17+1189^!FPGrind to 11890+/17700xp
.is^!F(C^':F^3%S^'3N^:<mve finishe^"TEobjectiv^!e:The People's Militi^!'gxp 17+1280^!FPGrind to 12800+/^%"|^!"\^2..Saldean^#)*th^";_fSalma|r insid^'hq9^+i6The Killing Fields
.vendor >> Vendor Trash^.-)Saldea^.w`56.04,31.23^&,L22^),@^+)p Pi^'hq38^),@^%"O Ste^/,l6.42,30.52^'+dSalma Saldea^#[t>> ^+d#yan^(-lDanuvi^!it^%,J2^--K^-!U^'+dGryan Stoutmantle^00;33,47.52^(hp2^+i6Patrolling^&"P^00;42,47.6^(#\^%n7^#"z^G)t^!#g47.62^-#=^0"z^B!Y^,n>^#"z^3)_3.98^"T~^-j'aliaa^*"s53,^*"e^17}^&"@^!<? Galia^%#D^0Eo+^!)8tart spam^!4eing^%72794^!7'Conjure Water r2^"C5to conjure as much water as possible before taking^!(nflight|^FEw^"6+52.64^,'pThor|r
.fly Stormwind >> Fly to Stormwind^&#dTho^=!hStormwind City,51.68,59.86,8^&1fStormwind City,51.83,60.41,4^&1fStormwind City,51^"Aa.15,6^&1fStormwind City^![47,76.58,12^!E3|c#wJump up onto^!!utorch,^"-Edrop down to get ^!na Stormwind^&;!With Shadows on "Fair" or "Low", get i^";Smidd^"y-Derek^!!uDinosaur's feet (the ^!!ner part^%u{dirt) just^&"'he blue void,^"-Ewalk straigh^!G3ward^&;!NOTE: There is a small chanc^!.[dying us^"(tis method. You can also^"!m^#%.Mage Tower normally^#4{ wish|r^4%i8.61,79.39,10 >>^+b9|c#fJennea^%(e^3%h8.61,79.3^-+LJenne^)?Q1861^+,MMirror Lake
.traine^!2OTrain your class spells (Fireball r4)
>>Total Cost: 18^'*aJennea Cann^8|!^3%h6.73,82.44,1^'7c^-%b7.91,81.92,1^'7c^-%b8.10,80.93^7&`37.49,81.3^9%n8.46,80.61^8!e3.65,81^!+K5^6!:1.12,79.42,15^6!:2.07,81.50^9"02.63,80^!C'^!+EExi^!@[^('T^4!82.16,79.84^5&kCharys^;&I2.16,79.84
>>Ente^!@P building^,%~Chary^!=+^#8Z130^!}3|c#bBuy^#/v4851^!/jLesser Mana Potions^!/Qb^'V+4831^!/jHea^!2=Potions^!/Qb^!koher (i^!)Ay're up^!k(^%2.harys Yseri^80L^5':4^!+|10,2^:&I7,71.36,2^7&I4.53,68.40,2^9&I16^!Ic6,2^9&I31,58.51,2^7&I0.53,55.10,2^6&I2^!=k52.25,2^6&I24.67^!4-0,2^6&I21.41,55^"T:^2%>Argo^;%#21.41,55.80^,#=Argo^!#)accept 3765 >> Accept^!;HCorruption Abroa^'3GArgos Nightwhis^,D(^,#p41.57,65.46^A*WAdai^!9u^&*(16^()z non-inte^!Jg^%)=943^!)2Scroll^*(|im^8(kAdair Gilroy^L9=3^!&u4.63^"7C^2!652.10,61^!,~2^5#U49.36,63^!,~2^88416,68.35^"7C^2!652.05,67.96^5#1Roberto^:"o52.05,67.96
>>Go^#E/^9*NRoberto^%4SbBuy a^%;p62^"\vCask of Merlot^+&Y^)S&1941,1,116,^'VT^#!> Pupellyverbos^L&!^%%#34^82u55^!Ob5.26,8^2"TKeldric^;"75^!Ob5^"iV^)!JKeldric|r through^!!\w^!D)^%';25^2/u3^"\v^#/U^8/(^:&KKeldric Bou^5z@Bank3^4"05^!|b8.1^#"Y^''i^'")Bank^#&!sticky^%b+Bank4^4!q7.03,72.97^,#}Newto^!I)bankwithdraw 769,5354,6889 >> Withdraw^"Fcollowing items ^!"e^!<sbank:
>>|T13397^#'thun^!'jBoar^!Z#^!wKT13346^"phLet^!!Do Delgren^!wKT132832^",`^!@+Egg]^*b0^9!w7.03,72.97^,#}Newton^,@FYou need 12 st^%cQeach cloth (|r^!'|91^"5'Wool Cloth]|c#w,^%(!905^",`ilk Cloth]|c#w,^%(!892^!#+Mageweave Cloth]|c#w,^%MnT13290^",aRunecloth]|c#w) to d^"?Gcloth ^"CEs later^!ET'll^!Gnthese natur^!E)as^!E!level^%',deposit 2998,4371,1711,1478,1712,3012,1180,1181,3013,17056,2592,2998,194^!C9Depos^#=f^-&Ui^%Hu^*&:02^"MMBronze Tube^%%H^.2Y^%%G917^"%b^!FIF^"NV^&%H^0"_^#%G4377^!!FA Simple Compass^&%H^4-l^&)>^"#B Bur^"Wt^M1l45,64^&@u^)(?In^%Vl^/,F61,65.72^*/FT^(5illis^"-&^#"lInnkeeper Allis^%Gt^=!\^#*2===PAY ATTENTION===^'nY^"*E|^!h(fAllis^(*6^&oN"Set Hearthstone" menu^#LQ^(pk441^"%cHearthstone]
.hs^#00wHearthstone BATCH^",=^'!Uto Auberdin^!n2^#"lInnkeeper Allison
.zoneskip Darkshore
]=])
TS.Guide:Add([=[

#classic
#tbc
<< Alliance Mage
#name 18-20 ADV Darkshore 3 Mage AoE
#version 2
#group ADV AoE Alliance Mage
#defaultfor Human Mage/Gnome Mage
#next 20-22 ADV Redridge 1 Mage AoE
]=], [=[
step
.goto Darkshore,36.83,43.91
>>Talk to |c#fTaldan|r
>>|c#bBuy 45|r |T132796:0|t[Melon Juice] |c#bfrom him|r
.collect 1205,45,4740,1
.target Taldan
.money <0.45
step
.goto Darkshore,36.83,43.91
>>Talk to |c#fTaldan|r
>>|c#bBuy 40|r |T132796:0|t[Melon Juice] |c#bfrom him|r
.collect 1205,40,4740,1
.target Taldan
.money <0.40
step
.goto Darkshore,36.83,43.91
>>Talk to |c#fTaldan|r
>>|c#bBuy 35|r |T132796:0|t[Melon Juice] |c#bfrom him|r
.collect 1205,35,4740,1
.target Taldan
.money <0.35
step
.goto Darkshore^L"s^Z%53^?#P3^e#-2^Z"?2^?!\2^3!7^K"s2^Z%52^?#P2^e#-1^Z%g1^?%'1^e#_1^Z"q1^?"11^e!i^Z%g^?%'0^7#_77,44.28^,!CLaird^*!.up to^'+G3918^!"eLongjaw Mud Snappers^7"k4592^00[^!!K^""#>>REMOVE THIS STEP LATER
.accept 4740 >> Accept WANTED: Murkdeep!^/!|7.22^!!d2^6"#09,44.93^,!\Gubber|r
.accept 1138 >>Accept Fruit of the Sea^&"@Gubber Blump^3"#43.55,76.29^,!\Onu|r
.turnin 948 >> Turn in Onu
.accept 944 >> Accept The Master's Glaive^&"@Onu^3"#44.40,76.42^,!\Kerloni^'#;wIf^!!PKerlonian|r is not there, skip this step^(%Q5321^'%BThe Sleeper Has Awakened^&"G^&!I Evershade^6";39,76.30
>>Open |c#p^&!I's Chest|r. Loot it for^!%0|c#lHorn of Awakening^&![Use the^#(?4229^!(4|c#lHorn of Awakening|r^!'wwon^.!Nwhen he falls asleep^&![These both have a 5 second cast time^"'hmplete 5321,1
.isOnQuest 5321^"";#completewith^#"N1
>>AoE |c#eMoonstalker Sires|r. Lo^"!9m for their |c#lFine Moonstalker Pelts^%![eMoonstalker Sires|r share spawns with |c#eGrizzled Thistle Bears|r and^"!Biant Foreststriders^*#N986,1
.mob^*"+Sire
.use 13536^A#;next^("k^5!=^7"I^&!=Scalp^'!v^6!=^3!T^1!kand^"!Biant Foreststriders^*#N1003,1
.mob ^2!=
.use 13536^4#;label^&"t^.,@8.65,87.34
>>Travel to^3)v^&#J944,1
.use 13536^A#;Therylun^*)cTwilight Discipl^*#pTwilight Thug^3&1^"4I743^&+gBook:^!!zPowers Below|r]^+,%^"4I743^&+gBook:^!!zPowers Below|r] to star^!&) qu^!,T^'3s5352,1,968,1^'0&6^!06^(-wPowers Below^"#8Twilight Disciple^"#8Twilight Thug^L!P^!&V^;"DPlac^!+y^"+p715^!+gPhial of Scrying] on^!,Aground^&*tis has^5*[>>Click^%,ApPhial of Scry^!1C^,!y^'67^!5m^%6(^2(n^&5w9^,%-^&#LCamp^*#?use 525^40)^<);^)<_^%'s^-4`^&'t^.4C^S'f^!'!^H&7until she's u^)4%945^+%-^"'p's Escap^'5K^&'t^M(Gom^!'kEscort^"<V^%'s^+-L45^,(I^/"D^D&P55,86.03$%&)E^#/H^"!`^0&<55,86.03^.(=^'#lo^"6;^&'e^!'-^)'T^,&z^%"q5^)>nReturn to^";|^(!,^8/`^*3t^4(W^"&WMake sur^!"U^*+Tstays in render range or you will fail^-1_^S(<95^#I*^+(pRemt^!4y$#i;V95^#I*$%"8\^'%0^"*H^((*^.,D5.72,83.6^-Js^&(*|r^+:.e^!*4^&+d72^.+VAbsent Minded Prospecto^'2<731^,-AAbsent Minded Prospector^&(cProspector^'(+^4!8^&%0^.,D5.35,84.7^!N!0^1LO22,86.1^!N!0^/,E5.35,84.7^!N!0^/,E5.72,83.69,40,0^/,E1.28^!4J9^+*8^&(*^!"}Whe^".-^""wavelflint Bones^"NF^)".^!(&flint Geomanc^!!A^!)J, le^"&w^4!8^!!A^!4Z|T135812^!5@Fireball^!5+^,!{, then^"4[|T136071^"5@olymorph^!5+it. Kil^"/+^?!\t^5!f^#!(^"Qw^&(a73^!JG^:%U^"(L^.!2er^%(N^2!U^K+BSeaC$%#-w^,%,$#k1|^*!.^!2.+Don't re-a^!T'^.Sp^!_Nnow on
>>Keep an eye ou^"Ty|c#eS^""' Clutchmoth^"&punitscan S^""' Clutchmother^9/B^!%,^;*a^%#c^!#LBeached Sea Creature^.;F^"=/^%[{a^"!PNeck^(ZC^;B)^'dS33^'_G^1!F^E%1.abandon^%_L Abando^"3j^%_9h^*_0^A2B1^!1T5.56^9!WTurtl^/!3^&Z@ Turtle Shell^!B'LoS^(ZC^;B)^'dS32^'_G^)!FTurtl^A;cSea^%!:^('uEncrusted Tide Crawl^!%q^<*aCrab Chunk^,+m13^!Spmob ^3![^E%c70,83.72$"K%/^(eF^E"M^')"^&&l^-%I2.70,80.73^Z(U^H#,0^g'(^'!gReef^o(GReef^K'B6.52,76.55^!K4ea^"\KMurloc^!JG^!2Gout moving to^!"Zcenter^%nfcamp
>>Once^!HHclear everything, move to^!"Zcenter^%nfcam^!q{summon 3 waves (3 Coastrunners, 2 Warriors,^&p.^!2*a Hunter)^'T5you're lucky,^!!&^%p-|r m^!JKalready be up about 30 yards of^"nd^!#; to^!"Zwest (if someone died on him before)^*'m^%q(^&/S^%p-^F,a^/C596,75.22,6^4D%01,73.48,6^4C:02,72.20,6^4C:42,71.52,60,0$"V(E5.97,70.90$"+*C2^(v4^F))^0C642,71.52,6^4C:02,72.20,6^4D%^>'E^<'j5.61,78.13^6!_27,79.57^4!:4.18^!0I^)TE$"9&B^65;Giga$#[C7^J%($#SF(^)7&Onu2^/~{3.55,76.2^-SsOnu^)a6^"`Z^%S/^,`K^#Jp^!`Ais^!%2C^&!P^77)^!#e$"k+-^H54$"7/a$"/-<$&N9z^H)S^k5e$"K'n$"WD~^3&S2.80,81.7^5(}2.08,83.28$"DIM$#2NW$#2S}^6S}$"tW,^9{_3$#p@P^&jM3$#g=I$"Vi6^"!'^,{C3$#>{3$"dwO8.65^!0-4$&a|a^0(+Glaive2$#N-q^?hO$#G2G^).+^%#[^;)uT^!%, to^!,/Master's^##\^)!H44,1^1#qTherylun^*#UTwil^!DoDiscipl^*0qTwil^!DoThug^3#7^!'<3743^!'3^!7[ook:^!,/Powers Below|r]^#6pUse^"&DT13^C!\^+3,quest^"%Qllect 5352,1,96^!Bs^#29968^,2/^)!C^"%>^."H^"%>^*"+^GI7^*#UPlac^'!+4715^"-)hial of Scrying^!,w^NEh>>Click^%,:pPhial of Scrying^.=7^&Ti44^-2g^.#9^#2994^!2h^(2+^&"+Camp^"5o525^#"w^<#i^(3B^&"a^&<hIf^-!8 is n^"(mre, ^S)K^":_^G'|until she's up^(B9945^+"2^"!0's Escape^&1`^&!3^2)pom^!)P^(5C^)!3^)*#5^(1b^&!3^6!g55,86.03$#f%K^#1G^"%u^;%*^+"_^''eo^"Hn^&"+^.?7^,!>^%!Y^"d/^#!I^,c~^3e,^*00^4%l^"#,Make sur^!"T^*(Jstays in render range or^![)will fai^"99^(-s^+%N^'B<^B&>Onu$#OG{^5#m^%j*^!9}^)6h$#M:`requires^#:!2^A3841.4^![N56,-1^&(6|c#pBuzzbox 525^('t1003^)'eBuzzbox 525^-kd^/Fy^(k>,-1^gk3^21k44.40,76.42^,!k^(N=^+58^)N=^+4{skip this ste^)3L532^([fThe Sleeper Has A^!NGed^&!.^&N= Evershad^41m44.39,76.30
>>Op^"NDp^&N='s Ch^!+@^#'*i^"Mp^%WbHorn of A^!NG^!/~^EVq^&%C532^!Dt^'z"532^2=&525$#T*M^0*594,80.14^3hQ43.09^9hY41.59,83^6uI40.15,83.0^5hS8^!fI2.44^4hQ^!lu79.75^3hQ40.52^!+7^4lL43.94,80.14^3hQ43.09^9hY41.59,83^6uI40.15,83.0^5hS8^!fI2.44^4hQ^!lu79.75^3hQ40.52^!+77$#m}J525^93Y^`38^-!8^0&b10,84.17,7^4%538,90.49,7^4[;58,90^!2-^4[;70,94.60,7^2%52.76,90.70,7^4&f77,87.88,7^2%54.57,93.03,7^4&f10,84.17,7^4%538,90.49,7^4[;58,90^!2-^4[;70,94.60,7^2%52.76,90.70,7^4&f^F#\^42hMatriarch^))3$#.2[^'}k^/kH^&}j^()BMatriarch^<h3^#5W
.xp 19+463^!HSGrind to 4635+/21300xp^A34Delgren^)*uhostpaw Runn^<v{Lean Wolf Fla^&}G^"VW1015,10,90^&.Y^+![^*./^&"j^!'kAshenvale,27.26,35.58^,<nLiladri^!%%^#->^"98 >>^)Hn^:;ULiladris^!#Drive^*.;^3"8^".(^%!p^"'lAshenvale,26.19^"1i^,<n^#!p^)=k67 >>^*Hnower^!9~lthalaxx^&;@^#!p^!:.Purifi^+|sAshenvale,22.64,51.9^->"^!F)sil^*I%5 >>^(Hn^:NAsi^*idAshenvale,34.41,47.99^%)a872^!CZ^&)M8720^')@step <<^!B'^2t||c#wS^!_lspam^!?M^"Q1|T132794^!SBConjure Water r2] |c#wto conjure as much water as possible before taking^!"pf^!N[|^2i(^(E\^2!6^-#naelyshia|r
.fly Auberdine >> Fly to Auberdin^'!UDaelyshia^"!B^+"=Gwennyth^'+AfGubb^"j9^#""4728^(!u^2|@^%"#4730^(!u^2|@^%"#4^"pM^&3-^/~Q^%"#4732^C!G4733^?!y^"#<+^%"u Bly'Leggonde^14m62,45.60^&!*1138,2^(!GFruit of^!%jSea^14m09,44.93^&#?+^""a Blum^"'I^/4m7.73,43.3^-,hGlynd^!#i^#!(474^)!zWANTED: Murkdeep!^&#?Sentin^!i*ynda Nal'She^2#.Terenthi^(18fG^!F|l^!#i^#!(986^(!GA Lost^#WP^&#?+Terenthis^/4m9.37,43.48^&!*376^!/H^)*9Corruption Abroad^1CF32^!Dg4^(%W^#"C Nightwhis^&u{^1CE1^!;g6^-#|orbold^%8'bBuy 20^#,i4059^!,\Mild Spices^!,Ebfrom him^)3k2678,2^%3V^#!oGorbold Steelhand
.itemcount 6889,20
.skill cooking,50^%n+^1CE1^!;g6^-#|orbold^%8'bBuy 15^#,i4059^!,\Mild Spices^!,Ebfrom him^)3k2678,15^#3U^#!oGorbold Steelhand
.itemcount 6889,15
.skill cooking,50^%n+^1CE1^!;g6^-#|^1#;^Z&A^&9[^G":^|%*^Z#'^N"B^I!k7.45^!Ht^.6falmon^+#6a^##&543^"h:Simple Wood^""fand^##&5237^!"wF^!}.and Tinder^7"f4470,1^##e^(!/1,1^+#e^#"C^K#04,41.8^-sVHolle^)jq^"4F^*.,Absent Minded Prospecto^'[d741^,l0Absent Minded Prospecto^'.pArchaeologist Holle^3oleldrassil^%=0BoatT^2"s7,42.45,2^2Fl7.44^!-O3,2^4Fl85,44.05,2^2Fl2.96,41.8^!+\^0Fj3.23,39.91,^!_K^&|Uward^!1~Darnassus Boat^2ok^(#h^&ge^##T^!a481^!~|Cast^"(V80^"(vBasic^!p<fire^&tpBoat (or Dock i^"7tboat isn't vi^"=oyet)^EaO^5'B^,!0^(#h^&ge^"#T^'#\rM
+Cook any^"y&970:0|t|c#l[Chunks of Boar Meat]|r into^"y&97^">ORoasted Boar Meat]^)*8769,1^7'D^0=E^'gfBoarM$"(>v^&=M^#vN^'%Q^"(q^'%S,54.91,96.25,10^"k6ak^"|.^!&{to^)%T^"!'^5C:^'%S,55.52,93.68^)\o^'%S,56.80,92.90,4^'(v^'%S,5^!*292.97^)(y^'%S,58.4^!S<01,^!EL^+(L|c#fVesprystus^%!*^"(q^'%S,58.4^!S<0^-FzVesprystu^!J5fp Rut'theran^!EJe^!K| Rut'theran Villag^%CK path^&+5Vesprystus^#!(^5C:1438,55.885,89.350
.zon^)(<>> Go through^!&ipurple portal^"#P^&(:^<":^&!*,37.94,48.14,3^*.t^"!',38.20,65.96,3^*.t^"!'^!Z?9,7^!e73^*.t^"!',31.24,84.49^5%9Greywhisk^!G?^+3"^"!',31.24,84.4^-HgGreywhisk^*G?741,^)E1^B2+942^+o<^>1KChief^,1+Greywhisker
]=])
TS.Guide:Add([=[

#classic
#tbc
<< Alliance Mage
#name 20-22 ADV Redridge 1 Mage AoE
#version 2
#group ADV AoE Alliance Mage
#defaultfor Human Mage/Gnome Mage
#next 22-26 ADV Wetlands 1 Mage AoE
]=], [=[
step
#completewith next
.hs >> Hearth to Stormwind City
.zoneskip Stormwind City
step
.goto Stormwind City,55.46,65.26
>>Talk to |c#fKeldric|r through the wall
.vendor 1257 >> Vendor Trash. |c#bBuy|r |T134830:0|t[Lesser Healing Potions] |c#bfrom him (if they're up)|r
.target Keldric Boucher
step
#completewith Bank
.goto Stormwind City,55.30,68.16,10 >>Enter the Stormwind Bank
step
#sticky
#label Bank1
.goto Stormwind City,57.03,72.97
>>Talk to |c#fNewton|r
.bankwithdraw 4371,1941,1711,1478,1712,3012,1180,1181,3013,2998 >> W^%!cthe following items ^!%<your bank:
>>|T133024^!%aBronze Tube]
>>^!%i943^!%aScrolls]
>>|T13262^"%bCask of Merlot]
>>^!%i377^!%aA Simple Compass]^&%!^"!s Burnside^#"e^'"S^W"G>>|c#wNOTE: You need 12 stacks of each cloth (|r|T132911^!%aWool Cloth]|c#w,^#%l2905^!%aSilk Cloth]|c#w,^#%l2892^!%aMageweave Cloth]|c#w,|r and^!%j2903^!%aRunecloth]|c#w) to do^!"zcloth turnins later. You'll get these naturally as you level^%!ldeposit 17056,2592,1015,4654 >> Deposi^!!G^.'lint^"!o^)'M291^"&BLight Feather^&&p^0#B^%'H97^%+[an Wolf Flank^&&M43^"#@Mysterious Fossil^=&,^/-z#requires^:)H2.16,61.44,12,0^3%[49.41,63.41,12,0^4%[1.16,68.33,12 >>Travel toward^!%.Roberto|^%*arequires^:)H2.05,67.96
>>Go i^!%t^!!nbuilding^,%8Roberto^%%"bBuy a^%)Y^4,[^*12|r
.collect ^".C,116,1^&%Y^#!0 Pupellyverbos^`%?1.68,59.86,8^8##83,60.41,4^8##59,60.15,6^5##39.17,76.58^"#'^!!&wJump up o^%'1torch, then drop down to^!(@under^'!y^%!)wWith Shadows on "Fair" or "Low",^!(@in^!!Lmiddle of Derek^!!LDinosaur's feet (the lighter part o^!1! dirt) just befor^#!Mlue void, then walk stra^!,nforwar^'"p^"0kThere is a small chanc^!"1dying using this method^!.H can also^"!+^##GMage Tower norm^!.0if^!.)wish|r^4%'8.61,79.39^"5u^/)SLarimaine^J)939.69,79.5^-8SLarimaine^!6prain 3561 >> Train^!'u576^"/#Teleport:^'"{]
>>Total Cost: 20s^&'.Larimaine Purdu^#+@^3%&8.61,79.39^,(?Jennea^!6prainer >> Train^"3Iclass spells (Blink, Evocation, Frost Armor r3, Mana Shield, Conjure Water r3)^#(+Do NOT ^"#|Blizzard yet^!(-^)#>1g^&#/^""8 Cannon^1-(Charys^4"l6.73,82^!0l0^6+A7.91,81.^!3|^6+A8.10,80.93^7,637.49,81.3^9+D8.46,80.61^7,633.65,81^!*~5^6+A1.12,79.42,15^6+A2.07,81.50,10^6+A2.63,80.62^!,6>>Ex^#3e^''(^4"l^!0t79.84^5&=^"&p^%+q^=![
^)B'^44[^"&p^*4;2^%Co419^&;5^!<f^%*O^!(P]|c#b^%;n485^"8*^#C_^!(9^%CL|c#b^%;n48^#8+^-CU|c#b,^!;B^&4.51^"<(^!8\ Bel^*3ker^0C7^#'vON'T go below 18s 31c^*3Z7031,2,344^(3B^"&p Yserian
.itemcount^#@_^*=w^:&p^'!C
^)B'^44[^"&p^*4;two^%Co419^&;5$#+&L26^g#<<^%"M^*,uAdai^5(S9.32,71.54,2^6)841.06,69.44,2^6)844.02,69.81,2^6)846.32,66.93,2^6)842.45,61.76,2^6)841.17,63.74^8)d41.57,6^!Py^4.>^!#w^:-~41.57,65.46^A)'^!#w|r^'P@316 >>^%P! non-inte^!%p^%'F^-K2^=OJ^=*fmoney <0.183^'%\^!#w Gilro^#Q9^#)V^8#w41.57,65.46^A)'^!#w|r^'P@316 >>^%P! non-inte^!%p^%'F^-K2^=OJ^=&7money <0.26^;#v^0Z"^47H84,58.50,^75i7.81,45.02,20 >>Run up^!"|edg^!?Y^%W@ instead of going around^9'F5.70^!6k2^-Weristoff|r
.accept 343 >> Accept Speaking of Fortitude^&#tBrother Kristoff^6D}^3#G7.85^!5'7^9(47.96^!5y5^;Ha18,30.29^5GlBaro^;3v49.18,30.29^EFl^%!|.^"T( 399^!A9urn in Humble Beginning^'BB^!!| Alexst^%?C^5\g25,7.0^-V[Billibub^()t5519 ^/LP^2Ye^+)/if its up^(_?Billibub Cogspinner^D1U^7#Q69^!&}8.39,3^6.w72.60,23.2^9/n69.78,1^!I4^7.y70.34,11.47^8.z74.19,7.45^5"7Mil^"VF^7!s^'!j^,&j^&!D^&'y^"+L^%'h^4+?^&+U^!Z)^#+F^%*~Paxton^&%W^"!D Shea^L*m^C"5^D"_^E#)20,29.08^8#E61.74,42.3^96<64.80,6^""4^6)b64^!4\0.60^5!`Felicia^:!>64^!4\0.60^,&jFelic^!!c^(@`he^%,*84^"@E^'!OSeasoning Herb^*5*e^!5m^%>!2665,1,90^(=j^!!&ia Gump^L*z4.91,58.4^9#A59.91^!WM0^8#@57.83,54.9^:#A3.2^!:N4^9;=63.13^!m"^9;=65.94^!6@^#V*^3!V5.85,66.00^7Hs65.22,75.58,40 >>D^)UW^!T4^!2`^"4P|c#fDunga^&9`^6&7Elwynn Forest,42.9^!s|62,3^/?vthe Goldshire In^"3& << ski^-!<^#,T^'Vv^",TT^#!(Elwynn Forest,32.75,49.52,5^'#0Elwynn Forest,40.63,49.2^*+YElwynn Forest,48.27,41.93,5^'#0Elwynn Forest,48.79^!<A6^)MOElwynn Forest,49.26,40.69^"MO>>Tak^"42Mountain Pa^!to^&(l^",T^&WjElwynn Forest,49.61,4^!_w^4?w^",T^+(ZElwynn Forest^!Am0,65.6^-TNDobbin^+F_^&E!79^"1wSkin of Sweet Rum^9gn39^.gLBarkeep ^#!Y^2vlFarleyHome^3"/3.7^!B480,^%#M^(."arley|r
.home >> Set^"Zy^"{kstone to^''@^&,fInnkeeper Farle^7?l^'&jFarleyHome^l%=^f"y^'&jFarleyHome^="z^,!j^'#%^&3>^!2c^%30^-2T^&8n5^(8dInk Supplie^(?7^+!0^0%KTheo^Z#Q^B#d8.28,42.21^7#157.62,51.97^)0~^+"!64^!Lo9.10,15 ^=*Kth^%g%of Azora^2'<Dawn^2")64.88,69.19^0&UDawn|r upstairs^&>895^!|0^JGJ^,Qz^"n)Mino^1Q\ and^'Y?^%zI^!YW^-Y/^T_#1s 38^,O+138^&'PDawn Brightsta^/B|^%Bg^/#52$"|#"^'Y?^%zI^!YW^-Y/^T_#9s 38^,O+938^&'PDawn Brightsta^8B|^"&&^6-)^":v69.71^"L4^&%8^+%MTheocritu^!Kc^#-{9^)DbA Watchful Ey^'1gTheocritu^%3:^&/9^!*+^"!'^91B^)%}Duskwood,73^!,@5.9^*C(Duskwood,74.0^!Pj3^#YoGo I^'L-^%94^(/;^)%}Duskwood,73^!Pl4.0^-OZHann^4?l2798^"Ilott^"vGMoonshin^,I[^,{_2^63[Ha^#93^,-8Viktori^#%wDuskwood,74.0^!Pj3^*,8^2%\^!%%^&nv^'#m^5@1^'!A^!'[48.26^"Ft^4S2^(;3^'!A5.34^!2D4^,#6El^%y%^#'#163 >>^#&sRaven Hill^&'&164 >>^#&sDeliveries to Sve^'4!165 >>^#&sThe Hermit^&!~El^!v|Carevi^*P{^'!A8.00,48.33^-#6erbl^!y!^#+/3133^kP)Her^!QBaubbletump^6(<^"!'^'!A^!I248.0^-y:^#(S^)&(7^),|Look To^!#}Stars^&:J17^*:?Look To^!#}Stars^'%57^)9uLook To^!#}Star^'9[^#(S Prism'Antras^<os^5(S^6!:^#(S^)&(7^)9uLook To^!#}Star^'9[^#(S Prism'Antras
.isQuestTurnedIn 174^2!P81.46,59^/*<Mar^!>=^#:H17^!9u^%::Look To^!#}Stars^'%577^(,{Look To^!#}Star^(9[lind Mary
.isQuestTurnedIn 174^3(F7.48,44^"b1^3Q{.fp^&"q >> Ge^"-U^%"p flight path^.P_Mane^1-KKzixx^.%Y6.66,23.49,6^0.#81.82,19^"n`^2AYKzixx^+G/^)"p82,19.7^-%=Kzixx^+)q4^')b^Atj^!)6^"5q^;t;^=ho^)&%827^(.yKzixx^5"~82,19.7^-%=Kzixx^+)q$"L#L8^t!y$"L#L9^3!y^#+g^2&?^J!N^L#L^y{@^.%#^"!Nif needed^1)m<1^.';<1^.#k<^3#W^*-/Gnolls
>>AoE |c#eTarantulas|r. Loo^!-im for |c#lCrisp Spider Meat^!<UAoE |c#eGreat Goretusks|r. Loo^!-im for |c#lGreat Goretusk Snouts|r^!!M^!6097^!BA|c#l[Chunks of Boar Meat]^*;n081,5,92,1
.mob +Tarantula^(aQ296,5,92,1
.mob +Great Goretusk^';l769,50^!aA,1
.mob +Great Goretusk
.skill cooking,50^&2N^*-/Gnolls
>>AoE |c#eTarantulas|r. Loo^!-im$")%|^s#>^+!t<^'!e^"**Redridg^'O:s,15.52,72.58^)2ORedridg^'O:s,14.87^!l*0^)2ORedridg^'O:s,16.93,70.2^-I}Park^"gK^#5F2^!Sh^#58Encroaching^%!J^%&lGuard Parke^"1l^'aU^"*6AoE1^#*+Redridg^'O:s,15.73,62.47,60 ^"!Bthe^!!=Redridge Mongrel^&#q^)!=Thrasher^!&kisOn^!:Z 24^":H^4gL^.(A$"8+G^*&5^8)<^D(}^4gL^!Ea^q'T^.&5^=(}^*05^%"N^5!t30.74^!ku^0:(d^*Zn^")j^%AZ^1)[^&)q6^')gAssessing^"\whrea^'I1Deputy ^"!2^<+W30.59,59.4^-*0Arien^%?l^/!c^)?Z^/!c^*?D^!!~^.B%ri^(()fOslow^))v^!(I^#z}lackrock Menac^'P~+Marshal Marri^9!k3.51,48.96^'A?2^,IELost Too^!)I^"!'^"b6^%AZ^+b(^&b=7^(J5ethban Or^%cF^1!c2.1^!Jc64^&)G+Foreman ^!#w^<&o29.89,47.3^.;_are^+U>^%:1470^"U"Mi^!{UPick^.{J^"[DYou'll^!9H this^!*!lat^,{>901,1,125^)<@aren Taylo^#C_^+%:Conac^#{?^%Y>1^'!hSolomon's Law^7!O29.72^!F(6^&!*Bailiff Conach^#/0^,%;Baren^#%&^#.=pWanted Post^*/t12^(!iSel^!:HFish^7!O27.72,47.38^'"d8^(#eWanted: Lieutenant Fango^9!Q26^!zk6.42^'-9ockmaster ^!#'^4fcrcy^85%26.9^!#_95^#f%^/_I^-e}rc^!M|^&"[9^(-Y Free Lunc^'KDDarc^#qz^6!:26.49,43.95
>>^,_F^-e}ni^!46^'!o1^(-ZDry Tim^!n)^#Mu16^()?Dry Tim^)n)^%tvaniel^#`u^6!:26.47^!Z`3
>>^,_F^+#5Wi^!si by jumping ^!&g^!Y8annister^!}/^%ed^#)I^!VQ^%)<The Defias^%twhood^&#%^!!v^!!\^!0e^?-{32,53.6^-`dSh^!kh^'/#74^(+6Hilary's Neckl^)0USh^&f\^7.[1.29,54.27,9^:<b27.80,56.05,9^:<b26.56,50.63,9^:<b23.96,55.17,9^;<b9.16,51.75,9^:<b31.12,54.21,9^:<b34.03,5^!`m9^:<b38.09,54.49^#,VSwim underwate^")zcheck^!'[spawn loca^!LG. There are 8 loca^!LG ^!<Z2 spawns up at once^!2SOpen^&/nGlinting Mud^&<5it^&<(^.&O^&2SThis has a 5 second cast tim^!d>^%<d^!&b^>C\29.24^!'+^.dT^!&N^)|m^"&`^%(.^7&O^"&O^7FW2$#;?1$"[C&^(I~^*A9^%q6^;G/^##?^YFb^&&4246^'!S^-FW^"!N^.F:^!!&^2#V3$%wPV$"L%}$#nT5^%8i^!:Q^%-7^+:E^%9-3^(='Vis^#wLHerbalis^'GZ^.Ok^+(>3^:.,40,83.93^<#F30.95,84.1^=#G32.26,82.83^<#F34.60,82.9^*n}^0!743.37,71.01^<#F29.40,83.93^<#F30.95,84.1^=#G32.26,82.83^<#F34.60,82.9^*n}^0!743.37,71.01^?-l,^6-B^"d-^*-APo^!Dis^&4vRemember to deadzon^!=_|^!&q^2!\^,2{^#+g^/2b^*2z2^#+g^-![^?T>^GUt^)D[^jTl41.5^!=h68,-1^"G+^'<U^-;QSunken Chest^1;5^!NB's^!Opbox^P:k^"L@^56.^7"p^!*@45.9^#*k^'-5Murloc Flesheat^!!K^&!f^#!>Sc^"2D^-2msome o^!p'^!#)Spotted Sunfish^'!,l^%!>in^+'c1^"yg^&2<468,8,1^!15^!'#^.!>^"'%^#!>Scout^=&i^&UW^-?U^&Y=^&/H^-HN^)Vl^#/%8^(LEThe Everstill B^!!m^'}W^HUA30.83^!N/^-&<Dori^!&'^#qh>> V^"qgTras^(L/orin Songblade^)d'89^>a4^<?}45.40,1^;1c8^![l^!6;8 ^!*di^'OJTown Hall^=#17.16,45.2^>0i8.36,41.34^=0:8.89,31.72^?/k25^#I4^</j7.37,34.77^</k55.35,45.02^</k57.02,5^@1i56^#E[^>1958.38,53.56^</k58^!OY4.6^=1f59.11^!YU^>#i9.74,42^?"n62.34,41.7^=!o62.5^!&i3^#!o^'.I^'g!Outrunn^#4e|c#e^'g!Renegade^)..^'g!Grun^1-sthei^"0+Battleworn Axe^"4B^,.GTidecall^J.0thei^"0+^E-J^'.IDire Condor^0-qthei^"0+Tough Co^!)>^3?5er ^9?fthe^#!q^~E8^'!S^'&\ystic^2K.Brut^!%W^.!2^#!qIron Pik^)%WlIron Rive^!D9^"5dBe careful as^8&1^!5G^#i72149^!i,Net]|c#w^"%q^+"7^!5G^#i72154^!i,Knockdown]^)9,0,1
#loop
.lin^1n!^*,d^),540.09,40.6^!'@89,39.26,59^!,34^!Y%9.79^!'?5^!&H8,41.46^!&H^!_O48,59^!,34.56^C-!3^F2\3^;13^("B3^;13^("63^=-m^&"(3^>-m^%!w3^>,p^%!j3^>,p^%!\3^=-m^&"(3^!,p^C8|^8.e06,5^!-E4^>068^!/o3,4^=/g1^!cG55,4^=.j^%"H^*PH0^%Op^<*.^)7K^)6~^)6~49.97,33.60,51.90,39.75,54.81^!'66,54.70^!o73,57.6^";w8^C7i^<'/^(6}^<'/^(6}^<'/9.97,33.6^=(.51.90,39.7^=%e54.81^!'6^>&44.70^!o73^=#g7.6^";w^%#h^1PF^<'S5^!NI3^"m14.08,38.28,54.98^!F`1,56^!+e1.36,57.26,47^!&b4.7^!.,58,52.67,42.73,50.50^!H{5,5^!NI36^:.M5^!NI3^!m1^>"808,38.2^>*`4.98^!F`1^=!j6^!+e1.3^>":7.26,47^@#94.7^!.,5^>*`2.67,42.7^>!k0.50^!H{^>"h^!NI3^!m1^+(1^*_bdisable^!p5box^(0!89,1
.disable^!p5box^(0!89,2
.disable^!p5box^BD&^"J4^07;^"J4^,=J^"J4^/=l^0J4^)J3^'<S^"J4^(6[^(h[^):D^3h[^+fS^!8\^,f>^!8@^1M,^(ZW^63o6^!2~7^??=32.2^!)60^#Tg$"88s^-(3^,'m^J%'^7LN2.68,43.83^"VB^"L!^,N?Breanna^(}f92 >> ^#OC^&!sGoul^"Mo^"Oy92 >> ^%Ok^&!sGoul^)MoChef Breanna
.itemcoun^%4<
.itemcoun^%.f
.itemcoun^%(S^*b{^@#C21.86,46.3^-P6Marti^!U%^%Oz^!cS^%Ok^2cF^&c\^(}UDelivering Daffodi^(OT34^'OFAn Unwelcome Gue^(c5^""W Jainros^2*P^;S{17.72,55.7^=)i16.09,53.0^.[%$",w1^>ka66,49.31
>>Kill^"C{ellygrub^&D4Kite h^!bbward^!"2fence north of^!"_Lamar|r. Jump back^!(0forth to safespot her^!~:out taking any damag^"}6^0D+ellygrub^#C+s^"C!337^!BuCharge]^&pn6025^!BuTremor^)Bf34^%%H^&!o^&'~^!"v Veisilli^=,~^G)j^!(?^&f9^L(2^9'G47,43.6^=Ub20.92,39.3^=S:^Z'.^9'G47,43.6^=Ub20.92,39.3^=S:^S'.$"<&K^Jd31.35,36^&an$#F6;19.50,31.9^>tB0.58,28.29,4^!0Jravel to^!+BRethban Caverns^)dO347^"!'^<AT18.95,24.50,21.62,23.72^!(@9,15.06,20.21,1^!EB18.82,15.03^!"L6,1^!HJ17.48,19.55^!"L5,21.04,^("*^8%!^)")^;#S^)!z^;#S^*!l^<#Q^&!\2^;)b^(!P2^>)b^%!A2^>+.^%!52^>)b^%!)2^;)b^)")^4'5Drudg^!W`^7[k^%"qOre^#aK^*&:^&w.^.Y=^.'/B^%~3^7".^BaNMi^"}L^!yuCoppe^!4_ns|r i^"y{cave^0".^/!u^*5/^!VD^+|J^#"8^.+o^+|JB^!~3^2+`^'|FB^!~3$'{)L.xp 21+14365 >> Grind to 14365+/25200xp
.is^!2WAvailable 92$'{(!^%(b571^,(T571^0(ATurnedIn^%(% << ski^LJF8.79,13.84,-^8hn22^!&O7.14,-^8hn18.40,24.13,-^8hn21.29,24.06,-^8hn16^!9s0.97,-^8hn33.82,48.07,^!L%Logout Skip out of^&0P (o^"0QEAST side)^"FNto Lakeshir^8JKsubzone 69 >> Return to Lakeshir^#:g^.Chri^(13fOslow^(CP2^)L#^'_"Menace^'Qa9^'Q(Tharil'zun^&I'+Marshal ^"!O^:#_51,48.96^&!789,1^(!,The Everstill B^!#Q^8#_2.14,48.64^&I'+Foreman ^!!>^<@g30.94,47.24^,!bVerner^(Us118^'Q(The Price of Shoes^&I'Verner Osgood^=J9^!EO47.38^-V-aren^)S227^)U;Selling Fish^'Qa50^(Ue^#\PPoachers^'S050^)U;^#\PPoac^"!H^A"u^%#5Dockmaster ^!">^#)=sticky^%ZyKimberly^:"w08^!h`4,^!-yvendor >> Vendor Trash. You can sell^"</T134708^!PuMining Pick] now if you w^!!q^##4Kimberly Hiett^="}6.92^!mt5^"_/I^!_(^!)bInn^,"MDarcy^*Z(^)&M^3Y=^##4Darcy^PIO6.52^!Of8,12^:0m2^!Oi4.57,12^!?,^&EW^!Ss^+\t$"|e[^6"Uhs >> Hea^#Z:Gold^(.c^"!mElwynn Forest,41^!Q?5.55^,#MArgu^!MM^%#5^!*V^),J^-*E^&*a^(-V^'.q^"*.^&"gSmith Argus^<"VElwynn Forest,4^!2Q41.56,1^'4GElwynn Forest,49^!o30.69,1^'4GElwynn Forest,49.6^!gv41,1^*QQ^&(*Paxton^+'v^4!841^,#pPaxto^)/134^*/"^(Gz^(f}6^*&q^%"pKristoff^&"bBrother Paxto^%-.^*"CCharysEnd
.cast 3561 >> Cast^!+o5763^"`keleport: Stormwind]
.zoneskip Stormwind Cit^2)LCharysEnd^#b}===PAY ATTENTION===|r
+|c#wRespec^%QGFrost AoE spec|r^!9k<22,1^)%:Stormwind City^!wM3,81.86^-*Cuma^"#[rain 1^".0ra^!3lizzard^(\oginor Dumas^-"B^6%W^2"16.73,82.44^)(;^-",7.91,81.92^)(;^/",10,80.93,8^&(8^-",7.49,8^!\e6^&(8^/",46,80.61,8^&(8^-",3.65,81.58,15^&(8^-",1.12,79.42,15^&(8^-",2.07,81.50^)(;^-",2.63,80.62,8^!./Ex^#mQMage Tower^4"32.16,79.84^5'q^"#4^%'O^+#BBankDeposit^""jDON'T Go below 1g 43s 30^%)H>^=)?^'"1
>>Ente^"T~building^,(p^&!j^%871307 ^!*-bBuy|r^"7i851^!+&Lesser Mana Potions] |c#band|r ^"7i831^!+&Hea^!:hPotions] |c#bfrom him (i^!Aay're up)|r^)v#482^!TU^&2"arys Yseria^#+d^="G
>>Ente^"T~building^,(p^&!j^%871307 ^!*-bBuy|r^"7i851^!+&Lesser Mana Potions] |c#band|r ^"7i831^!+&Hea^!:hPotions] |c#bfrom him (i^!Aay're up)|r^)v#4828,1^(2%ary$#`#v^![#^)!-^,#v^#>j^!!&^8-N$"7#L|c#b,^&"W^4!}|c#b^"_la^#"W251^"sZCloth Belt^:!e^"!cif needed^1+?<1^.(C<1^.%J<^<%9^5;5^-#_9.32,71.5^*S2^,#_41.06,69.4^*S2^,#_44.02,69.81^)S1^,#_46.32,66.9^*T[^,#_42.45,61.7^*UW^,#_41.17,63.74^80O41.57,65.46^5.|Adair^&.Z^"#vAdairX^3#f41.57,65.46^A#AAdai^!HJ^&"n1^!>3^#)\ non-inte^!y_^%)*94^"<zScroll^@+m^#')^!!3 Gilro^=G<^/8)84,58.50,^76K7.81,45.02,^!QfRun up^!!Oedg^!B'the wall instead of going aroun^*Mc^-!v5.70^!7M2^,!B^%=z^*>g^!>3^(>Q^=>#^&=z^7-s55.25,7.07^-E)illibub^(!.55^!An^#)\^&(Z3024^!(KBronze Tube^,(<if its up^(&|^%!s Cogspin^!GH^(-3371^"-8^-gd174^K&c63.89,8^"d"^#@9^({1Deeprun Tram^6&c^"AV^%N5Deeprun Tram whilst spam casting^%.M816^".Bonjure Water r3]^#"K^!ZVIronforge^!#+ak^"N3Deeprun Tram to Ironforg^*I!Ironforge,67.83^!*K^-"'Cogspin^#UA^%!f175^S!Wif its up^(&|Gearcutter Cogspin^!GH^(-3^M':^)@-^-"~33.44,63.56^"cY^'.A^'#WBank^3#'35.93,60.13^.Z~iley^!w>|c#wNOTE:^!V[need 12 stacks of each c^!42(|r^!%)91^"4hWool ^!43]|c#w^%4t290^"49Silk ^!43]|c#w^%4t2892^"V?ageweave ^!43]|c#w,^%anT13290^"-@Runecloth]|c#w) to d^"&.c^!42^"*+s later^!V\'ll ge^!A;se naturally as^!V'level|r
.bankd^"@( 17056,25^!DI15,1083,2665,1922,1284 >> ^#@)^!#Efollowing items in^#&/bank:
>>^#%D7^";1ight Feather]
>>^5%D
>>^!)"970^#;1an Wolf Flank]
>>^!)"277^!#*Glyph of Azora]
>>^!)"849^"#y^&,QSeaso^!_4Herbs]
>>^!)"629^"#yupplies^!}\Sven]
>>^!#276^"%=Crat^!16Horseshoes]^'-c^!&% Stonemantl^%hi^"4q^:'D^(&?^!""withdraw 465^!!KWithdraw^!!&^-!:^!(`your bank:
>>^!3C4^#:eMysterious Fossil]^'-c^!&% Stonemantl^4*#25.50,7.0^-dFMilsta^#0-^!L&356^"_s^!!)^"U\5^"&a^'UM^&![^'"*^%!6^"2Iey^2n_FlyMene^bT\^3!h7.18,8.6^!aa^)S=ink^DS-Di^%,N^51cStar^L1, |c#wto c^#0has much w^!0`as possible before taking^""tlight^3L5^!1Q^##iFlyMen^%kK^'![5^!!N47.7^-!FGryth|r
.fly Menethil >> Fly to^'!4Harbo^(4:ryth Thurd^%lP^"6IWetland^!dy^'8"Wetlands
]=])
