-- Tempo Suite · guía de subida de nivel. Licencia: Guides/Content/LICENSE.txt
local _, TS = ...
if TS.Guide.lang == "es" then return end
TS.Guide:Add([=[

#tbc
#wotlk
#version 7
#group TBC Guide (A)
<< Alliance
#name 1-6 Shadowglen
#subgroup Alliance 1-20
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
.compl^%!H2^*!?^)"!^#&-xp 2^""q^\%@Dirania Silversh^!#G^%"1fMelithar Staghelm^)#D495^(#6A Good Friend^0!n0.899,41.961^&%d+Dirania Silvershine^(#B8^,#6Woodland Protecto^0!o59.924,42.474^&%d+Melithar Staghelm^!"q << Hunter
#xprate <1.5^0&(9.8,34.1
.xp 4-610 >> Grind en route until^!&:are 610xp away from level 4 (790/1400)^!"q << Hunter
#xp^!"N>1.49^?"E75^!%t^"!y^+!h755^3!T645^3!:^/"D4.593,32.992^_'<Iverron|r
.turnin^&%yTurn in^-%h^##"Iverron^&#v3519^*%s^"%` in Need^.!4^/-I.hs >> Hearth to Shadowgle^",#^(!/^/"D7.9,45.1^_'<Tarindrella|r
.turnin^%#mT^#%,^5*P^##q^(!?^(*k^)#T^4*P^%"ODruid/Priest^2'h602,40.696^`-2ellylah|r
.vendor >> |c#wVendor trash|r
>>|c#bBuy 15|r |T132794:0|t[Refreshing Spring Water]
.collect 159,15^&#tDellylah^#/[requires^'/E^<1n^z1,^&!06,1^!!&^#%,^2/s^))K^'!N^>!B^!9W^%)G^;7J^''F7^>6!^&*b11^)6"Simple Sigil << Warrio^'1w3117^(';Etched Sigil^))K^%*a1^**UHallowed Sigil << ^%&f^%*a12^!.s^#'7Verdant Sigil^&&p^&&vWarri^40<306,41.09^`)'Kein^!(5^:%J^%#?Keina^&&vWarri^40<637,38.442^&!UAlyissia^_"dAlyissi^).8^%&<^%'e^)&-
.traine^!!oTrain your class spells^&!F^&'@^0!4^#3S^(;>Mangy^4;.^.:l^(9p7^&:0Mangy^5:!7^&9d^.9Q^*'D$#:2N^%#G^U6V^7#G$#:5`^7#G8.6,44.3$"=D"^&.C^!,5^:.5^4DG^+=l^tEf^'-C^#(K^')"^,(;^&6u^8CT352^!4z^#%+^#(`'s Antidot^5!G$"'0D^!7[3 stacks of^%7S382^"7Gough Arrows]^)1}^9/G^13w^'/!^2'5807,41.65^'#;Gilshalan Windwalke^!7d^Y"s^1!y^(Jm9^*9-Webwood Veno^<HN^!F=40^<F}^!F=50^ABF80,40.97,25,0^3*v59,40.449
>>Ascend^!Q7A^%"; Tre^`*8Ayanna Everstrid^*'E^#8W^%'1^)8H^#3: 197^",7^!3,^!#M20^"=hSerpent Sting]^'4eyanna Everstrid^%NPloo^3Pf21,36.40,0^3-Q5,38.20,10,0^2"D76,37.27^5!;^(!h^4!:8.81,37.83^7!;^+!C>>Loot^!%Q|c#lMoonpetal Lilies|r on^!%Qground^(7D3521,^#S7^/!56.8,31.7^)8K^%'USpid^!81. Loot them^!Ygtheir |c#lIchor^'8.l^!'L Sac^+7s3521,3^(7D91^&T-^%'USpide^%SB^.!45.0,43.7^)8KGrell^(8.Grellkin|r. Loot them^!Ygtheir |c#lMushroom^(8/lFel Mos^+7s3521,1^*7D9^%7a^!"3^"!'^%"3^8/I^"9;^17n^w95^*36^87@$"C4a^"2I^%**^02<^D2t2^?2G^!/f^"Cc !^"C0^1:8$"FBu^*6V^17dor 4^P7M^2H8^""h$"WSD0^UPe0^3P)^HH'^kGB^?F*^.GT^%"{^#PJ^D)W8^!,567,^"dPHead up^!2uramp^&!*^8ZC521^!8j08^_"PLyrai$"4%GLyrai^&!*^8ZC174^"8C^'MMShand^`-zShanda|r up stairs^)7&^*,z^+P`^FL%^=B3^wAM^#!t^#@H^%!d^+@:^:An^'@P^)YC^%6pEgg^!!&^9,f^B>s26,40.287^:>@^%"~Ma^#W.trongoak^_"nMa^#W.trongoak^*=,^"W=^%!d^*W0^%<`89^#1*^&<K6096^!%4Moonfire]^!!&^=VH^-Tm^pV(^%66^86{^"Ae^A-s6.73,31.17,2^!U-Ente^!;_^#SVthread Cav^6Jo7.0,26.4^%?<a^!;@^(%U^->y a^"?6back of^!#HCave^*=%7,1^!!&^2-udeathskip >> Die^!;Drespawn a^&?6fSpirit Heal^!&\$"H'|^*IK^),0^C,g^*fnTena^"&tSummon^:.U^;+Y9.062,39.448^}JqTenaron Stormgrip^)!.^+)ITena^"&tSummon^'4qTenaron Stormgrip^',G^*QiCrown^%#gEart^%lBsticky
#label vial^1l*9.9,33.0
.use 518^!&*|c#wUse the^#1p477^"(lCrystal Phial]^!25^#"kMoonw^!Ba^)#Y^!GY^>Qi$"Ugj^(s<^""C^q*A^)S0^&s:^5"C$"O`",^*-)^7\<^):W^&s:^7)A^!Dq^'zQ^m<D^&*(56^+Hin Favor of Elun^%2d^&!*^5#Q$"p,Z^*IU^0)l^A*A^!V%^<)t^/K"1.159,47.644^&#1Porthannius^_#m^(!,^(&Z21^*lgDolanaar Delivery
]=])
TS.Guide:Add([=[

#tbc
#wotlk
#version 7
#group TBC Guide (A)
<< Alliance
#name 6-11 Teldrassil
#subgroup Alliance 1-20
#defaultfor NightElf
#next 12-14 Darkshore
]=], [=[
step
.goto Teldrassil,60.5,56.3
.target Zenn Foulhoof
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |c#fZenn Foulhoof|r
.accept 488 >> Accept Zenn's Bidding
step
#completewith DenlansEarth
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
#completewith DenlansE^-%[^.#( and^*#-Venomf^"#~^8"small Spider Le^##||c#wYou need these^!"ga later quest^""Pllect 5465,7,4161^%"@^,!K^!!Q^%!KVenomfa^&%}label^&!*^!%[^.'m56.08,57.72^&'OSyral Bladelea^`':Syral Bladeleaf^!#6|c#wMake sure you have 1 empty bagspace slot before ^"&Aing this quest^(&E997^(&7Denalan's ^"%\^3's55.954,57.2^(#vAthridas Bearmantle^_#YAthridas Bearmantle^),C75^(!aA Troubling Breeze^!!C << Priest^2!>564,56.746^_#YLaurna Morningligh^!!pturnin 5622 >> Turn in In Favor of Elune^&#tLaurna Morninglight^&!m5621^(!aGarments of the Moon
.trainer >> Train your class spells^!!C << Rogue^2!>5^"#}145^_#YAldia|r up stairs
.vendo^!"Q|c#bBuy^!-kequip a|r |T135426:0|t[^"-0Throwing Knife]^'(1ldia^#+dxprate <1.5^3"'7^!%~948^&#JTallonkai Swiftroot^_!cTallonkai Swiftroot|r atop^!"fTree^')#3^!#l^#"zTwisted Hatred^&#.243^)2HThe Emerald Dreamcatch^&.Oxprate >1.49^3"'7^!%~948^&#JTallonkai Swiftroot^_!cTallonkai Swif^Y#} << !Hunte^',k^I#4 << Hunter^2"Q890,59.20^`(WJeena ^#6Dbow^%/m^6'N99^!'3Horn^!1hRecurve Bow]^"/kbBuy^#'>2382^!'3Rough Arrows]^!'Suntil^")=Quiver is full^)2C2506,1^&"2Jeena ^#6Dbow
.money <0.0285
.itemStat 18,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<2.38^&)+Hunter^2"Q^~&1^'-Y^g#G^5"H^,!D^+:8next
.^"#|18,2506 ^"5eE^!#{the^C#t.use^!"Q^""!coun^&"S^%!DWarrio^1!76.308,59.488^`6\halomon^=%0321^!#5Gladiu^##%if^!5Scan afford it (5s 36c), if not sk^!%5is step^*)l^#AP^%=%^#".^)).6^@(~3.80^.#E^8%d6,2^"DG^2%<^-!b^##e488^*#Y^"AP^A#D221,59.19^`"sKyra Windblad^!8u^@5U^%&1Kyra Windblad^'8E^55)6.381,60.139^`("annok^#>Csong^L"~^"!'^#>Cso^#CY^<"6$"5)s64^"%tStiletto^9(G4s 1^D(&94^2'U^'/3401^O'A3^,";^<&T94^5&264^"%tStiletto^&%f94^+%Y94^(%GDruid$"K&|145^!!UWalking Stick^<.G4^E#t5^<#F50^#!=^G"{4.2^',iDruid^>":5^5!t145^!!UWalking Stick^'!G^#5'^&!65^#!,^24:619,59.78^';2Innkeeper Keldamy^!%k^Y&T^/!v^(I?2159,^*I1Dolanaar Delivery^):t^#I;2159^)I0Dolanaar Delivery^*?l^-9K 10^"9981^!"}|c#lIce Cold M^!U, or as much as^-&T^(Jehome >> Set^".-Hearthstone to Dolanaar
.bindlocation 186^?:z6.676^"(/^`/:Dazalar^L.ADazala^'?.^5(L5.945,61.56^`J:Ka^"?!^H6lal^5)l6.142,61.714^_!cCorithras^!NHrag^"6s^"'L92^!Ew^%'>Crown^%NO^#W6^#"CCorithras^!NHrag^(FZ2^!'C^#EqCrown^%NO^(TD^1[1Start$#%`O^"*\Be careful as^%0F^-#3 |c#wand|^!!A^,"N |c#wmove ^!,}fast!|^!!A^,"N |c#wwill also social aggro other|^!!Ae^""E |c#w^#2qrun pas^#!Pwhile in combat ^!#Lon^!%{$"Fd=^.#A$#:b[^(7:a^1f=7.72^!Aq641^_-*Malorne^-dwT13606^"6LHerbalism^!90wis required to g^!)7 5^#6W4187^!6K^!*zroot^!90w^!"#n important^#-k^!!t soon. Y^#27unlearn it afterward^'"=I^"&Qwould r^!)7 purchase 5^#6W4187^!6K^!*zroot^!90wfrom^!+!Auc^!1CHouse^"!|,^08a^!.% 2366^'-{|T13606^"6LHerbalism^'YuMalorne^(el^*6-49,<5^!!&^(7:ssf^0-I$#h'U$"/"Ioptional^,*dend^%lLG^!#PingQ
#season 0
.skill h^%"&,1^%<gLeve^"Q=^##@^5&Gto 15 to be abl^!7W$"0%}^(E<49,5,6123,1
.disablecheckbox^`%7^#'Es^3#J^""}C^%/W^6"*via^6"iand rarely |c#pBattered Chests|r^#/qfuture^)!U^+E?49,5,6123,1^/#5<1^%Bk^:n(7.242,63.511
>>T^"%N^!Ffentinel Shaya^&+`Cast^%CG92^"WiLesse^!>Yl (Rank 2)^"!n^#4dT1359^#""Power Word: Fortitude^"!non^"3JfSentinel Shaya^*2q562^!5?^%K%^*!;^0{@^"7:^.#660.900,68^dCT^"wC^)>y^"wQ^&F4^,wC^&B:^"wC^'>,1^*hlimber^!u2Seeds^'>,1^)=~Timber^!u2Sprout^"pq^/#761.63,68.89,55,0^/#760.52,70.47,55,0^0#79.04,72.52,55,0^2#769,69.92,55,0^2Az33,67.22,55,0^2#789,64.84,55,0^/#761.21,66.28^)=0^'#l^;<Pee^#7T^%<K^!<8^/#l|r on^!6bground^(('91^'>T^'#l^(('919^6N_$"#',^"%E^%%|^/%8^5%a^"zD^##tRellian Greenspyre^'&/^"#{^%%|^5#l^+,vStarb^"|'$'sC5^3(&$#:H(^%2V^((&^+!/^"\g^.+#8.02,59.66,120^#<ovel to^((' Villag^"j&^0+&8.02,59.^!SWOpen^!6M^&|t's Dr^!44^&&7it^%&*^!%}^1{Y^*"H243^%l2^%2Vzenn^0+&6.26,58.52^_*bGaerolas Talvethren|r up stairs^&/6475^)/*A Troub^!.t^"nJ^&/tGaerolas Talvethre^'/d47^!C>^#/OGnarlpine Corru^!>O^5#c3.38,58.10^"dK56^!/,|c#wUse^(dq47^#t,Jade Phial^#:J^"2\^/#v^!Vawe^%~{^%1d2^&1Y^,(ZeekRedem^!>O$#G(@$#*4SSave any^#%n2832^"o{^!"MEgg^"}m^(@T4^%{;^."N^&G'u^#"(leveling^#%n397^"%dCooking^"%P^!!|^B0(^0)110,52.43,60^49u9^!c<07,50^4;J14^!7L1^A/`^0)110,^:"M3.3^!?u22^N"&^44~^1"B06,54.66^4"&60.17^!0G2^5"&8^!@76.32^7=Z5^!v!^&-3Zenn Foulhoof^_.gZenn Foulhoof^(<F48^*<9Zenn's Biddi^'2!oo^1,?^!!&^j"M^4"&63.3^!?u^6'M^p&I^#!Axp 7+355^!7'Grind unti^"T6 are +3520xp through^"*W 7^!tA^%Mgxp 7+321^!7'Grind unti^"T6 are +3210xp through^"*W 7^(Mk^*7u^+0H^1m[078^"Z83^`|iyral^*Y<^&2k8^)HHSeek ^'0E!^'KAyral^(Ue^6w,954^!ML72^&%1Athridas Bearmantle^_#A^0!4^))z^"8U^%)f^68G^:Ta5.564,56.746^&!=Laurna Morninglight^_#ALaurna Morningligh^!4S^#)u5621^))jGarments^%q,Mo^#85^(%.^'WE^1!_564,56.746^&!=Laurna Morninglight^_#ALaurna Morningligh^!4S^Au,xp <^&A9^2#&7^!"k948^_"C^&B1 Swiftroot|r atop^!#ITre^'M7243^+N5he ^1Aa^&"c^&B1 Swiftroot^&)V245^))JFerocit^"J,^"AW Eat^#Fd^3#;^"eG139^!YE^!!9586,1$#!#'^%#?Hunt^12c55.890,59.205^_"fJeena ^#>\bow^%=pbBuy^!B&equip a^%bG49^"bnHorn^!8sRecurve Bow^!<>b^#NMcan afford it (2s 85c), if not^0o~^&dI50^!#I^##%Jeena ^#>\bow
.money <0.0285^"g!Stat 18,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<2.38^>!B55.890,59.205^_"fJeena ^#>\bow|r
.vendor^"CubBuy up to 800^%=_38^"=QR^!1LArrows^'k"J^-%/^,#3^1OY^"&[18,2506^#IjE^!&Z^'I_^;&K^"Iu2506^*lt^"%>^>#36.676,59^d_0azala^!B*^A.A^%[mazala^'*uRogue^26l38^!u013^`_-Jannok^#K2song^E.E^%!)annok^#K2so^(|7Warrio^3&+308^"%m^`3EShalomon^=,i^%H~Gladiu^"Hd^4,#5s 36^C+c^#Gs^%;"halomon^)*w53^#&L^"*a6^@*W3.80^,!0^:'W6,2^"Ap^2'0^%H~Gladius^%&W488^+sn^!Gq^+!/^3&+221^!@F9^`3EKyra Windblad^"?9^G)!Kyra Windblad^"\i^<*G$"5't64^#O-tiletto^9&H4s 1^D&'94^<%V401^O%33^,*L^<#E94^5##64^#O-tiletto^&"U94^+"I94^("9Druid$"K&|145^!!UWalk^!nytick^<,H4^E#t5^=+V0^#!=^G"{4.2^'*YDruid^>":5^5!t145^!!UWalk^!nytick^'!G^#6w^&!6^)}|Druid^2&|142,61.714^_&YCorithras^!Hgrag^)KS92^*vICrown^%HnEarth^&%VCorithras^!Hgrage^'w&33^(CbCrown^%HnEarth^>"55.94^!T35^!ja^Z!`Ka^!e9^I.(al^1e&jewel$#Inb^'\!1438/1,854.400,9952.500,6 >>Next to a s^!"Ot^!Jt^!&H1438/1,822.200,9948.500,6 >>On^!&fs^!"Ohil^%NQ1438/1,809.800,9926.400,6 >>Next to^!&fmassive tree
>>^%"l 3^#g+l Cones|r from^!&flocations marked o^#%.map.^%f6^*,( if any^#&im is^!,.there^!#0you're unable to ^&aSthe objectiv^-wD^!I!isOnQues^!T}^7`%^!HS4$"4_`^*'h^/[g^'/L341^!gC^0"w^3*`^&%|^-%oo^"&qground^#%5They^!`#usually^"%Ted^!0C^!&6ree trunks^D#/^00P^(*H^'Y>Mystic^')<I^!#sre aren't many^!*(^'Y>Mystics|r^!2Hmay hav^!#Jk^%*E^'Y>^#;Ns|r to mak^!#>m spawn^,vs5^!"}mob^(Y?Mystic^5"i9.37,53.41^)*I^6O\^&)lhi^&)`^"jw288^!/o|c#l^'"CNecklace|r].^!pWBe careful as he can^%Lo15^"LeThrash^"pYhitting^!#F^"Lzth^!&-imes at onc^!**use 804^,z3^+!/|c#l^'"CNecklace|r] to l^"W{|c#l^)~PJewe^+y:^!"O^#nk^;VU^0".8^!zE2.06,3^3gy^3!w$#%%5^1<Mdeath^!>!>> Di^"0[re^!!V a^&-%fSpirit Heal^"wQis^!+iTurnedI^!./^"!'^#kL^"-0^2GC,60.2^_/,Brannol Eaglemo^!?-^'T2^!>LV^"T0and repair^!>*ecessary^!.8^"/?Brannol Eaglemoon
.is^!+iTurnedI^!./^"!'^4oz59.0^!:v^5mW6.5,65.5^5mW3.^!U45^7ni6,62.3^7mW7,55.^#o1$"H-*$"s6j^/!3^1)+^."o4.6^!+l84,2^3"u4.42,51.19,15^#>9vel to Fel Rock^.[Bxprate <1.5^0"q1.2,50.6^)+?Lord Melena^'<u^%/Ghis^!"BHead^%+!eLord Melenas|r^!*@b^#8_ed in^"*edifferent^")d^(8\^#s{out Fel Rock^(!F932,1
.unitscan ^)"8^&#W!^6af$#"#'^)"8^#(#^W.osubzone^!.j25^)Ub!^#I\^)#E^9q[^*G|^8FD$"CGm^ML<^##H$#%#*^",+^*#@^*,%s^!HaLegs$#HIe^*#@^@,%42.61,76.18,50^+1?southwestern^(!-^0!Z^.!242.61,76.18
>>Click^%+;pStrange Fruited Plan^!"F^&(70^((-The Glowing Fruit^U!Z42.41,67.07,50^+1?the Pools of Arlithrien^1!Z^":B^(%/^.!242.41,67.07^"@65621^+@,^#A!476^"VCTourmaline Phial^"@g^#+=Pools of Arlithrien moonwel^+?/933^%}t^;0u44.69,70.52,4^27[44.88,73.83$".*y$"?)93.50,68.42^C1TDolanaar graveyard,^"B1sur^!BWdie east^%+U^%!p, otherwise^"Bfight end up in Darnassu^#1[^<6k$".\@^"4<^_c?738^@4;^)TL^"&U^0"E7.121,61.29^`agZarri^!E2^!`z 25^!+>^"`m^!L*97^"j[Cooking]^&,S4161^(,FRecipe^%#9Kaldorei^'?/161^)2#Recipe^%#9Kaldorei^'@;arri^%*t^'6W^.D:161^0"E7.121,61.29^`agZarri^!E2^G%<^/"g^(y//^5u~5.29,56.8^aL"yanci^'vl 327^"'u^&%.5966^!#~First Aid]^'JOyanci^"v+^&)K>1.49^2h"57^!F:948^&"i^&QE Swiftroot^_!m^&QE Swiftr^"QOato^!kZ T^!bv^&(!2^)#0Twisted Hatred^*@@^##;245^*7{^<Pw^</F$"{#i^V![^1#}83,58.31^44.50.22,5^!3k^1#}83,58.31^!M~^Z#:Moon Priestess Amara^%;ufMoon Priestess Amar^!uGc#wpatrol^"!8road we^"00^%0Y. S^"[* also be busy figh^!bVa furlbog ambush in which ca^#5iwill^&\bwait^"KBe^!\9finish|r
.^!;D^+#H4,54^"Kq4,55.4,5^!S15.6^!Ko^"Y~^"Kt6.6,52.2^!S.,52^"S06^!Oi,57.0^!_k,57.6^!OI,58.4^!,j,58.6,55.4,58.4,55.6,58.4^!"~,58.6^'0d87^,>4Road to^(5O^%'E^1!j^4#|46.6^!Uk^3_eAmbush^!9D^*Sl7^/[oAmbush^##~^;t~$#Z#`$#q*"^&Zz^!&~^&-m^U&o^N?a38.32,34.36^.E/The Oracle Glad^,30^3/o38.32,34.36^&&YSentinel Arynia Cloudsbreak^_"n^8""^*Lz^--QEnchanted^J"e43,34.03^"JM18152^4JC9^"pCAmethyst^,Iw^-"o^3IL738^3I4^+#Uharpie^*QTBloodfeather Harpie^:GYBelt^&PEeBloodfeather Matriarchs^#)+cas^!ozT1360^#qFHealing Wave^#Ipnd^#J5604^"pCLightning Bolt^"Ip^"(&does a lo^!(kdamage. Try to burs^%GOa^%Oz^&I=^&1m^.#ay^"1j^*"|^#AMmob ^*"|Sorceress^"1j^*"|Fury^"1j^*"|Wind Witch^"1j^3"|^B''4.61,28.79^8T9ond^2Sw^)E%The Shimmer^"SIond^B''1.54,31.6^`A,Mi^!!2^%kqis^"-istart an escort^"Vs. Skip this^"Vs i^"D9NPC is n^"#Cr^!@>^&'O8^('EMist^'0uis^2Z7^"Wj^%*j$"f/4^""5Kee^!Ovmind^"!eis a^!~cd^"!`,^!3c^"`"o t^!15t^!3qithin 9 minute^!VG^"!:ing^*N9^!!1^%16Mis^1Z7^/#?3.619,29.819$'#*c^(*\$"!7q^&'y^.:b^-6O^A*O^&+b4^*e|^:g3xp 10-760 >>Grind until^!(Vare 760xp away from level 10 (5740/6500)^(@fxp 10-1420 >>Grind until^!(Vare 1420xp away from level 10 (5080/6500)^'mG !^#"dxp 10-2340 >>Grind until^!(Vare 2340xp away from level 10 (4160/6500) <<^#"e^ANq3^!A.8^+GW$"vg5^#!8^"">3300^)tB^"">640^'#K^&tF^4We39.6,35.5^Yy<^&tF^)We^&@@,38.18,21.6^`bQRellian Greenspy^"1b^&qZ^*OQRellian Greenspyr^'&;^1!<^%+g2^)fTTumor^"i"^("{^0.3^("h4.96,9.01^_"OArch^"%5 Fandral Staghelm^7Vh^"+_^&,M^'+M^&+h^!AS^%+WGrov^&cHAncient^'F0Arch^"%5 Fandral Staghelm^2L\^("h5.38,8.4^aKFathrengyl Bearwalker|r on^"iZiddle^"(`^&+i59^!oG^&7Coong^#,6rainer^'_;your class spell^(L-^1"(^>)}9.72,92.68,1^'S*^(##6.65,85.93^&#a^(K{'moora^_"k^(K{'moo^!PI^%!U251^)=DTear^!9{the^!!>^,#9^1KTcast 189^!1&^!6qC^'7a575^"7+Teleport:^'!>]^!GZspell 18960
.zone^!*S^'!=^1#8^&!=^!Mo1,30^b)ODendrite Starblaze|r up stairs^&+d^%(Z^&?e^((H^"&a^/!?^)(e^!e+^&+.eat^!'d ^"0;^<"P45.12,26.78,15^&''^'";39.17,27.4^ZEC^%0CGreat^!'d ^"0;^*<B5929,1
.skipgossip^&&dGreat^!'d ^"0;$"4%"^-DU^!w!you re^!@Dfast^*00$"C"G^)(u^*l"^/%I^B(M^*M3Bac^!!H^+~,^).Hhs >> Hearth^![=^#`h
.bindlocation 186,1
.cooldown item,6948,>2^#TI^)4E^0%(subzone 186 >> R^""bto^&`j^@4J$"9}e^%{Y^_|>935^?{T <<^#3P^3uC6^!dS74^'OELaurna Morningligh^`tdLaurna Morningligh^!+w^@56^,{n^2#Z221,59.198^_#9Kyra^!Geblad^)PW1684^(!CElanaria^J58Kyra^!Geb^*0L^%v6^0#W676,59.489^''Nazala^!K1^Z)!^"!j^(#M606^*@gaming^!(7Bea^!WA^G&;^6">9.9,58.8^#dg^#4s^/dV2164^"0Saming Rod^"P!on ^#m6^,Fh^*1~6063^4EJ^K"F^_!c^"!j^()G606^*)9Taming^!(7Bea^(WA^%!k^%#J610^*[9aming^!(7Bea^#SW^F*|60.900,68^+(senalan^b5'alan^*Qe^*:i^2c'^'Qb^+DNhe Glow^"byu^(7;^K!O^+(senalan^b5'alan|r^"&K517^!3q^0jO339^!&'|c#lMoss-twined^"2L|r^"%tto^#a>the^"[Q^)`W2^-kUMoss-twined^"2L^(GW^.QUMoss-twined^"2L
.itemcount^!#,^(7_^5*q62.6,72.2^',A^3pI^A+~Nightsaber St^#Go^#;uYou must right c^!iZ^!-%Pet Fram^"OCDismiss^"-&pet befor^";`can tame ano^![?on^!0>^'+B10^&Q;Nightsaber St^2FI^17I^aOS$"<*q^#(p^Q)G^)P@^6/%^6(/4.7,66.7^''i3^W'\Strigid Screech$"9&l2^%%KStrigid Screech$"G1?10^*Tc^I!M^*3wrai^!f9^-3c 11^"2M|c#wMake su^#%@have ^!!&ed^##J's Mark. You^"H'^!oUit to get a rune soon^)_6^)GY^+?}83,58.31,4^'S0^)#<0.22,53.83^2@'83,58.31,^aV%oon^)Qdma^!PZ^!&,fMoon^)Qdmar^#&Hwpatrols^!!2road wes^!kq^%C5. She^!%:also be busy fighting a furlbog ambush^!oE^!l#cas^"%?^!H&have to wait^!b3her to finish|r
.line^*#=0.4,54.2,50.4,55.4,50.4,55.6,50.6^!=[,51.2^!*),52.2,56.4,52.^!Eb6,52.8,57.0,53.4,57.6,54.4,58^"!22,5^!h}^!!88^&!28^"!28,58.6^&)+48^.4bRoa^!vH^'Jv^&Zv^0#O^-*I#sticky^/%y41.2,44.4^1&;44.2,39.8^1&;45.6,31.4^1&;37.6,28.8^"%W^+Nh^),_^#(&^',H^*,<^"'G|^!!k^!+,^"P"^"'z298^!.L|c#wAttack mobs^!v9^#'+learn^&,f40^!,YClaw (Rank 2)]
.unitscan^&*_^#*@^%&m^70u^JPe^,!C$#gNz$#V@b^4sC$%JCh^1(G^!#[Road^c<s^4sC56.381,60.13^`62Jannok Breezesong^)lg24^*M9he Apple Fa^"T}^AU>^!/a517^"(z^!/a^!/-306^!&0Slic^%=lce]^%/d^%i,^!/a|T13364^"0EPick Pocket] as well^#5Nis^!9Fed^!5-^!=\^&~!^!",^"%[^&'UJannok Breezeso^#{5^(#8label^)"~$(b8t^1.HTotM^2;s0,54.6^+.+Onc^"%7get pas^"-ffurbolg area, die on purpos^2-v^&!P graveyard^&!*^4zz8.18,21^bm\Rellia^!l;enspyr^)6:^"P!^&!iRellia^!l;enspyr^'t)Rellia^!l;enspyr^(5I^!IE^&+mumor^'_O^64q^(zG4.96,9.01^_'a^8~2|r atop^!&JTree^'#h4^+8[^&'V^(8h^!;:^9<"^%"z5^)P:Grove^%;)Ancient^'(E^8!<^=&2$"(",|r atop^!&JTree^'#h4^+8[^&'V^&#h-^#;<^@<"^8!<^=&21.21,17.72,^'AQ^("76.99,21.9^`"#Syurn^&36wHead ^"y!nto^!#)Cenarion Enclav^)+=^%8C^)/7^+80^""ySyurna^)8L^)'>Destiny C^!8)^25V^(.7^(!z9.72,92.68,1^'4t^*!z65,85.93^&"|^(.g'moora^_!c^(.g'moo^!37^&8K518^)*@ears^%#,Moon^!"S^&Hj^1E(^0H`7,41^4H(3.80,26.03^!42Kill^!FmTimberling Tramplers|r,^!FmT^'!=Mir^#Lus|r^!3%|c#eElder ^'!>s|r. Loo^!2sm^!7@thei^!8hl^"0+^*[j92^&p9Elder ^'!>^"[T^0!>^"[T^(!>Mir^)`H^%&'Spinnerets
#loop^M"/8.0,25.2^2!o2.0,25.6^2MW9.6,25.6^2!o7.3^!!S,3^2:i37.9,25.1,3^2:i40.7,25.4,3^!%U^-7*41.70^!!u2,41.97,39.03,42.20,35.71,43.33,33.27,43.79,30.65,44^!247.80,46.09,26.55,4^!.|25.57,46.25^!#A^"U<2^!##9,42.8^!#%15^(#g^&#E^)(GLady Sathrah^&'Dher^&==|c#l^'%k^%-ieLady Sathrah^#>fcan ^"8win 3 different ^%P@s, che^%dSmap^!'7a recomended pa^"PUtake^+-inorth alo^#`wrive^"'ccheck^!)Veasternmost ^"8wpoint first. Work on^1Hu^"'(^"HE^!Al a^!d6 go^&-iIf she's not ea^">H^!>Tiver ^&&{^0Ht^"'(^"HE^!Al^%d,heading^!>K^*'!2518^%&mLady Sathra^"M=^6+W3.2^!'O^4.e2,32^6.g6^")z^3.d2^!'O,55^4.e2,3^!A}5^4.e6^")z55$#N.B^8K\3^%*}^/[-^3HPon^"ZVethi^!--^%8m^/jjbe i^&af32^"aYStealth^&UEus^%)1^2!f^#,P^1!E^!(uwalks^(+*big tree branch^&!3Avoid^'J#^5!I. Let him walk passed you, the^&af32^"aYStealth^"(vand^:!m|c#wwhe^!Ob're behind him^+(S24^'oT^.!D^"(-^/"71.54,31.6^!!{^ZK|i^!(U^"!0This^"IO^"U<an escort^"Mm. Skip this^"Mm i^")HNPC^!N4^"*b^"I(^&c\^);dMi^(T`Mi^%7q.isOnQ^!!5938^2)/32,34.36^#!lE^"!M^'!w to^"&mfSentinel Arynia Cloudsbreak^+*B38^#Zk
.isQuestC^&*=38^%7jharpies^2)/32,34.36^'>aentinel Arynia Cloudsbreak^`@Ientinel Arynia Cloudsbreak^*aS^!;d^%>zMi^&7q^#Gd>1.49^!qL^5v'38.32,34.36^'>aentinel Arynia Cloudsbreak^`@I^;#I^&(<^-d>Enchanted Glade^<"l^+A`^#&!2^)27Bloodfea^!~2H^"%~^914Bel^(8wBloodfea^!~2Matriarchs^&8_^&/26052^!+GHea^!/yWave^-+_6048^!+GLight^!{;Bol^&+8ich does a lo^!5mdamage. Try to bur^"Qgm f^!/3^*&U7^%*eBloodfea^!~2Harpy^"*cBloodfea^!~2^#/_mob Bloodfea^!~2Sorceress^"*cBloodfea^!~2Fury^"*cBloodfea^!~2Wind Witch^"*cBloodf^-%Q^N)b$#<0%^7'!^*+{2$"g)@^"-1Keep in mind^".[is a timed^".U,^!<(nee^!c&t^!/dt^!epithin 9 minute^!Mh^"%;i^"lN^l/t3.619,29.819$'0,A^+:"$"(7e^.j*^-3{^A*k^&,,^"_P^&Uc^&_@^"!Q^0U8^)h_^4v4^1gd^")?Make sur^!hL'r^!h)the^"mFsid^&ay^"H=^"q" might end up goi^#?awrong way^#ug^.WI70.679,45.37^'{*Mydrannul^`-oydrannul^(2%6344^(%`Nessa Shadow^&w>
#optional
.abando^&~@Abando^4~1. Y^!.ever^"s;an opportunit^!*`^(.W^!n8her^"9a << Warrio^%(+^'":57.305,34.60^`'iElanari^!\m^#&b1684^)&UElanaria^&""Elanari^'aI168^)k%Vorlus Vilehoof^&H7Warrio^-9?^([~1438/1,1355.300,9941.101,10^'Kq1438/1,1321.500,9685.500,2^'Kq1438/1,1315.000,9632.000,1^"e!ravel towar^"Oo^,"p^#)>^/&!^+\v2,63.7^)2}^,"p^'Y`i^"2Khis^!2@Horn^*0>168^&O"^W"p^-Pu54.3^/+%^)tnfte^")h^6u2^-*o^'vU^K&&^.#=^u%O^!"~^%#N^5"p^".&/^##(/^"jk^1"~56,46.73^_"IIlyenia^!j0fi^"=pskipgossip 11866,1
.tra^!mk7 >>Train Stave^'mFIlyenia^!j0fi^(+~^"!'^(-7^+%dend
.equip 16,2495 ^#KTqu^!>8^%S05145^!7*Walking Stick]
.use 2495
.itemcount 2495^#Jb^'!+
#ah^/"~8.76^!bA8^asPiyell Skys^!-E^%8.bBuy^!#Jequip a^#75548^"[`Laminated Recurve Bow^!<ibor^(eCAuction House^!,Jsomething better/cheaper^",9llect 250^!;{^&w=^,!q
.money <0.1751^"#@Stat 18,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<5.77^.#.ssf$"s"w]
.collect 250^!;{^&w=^,!q
.money <0.1751^"#@Stat 18,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<5.77^-#.$"3"v.vendor^"+nbBuy^&`y8^"D9Sharp Arrows]^8#M^-&o^02H^#+}8,250^!9e^2+k^=%#^!+:507^*+2^"#S^>0u$"!"&^(%A^'+\7^!#~Gnarled Staff]|c#b. ^"+git at level 15^*(-030^D#O5022^)##6^@"s11.9^/2\$"A0n^&#,5^"fMQuarter^("p ^U.l^2"e1^)"K854^D";3^P!n9.44^/!3$"B,c^&#,5^"fMQuarter^="p$"G%P$"T7'346^!!MCutlas^"wSbif^!=mcan't afford^=!\^#5*|^c5#851^D%@2023^M#p6.82$"U*0$#{%!^0*0ticky^(>2851^62j^-#k^"2/8^%66^"1|^"",^/*/^""3^(S5^(",^!OJ^3D&^2%[^%!N4^+!E^!-kxp <1^)!7^)~w^''f62.68,65.5^`'NRellian Greenspyre|r^%V#second floo^2.g641^!!_Balanced Throwing Dagger^)<z94^"EB^"#ITurian^#S;^1,L6.245,54.039,-1^/'m6.374,51.820,-1^Y'Ma^!&o^'VN^#%0e^!#c^'&S^!OOoll^"#Kitems^!*ufaster^#Y)ns in Darkshore shortly:^&iwI^"+pdon't want to^!8:^!+ido^!ia, ^!O~^!i`step^"!.T13391^"?mDarkshore Grouper]^!"+13418^"<*Earthroot] << Druid^'#>12238,6,114^!*E^&#<449,5,6123,1 << Druid^'*B^&!7 Tolon^'*B^&!7 Golothas^&K555^";D^!K&3102^%{T$"p"u^!OOoll^"#K$">'i7^#Ehtrider Meat^%&,^i&F5469,5,2178^)%I$"+%Vskill cooking,<^),T^4GE64^"Yv0
.lin^(eA,60.65,66.47,61^!,/3.73,62.36,58.91,62.32,55.22,65.77,55.75,67.88,57.48,68.35,59.9^!,-14,68.14,64.34,71.36,62.2^!!K79^)";^O)BLook^!(%|c#fJaeana|r, she patrols arou^!vge Tradesmen's Terrace^)0} stack of^#0o^&&fTough Jerky^"7?from h^'(GwYou^"{P^!vEi^!'9feed you^!safOwl|r, they only eat meat^!8C^!zl's no meat ^#L0^)'k^)6Y117,15^&#MJaeana^&"z^##o^,"g35.38,8.40^`iOathrengyl Bearwalker^'16middle^"?~^&[Q593^!4w^%[@Bac^!(h^'e-^&o\^1!p^'nY00^!!6^#jbBod^">>^!mN^=)s40.377,8.54^(#6ocast^!&D^Y"PJocast^!#H^#!@610^*c?^!a%^%p:Bea^#|J^()m^"%[Go u^!9C ramp^!m*^!p[ght^#&1c#fJocaste^#,i^Yu@ilv^%cQ^,"q42.2,8.8^#0>er^&a(^!%:pet spell^'`vSilv^!d@^%#%!^#8JisOnQuest 935^/"t4.96,9.0^Z55^"DWch^")q Fandral Staghelm|r ato^"#dTree^({9^"ne^#%<Crown^%wW^!1g^(B8ch^")q Fandral Staghelm^<>K31.21,17.72,8^&o-^(!,6.99,21.9^'<%Syurn^`j5Syurna^&+UHead down in^##VCenarion Enclav^)%Q2242^)%ADestiny Call^"jz^/!38.184,21.63^'vU^/=:^t=~^''=2^+,!umor^5"_9.72,9^!Df1^'vi^*%l65,85.9^`nu^"o:ess A'moor^)p&2518^*+~ears^%&}Mo^(6~^"o:ess A'moor^'yH2520^(-ySathrah's Sacrific^"m0^/"V9.7,85.8^#EO15^%lMUs^&Es65^#91athrah's Sacrifice^!2Bwa^#s'ountai^+ti2520^&<elabel^"lc^-"T9.72,9^!Df1^'vi^*%l65,85.93^&"7^"o:ess A'^"%,^~&h^"#y^%%\^6#j^+gONessaS^!NPsong^.!S28.52,39.89
.zone^(zd^)}6hr^!8Bthe^!z7le portal to Rut'theran Village
.zone^!?A^&6{
.subzone^!?A70^"Md^/zj56.25,92.44^_&iNessa S^!NPsong^)2&34^!K{^%%\Nessa S^!NPsong^&!6Nessa S^!NPsong^'3|34^)3nThe Bounty of^(#A^*),^-&9^(S4$"=#E^*-gRe^!F8to^"!Y^)4t634^'(7^.!W^4#K8.399,94.016^_#*Vesprystus^+"3^*:_^*!.^(#A^&!cVesprystus^)!F^!/n^#!5Fl^!7"to Auberdin^'{&$"ESD$"1&%fly^(L}>> Fly^#A=^%+W^/#7]=])
