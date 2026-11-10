-- Tempo Suite · guía de subida de nivel. Licencia: Guides/Content/LICENSE.txt
local _, TS = ...
if TS.Guide.lang == "es" then return end
local faction = UnitFactionGroup("player")
if faction == "Horde" then return end
TS.Guide:Add([=[

#hardcore
#classic
#tbc
#era/som--h
<< Alliance
#name 1-6 Coldridge Valley
#version 1
#group Survival Guide (A)
#subgroup Survival Guide 1-20
#defaultfor Dwarf/Gnome
#next 6-10 Dun Morogh
]=], [=[
step << !Gnome !Dwarf
#sticky
#completewith next
.goto Dun Morogh,29.927,71.201
+You have selected a guide meant for Gnomes and Dwarves. You should choose the same starter zone that you start in
step << !Warlock
#completewith next
.destroy 6948
step
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |c#fSten Stoutarm|r
.goto Dun Morogh,29.927,71.201
.accept 179 >> Accept Dwarven Outfitters
.target Sten Stoutarm
step << Warrior
.goto Dun Morogh,29.68,74.20,40,0
>>Kill |c#eRagged Young Wolves|r until yo^#&w10c+ worth of vendor trash
>>|c#wYou will train|r |T132333:0|t[Battle Shout] |c#wwhich increases early leveling speeds|r^_%"Grundel Harkin|r
.vendor >> |c#wVendor trash|r^&"<+Grundel Harkin^0!q8.793,67.838^_%"Thran Khorman|r
.train 6673 >>Train |T132333:0|t[Battle Shout]^&"<+Thran Khorman^0!q8.832,67.242
.mob ^-!?f
.mob ^#!?Timber Wolf^)(|^6+F^2#v2,68.497,20 >> Enter Anvilma^!&Jc#wUnequip your Body Armor, Shirt, Pant^",DBoots en-route^",7^!'E^%'`hem|r^)(|^!+F^2#w69,66.377^_#UDurnan Furcutter^6%Uyour Body Armor, Shirt, Pant^",DBoots along ^!+8the Food^!,CWater in your bag^#,8need 10c total^(%6Durnan Furcutter^)(|^!+F^1!s650,66.145^_#UAlamar Grim^!0Q^"*-348 >> ^')}5817^!)mImmolate]^'0/59^)0#Beginning^'/bAlamar Grim^"/H^/"'30.79,74.48,50,0^2/702,76.38,50,0^0"'6^!/"5.57^?.pand^).i^'(U^!.P. Loot^!&P^!2|their |c#lTough^!(N Meat^",yc#wE^!'?any Cloth^"#Z^!.Eloot off the|r^!.i^,.[^)"1^%(7 179,1^Q(~
.xp 2 >> Grind to 2^@"7^*6:^o7Bturnin^%6&Turn in^25t^#'<3115^('1Tainted Memorandum <<^"8v^'!<^#'<233^('1Coldridge Valley Mail Delivery^?5`^!!8^\(aBalir Frosthamm^"+#^.!29.709^!6555^(6.^!-_^#'-A New Threat^&&yBalir Frosthamm^A)830.08^!66563^`(bdlin Pridedrift^>8N^!*hbBuy 15^%:5794^!-|Refreshing Spring^"0K]|c#b.^#)!extra^8+wif^!*Idon't^":nen^!*{money|r
.collec^!-e,15^'-Fdlin Pridedrift^T4w7.28,81.09^*40^!0Yrostmane Cave^0%G^&+|^!"Cmane Novic^!*'insid^">|cave^-+9|c#lFeather Charm^#9Fc#b^J*b^!"Cmanes^4#?0,82.6^8,j,81.2,6^2!:30.1,82.4^)/|59^&/m^-#0^/%Uhardcore^2%Dhs >> Hearth to^.,,^o+N^-4Q^;5V^&-O^#3i^%-@^*3Y^"-M^%,z^%-@^B,i^53K << Priest/Mage$%Z)/Paladin/^%J=^A-m$"B%J^>!B^&Lv$"h73^K4c^&5J06^(2?Simple Rune <<^!5cf^'J>^&5J07^*4`nsecrated Rune^('w^)!I^)B(Encryp^%!)^'!\Rogue^);B^)86Hallow^#!(^'+e^);B^!=I^+!p^4,?^,!M1^)"PEncryp^5,CRogue^);B4^(!<Glyphic^,,@^"+W^'!G8 >>^#!8Etch^#!(^'!\Hunte^'%s^39}^'Skera$"~9\^"#*^+."Rockjaw^*Feockjaw Trogg^)FCBurly Rockjaw Trogg^!7;^(DV0^%6%+Rockjaw Trogg^*DY0,^#P3+Burly Rockjaw Trogg^!!&^`S6alin Keeneye^(,4Talin Keeney^01t22.601,71.433^&*J^#)s^%*:^D)d18^)&6The Boar^&#Z^&){^)%S^<)d^3Gt22.2,72.5^"W+^/"*0.5,71.4^"W+^/!A1.1,69.^#`#^1!e8,69.6^"!'^a!e^/!A1^!MO1.6^*_|Small Crag^!"Q^,&z83^%&gSmall Crag^!"Q$"W&"^#"f^&8g^,"T^-43Mage/^#*)/^#"K^!'t.xp 3+113^!(P^&IZ1130+/1400x^1!g3.0,75.0^5<p4^%'(^4!87.7^!T-^5!9^=!A4^#'(^#-~label^(-d^\d"elin Whitebeard^(#QGrelin Whitebeard^0!45.076,75.71^)*N^!)=^N*=^)2oThe Troll^+E-^9"A.xp 4^H"J^.9e1.37,75.^!9F$"Q-V^=#B^\'PNori^,?W^#&VNori^)>z^1((98^!(4963^'8%36^)0;Scalding Mornbrew^+/v^>#B^UfATravel to^'e`^B#u$"5dA^%Ey36^*%nScalding Mornb^*%Q^(%|^)\AB^!HUBack^!Q=Mug^?gP^6"j9.175,67.45^'GEThorgas^!J}son^ao%orgas^!J}so^"n2^%Kl^!=k^%!7^(=_^%en197^(edSerpent Stin^''z^"=L^%A(^_<nromos Grummn^#!L^#;,romos Grummn^4"f833,68.332^(Ko^"AI^'+_^+A:^#ene^!E8^"e_^!mkclass spells^&#K^"DP^!Cs^\#4Marryk Nurribi^),SMarryk Nurribi^4*b0^")A66^)Qg^*(4^/D-^0!4^!mkclass spells$"#TT^1Q%^>SM^-!1^!mkCorruptio^'}z^>0,^tBf^6GB^=H.^&OL^"0[^#&0^*GP^,-=$"jT'^"nPBuy 2 stacks of^%V/38^"V%Light Shots]^'Tm2516,400^?Q6^)"5$"cWw0$"I_:^@#;!^#)H !Mage^&OB !^))3^0&t$"y;q^1w53,79.2^7FV7,79.3^7F59^!>;^7FV^C!e^3n!^"C0Whelp^-K%2^/k*^"C0Whelp^F&'^1!5^a!e^a!e^a!e^"!e^3n!^"C0Whelp^-K%2^/k*^"C0Whelp^4&'^%Ep^!C0^"#f^32f,77.5$"Z+;^>&Nxp ^!84^&Mu^'HQ^C+wrequires^*!C$"ZK[^#I?^)Nl^(I-^&UN1^!='^(I8Stolen Journal^G,#som$#Q#|^|L,$"n#8$"mL,^'N,^*}E^0M:^"[@^AP`7.28,81.09^#P,Enter^!M0^'0I^&WQ^26j8,79.9,3^31J9.0,79.0,15^11I30.6,80^+1.Grik'nir^!M0Cold|r. Loot him for his |c#l^##&^*.h218^%.UGrik'nir^!M0Cold^F)t$"M"Q^WQ_$""#T^e,.5^"+@^'G5^#*e^)+)^,*O^&*m^*a3Senir's Observation^'K>^>01^tY'^O:C$#JVV^"~)^\#ASolm Hargri^"Zy^#|oolm Hargrin^2#e4,67.^''M^%~W^&Zd^A~F^'W:9^)"<^'~G^+}+^"~)^%!)^#Y~riest^aYoanstock Khald^,W}anstock Khald^4#g60^!Q238^''M311^*NOHallow^QVv^%~j^`[kran Khorma^)'LThran Khorma^3'5832,67.24^*`c6^*)bimple^,%m^%!l^("g^*8|Simple^2&N^%!l^I"=^BA9$#%WY^#%F.^!N: <0.0025$#1Q<^OVg$"gBQ$"C5O$#&?>^_m&ountaineer Thalo^!PJ^%l-ountaineer Thalo^0QG33.484,71.841^'%H^+FI^2#b^%#z4^"9>^=#i^_#*Hands^#((sprocke^)"5Hands^#((sprocke^1ed3.847,72.236^(F-6^!*i^%#iupplies to Tannok^"!'^/*-4.32,70.95^5AN5.65,65.79,1^"!F^#97hr^!_l^'~{Pass
]=])
TS.Guide:Add([=[

#hardcore
#era/som--h
#classic
#tbc
<< Alliance
#name 6-10 Dun Morogh
#version 1
#group Survival Guide (A)
#subgroup Survival Guide 1-20
#defaultfor Dwarf/Gnome
#next 10-11 Elwynn (Dwarf/Gnome)
]=], [=[
step
#completewith BoarMeat44 << !Paladin !Warrior !Rogue
#completewith BearFur << Paladin/Warrior/Rogue
>>Kill |c#eCrag Boars|r and |c#eLarge Crag Boars|r. Loot them for their |T133970:0|t|c#l[Chunks of Boar Meat]|r
.collect 769,4,317,1
.mob Crag Boar
.mob Large Crag Boar
step
#completewith BoarMeat44 << !Paladin !Warrior !Rogue
#completewith BearFur << Paladin/Warrior/Rogue
>>Kill |c#eCrag Boars|r and |c#eLarge Crag Boars|r. Loot them for their |c#lCrag Boar Ribs|r
.collect 2886,6,384,1
.mob Crag Boar
.mo^4#y.goto Dun Morogh,36.4,62.9,45,0
.goto Dun Morogh,37.7,60.5,45,0
.goto Dun Morogh,46.726,53.826
.xp 5+2145 >> Travel to Kharanos. Grind to 2145/+2800xp killing^/"Ien-route^!"mriest
.xp 5+2415 >> Travel to Kharanos. Grind to 2415/+2800xp killing^/"Ien-route^"#Driest^0!4^B#ynext
.goto Dun Morogh,46.726,53.826,30 >> Travel to Kharanos. ^3"Men-route^0!4^4#y.got^8&n>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |c#fSenir Whitebeard|r
.turnin 42^""/urn in Senir's Observations
.target Senir Whitebeard^!!+ << Warlock^!!&^+"K7.329,53.693
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |c#fGimrizz Shadowcog|r
.trainer^#".in your class spells
.target Gimrizz Shadowcog^!!+ << Warlock^!!&^+"K7.273,53.684
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |c#fDannie Fizzwizzle|r
.vendor >> |c#bBuy the|^#1b738:0|t[Grimoire^!1Elood Pact (Rank 1)]^!!.if you can afford it. If not you will buy it later^!#K^"#!^.!L^&"f^&*7^."P8.3,57.0^!+>6 >>^'*y6^&"fHunter^0"S5.810,53.039^`%Crif Wildheart^F#K^!#;3044^'#@Arcane Shot^'#%rif Wildheart^"(&^\"2Ragnar Thunderbrew^!#K^"#!Ragnar ^(!>^2-s825,52.361
.accept 38^!"bAccept Beer Basted^'4=^d"1Tannok Frosthamm^*&eTannok Frosthamm^2%N7.217,52.195^&,W216^+,Kupplies to Tannok^&%_^"5<^1)G189,52.40^`+:Kreg Bilmn^3(1and equip a^#'t5426^!'hSmall Throwing Knife]^&!1Kreg Bilmn^&%_^%5<^Z")Hogral Bakkan|r inside in the backroom^&")Hogral Bakkan^2%(563,52.608^B*Z^%!pMag^`!dMagis Sparkmantle|r inside upstair^'0>Magis Sparkmantl^3%)498,52.076^B*Z^%!p^#;s^_!cAzar Strong^%&L inside upstair^'0>Azar Strong^8&/59^!%m070^B*Z^&#A^"2m^`&Qxan Anvol^&":^(%Hxan Anvol^38242^"+}0^&.(562^!=_^#-tGarment^!Cqthe Ligh^"/g^(=t>>Use Lesser Heal ^!3~2^!)mthen Power Word: Fortitude on^"%uountaineer Dolf^(,VMountaineer Dolf^32&05,54.568
.^%<, 5625,1^'#B^"2m^`&Qxan Anvol^&":^(%Hxan Anvol^38242^"+}0^&+u^%&0^%1`^3%~^P(B^98E^""b/Mage/^%<&^\"YInnkeeper Belm^/!jInnkeeper Belm^3!I7^!(K523
.home >> Se^!9M^!%Hrthstone^!1L^'4N Distillery^20!s much^#/\2815^!/OIce Cold Milk^"9sas^,9j|^"@K^!8pMage^%8m^!HM^!<"^\"YInnkeep$"E%O^(B#rior^a=Qanis Swiftax^'1N^(;panis Swiftax^31!360^!3&4^S0\^%Mm^CG~5.8,51.8,^#Du^&G>the Blacksmith^&".Gnome ^#Ml^a=Qawn^!5;mwyn|^!!n^7;\321^"F)ladius^';#^'!+mwyn
.money <0.0536^2"f29^!#f^!-w^&SK488^(/YDwarf^q!vmwyn|^!!n^6;\2401^!)Q^"LGAx^(;%^'!+mwyn
.money <0.046^1Q&5.29^!#f^!-w^&SK491^(/Y^d:b^'!+mwyn|^!!n^7;\641^";=tiletto^';#^8#T0^J#74^)5T^e;|^J!m3053^!!8Wooden Mallet^'!+^7#T631^I#63^("d^*[`/^f;}Tognus Flintfir^!LJ^#!(Tognus Flintfir^1*|5.3,51.9^0*W|T1362^#!:^').ing]^"%{wThis^"Q+allow^!5,to make^"(:24^"Q|Rough Sharpening Stones] which increase melee hits by +2 Damage. This is very significant early on|^!cf^-cV|c#wThis^"Q+allow^!5,to make^"(:25^"5GRough Weight^!2as] which increase melee hits by +2 Damage. This is very significant early on|^)cf^eK3harek^#/(ton^*"/harek^#/(ton^1!o6.021,51.676^&=y40^!/:^#=fTools^!beSteelgrill^5Z-9.426,48.410^_#@Pilot Bellowfiz^%,'wDon't^!do any^!bwYoung^""7^!iu^)bh^("HPilot Bellowfiz^'Qj17^(!ZStocking Jetsteam^d#EPilot^"'?gea^)P=Pilot^"'?gea^1FM9.622,48.612^'Qj13^)!Zhe Gr^!Wdd De^e#FBeldin^(!D^("HBeldin^)!D^.!350.443,49.092^'fo^"(Y^%EY^7(J#label^(pK^_"GLoslor Rudg^)&<Loslor Rudg^0)*50.084^"'}^(I~541^("kAmmo^!(ERumblesho^'IK^%,;^%<&^1p)^";c^'1,091^_"GLoslor Rudg^!&<^-!150.084^"'}^!'n^%1{^#1g470^"-SMi^!-@Pic^#A9^#aO^".Qd^#1g^5.<^'6L901,1^3&)^;#}^2"B1,50.3^`#9Yarr H^!SD^'/@^&4F^'4<^,!l^'7<Yarr H^!SD^"/#^;#}.cast 258^!'W|c#wCast^%!@02^"1QFind Minerals]^5B%^2#d^#vf^)vB^0,M^7ujFu^!*L^&MT317,2^"n<^-,M^(fN^4w0^/"B2.0,50.1,7^2zv51.5,53.9,7^2zv50.1,53.9,7^3zv9.9,50.9,7^3zv8.0,49.5,7^3zv8.2,46.9,7^3zv3.^!gh5,7^2zv52.0,50.1,7^2zv51.5,53.9,7^2zv50.1,53.9,7^3zv9.9,50.9,7^3zv8.0,49.5,7^3zv8.2,46.9,7^3zv3.^!gh5,7^2zv52.0,50.1,7^2zv51.5,53.9,7^2zv5$"t#T^1!5^&!A^1!5^&#T^:#G^:#'^:"b^9">^`)Z^()Y^*|[and^!)Q^,|/^7)<T133970:0|t|c#l[Chunk^!Y7^!m/Meat]^'"!l^&!l^!t"^5.o+^..T^+.l1^".[+^&!l^".[+^,!s^(3n886,6,384,^!3amob +^&!l^".[+^,!s^?.C^+/i^!t!^j"7c#l^&!l^!t"^".o^#3j886,6,384,1^".[^&!l^".[^,!s^?.C^p?O^6=|^;Es^%?S^#CY^&y+^.CH^'A\8^(=1Evershi^/7,^C[W6.^!wC1,20^2*=^*`s^yb>^=cW396^"7PFreshly Baked Bread^7b}^4a@^9f1^B[V6.^!wC1,20^2*=^*`s^yb>^qjE^8#N^C"y2.38,55.28,4^,cp^3H3^/"?2.2^!2O68,4^3"C1.07^!FI4,5^3"C2.2^!2O68^),,Wendigo^)+s^".6Wendigo^:+TManes^&KJRemember to keep an eye out for^%AP56^"}iCopper Veins^!#lw^"Otyiel^%A!5232^&/.^#S"^"O||^!+<wso^&#dcraf^%=<^?Z&^4Wj$"Q"V^:W/^(Uz^)3|3^%0g^##0^)AC^##0^5%h4.13,56.95
>>Open^!iZ|c#p^!IjCrate^&#(i^!";^!"l^'Ia's^!Ik^*4I554^%d/^&Kf^&B@^Z(tHegna^)Ic^('%Heg^+!=^0#T0.6,62.6^5*q0.682,65.13^(|0^#On^%4*^9O`Hunte^v"(^.#Q0.682,65.13^*MM^0hl1^"LbOrnate Bl^"szuss]|c#b. Skip this ^!0'^#L|can't^#-! i^!!0^&6o509^"%"^&h*14^)!-^+!=^@G"xp ^!4/^&zw7^<Hh^1>T4^!Z6$&,BL^ANQ$"n=q^3W#$#MB5^,Vz$"Mf5^&@`^!dT^&bF^186^LZD^(`J^+Zp >> ^!1B ^(cK^=ehera^:/7^,**som^!/7^!%N^"/-nearby mobs to 8^,~=.xp <8,^`aaHogral Bakkan^&@7 i^"6Kbackroom^'/wogral Bakkan^2AK563,52.608^0v5your class spells^.{f.xp <8,^`aaAzar Strongh^!`.^&@7 upstairs^&#"Azar Strongh^!`.^2AK59^!G*070^J#@^%KP^g"fGranis Swiftaxe^(F-^#!NGranis Swiftax^1v[7.360^!#G46^J#@Gnome^&KQ^\"[Grawn Thromwyn^%Ai^57932^"6|Gladius^'f4Grawn Thromwyn^)5}536^0!65.290^!GK9^)(,488^(~~Dwarf^&KQ^\"[^J#\240^"#*^"4OAxe^A"z46^1@.^5":9^%A~^',j^\!b^K#\6^#oBStiletto^A"z40^1@.^5":94^(!}^%*<^\!b^J#\3053^!#)Wooden Mallet^A#\631^I#33^("a^*3B^%3w^CQ3$";TTup to 20^BV\^.3E^0SHup to 10^BV\^)0;^<Uy^@<L^4Q#3.0,47.4,6^2F,39.^!>V9^4!837^"lC8^4!834.577,51.652^-Wewar^!AlfTundra MacGran^"(b^&B)^#AY,^!Ak^#FK^&AoWolves|r en-rout^'=`^3"#^\&/Tundra MacGrann^(<GTundra MacGran^175^<!@39.^!>V9^4!834.577,51.652^(>#2^(=tTundra MacGrann's Stolen Stash^Mg6^3!Y35.2,56^7#46.^!-G0$"Y'V^yjq^Z#|35.2,56.4,10^3"k6.^!-G0,10$"!"k^B!F30.5,46^!{?^+f\Brewnall Villag^(%pMage !^"jZ^1!M^\%IKeeg Gib^!#V^0!8453,46.005^,04wV^"01trash^(#UKeeg Gib^'G:^DjZ^\%IKeeg Gib^!#V^0!8453,46.005^@1.^4h*^&#SKeeg Gib^#f=^\%IRejold Barleybrew^(%WRejold Barleybrew^2"~190,45.726^(Me^!K.^%MQ^'Od^')/9^()#A Favor^!TA^'Od^')/5^))#he Perfec^!N4u^"[}^_!cMarleth Barleybrew^(%WMarleth Barleybrew^2"~186,45.531^()0^!'z^#(}Bitter Riva^#CZ^%ct^!U,^/"}1.5,3^7/f28.3,39^6/e28.7,43.7^4-E25.8,47.2^=!A^53=0.0,51^79E$"."2^=!A^53=0.0,51^69E^&!J^)2F^!)%law^%b@^"23Elder^*[Q^&2&Snow Leopard^-`A^#dCb +^!)%law^/_y9^&`0Elder^+_B^&_n9,3^#\kSnow Leopard^%%a^&2CElder^W[Q$&_)e^(";^'c&^-"K$"K/!89^"4,5^(4%^!3P^&uL^;3C2^)0uReturn^!:f^&gm^"z2isQuestTurnedIn 384^"b_+4360 >>I^"qlhave already turned^%`Oquest Beer Basted^'(m, g^!a~until 4360+/4500x^0z/$&*(K^#'l^!'L3735 >>^"hw^"&S3735$&D&H^#7Psoftcor^0b530.3,37.5,^!'E Ru^!'|here.^#7Psoftcor^0b530.9,33.1,^!?tRun^!C2he mountain nort^%H?^7!;32.4,29.1,^!?tFollow it^#C2her^"GB^9!=33.0,27.2,15^2"E3.0,25.2,15^&"EWetlands,11.6,43^+MTWetlands,11.6,43.4,0
.deathskip >>Keep run^!p"straight north, jump down^!7zdie once^!,zGeneral Chat change^!n`Wetlands, then respawn at Menethil Harbo^#0D^'!<^6H8Wetlands,12.7,46.7,3^!!TSwim to shor^"GB^.!=Wetlands,9.5,59.7
.fp Wetlands>> Ge^!;s^-"f fl^!#gpa^&'K^0"Ahs >> Hearth to Kharano^#CD^.&,$")a{^(d;^&I!00^!HsRhapsody Malt]^!I3and^'i8800^!HsThunder Ale]^,6e2^(bv686,1,311^9_%^EbC779,52^!|96^1&/47.644^!mj55,3,0^_67Jarven Thunder^";:^!*J^&w\^#:O0^*LUDistracting ^"!/^&#4^+!/^!:{^6&w716^!!~96
>>Click^!'s|c#pUnguarded^%!) Ale Barrel^!;6^%:O^"TP^#:A^+IG^'Ia^!}}^.9p^#J8^e<3agnar^%!)^";: out^*u:Ragnar^%!)^3:{46.825,52.361^':S84^):F^28[^0YG^!Y+^&Y6^-|j^*|JHunt^2w<5.810,53.039^aq3if Wildheart^!&1^?{`^"{b 5116^&{VConcussive Shot^(ocif Wildhear^"QK^#l*^!Wj^/!37.327,53.69^`,[Gimrizz Shadowcog^(A?Gimrizz Shadowcog^B{c^"{b 578^!\e^"{S|T13618^"oyFear]^)ne^!Wj^/!37.273,53.658^`q3^1#[^/_?the^%qY73^"qMGrimoire of Firebolt (Rank 2)^"14i^"E5can afford it. If not^!E4will buy it later^:#I^+{}.xp <8,1^_!dHogral Bakkan^&1j^%Dybackroom^&#GHogral Bakka^1l,7.563^!,l08^B#-^-yE.xp <8,1^_!dAzar Stronghammer^&1j up^&.!^"#D^.!M^3#99^!8\070^J"v^).Z^c"8Granis Swiftaxe^(zq^#!(Granis Swiftax^0>H47.36^!k:646^J"vMag^i%jMagis Sparkmantle^8!<Magis Sparkmantl^0>H47.498^!k976^I*#1^#bZ^'/>071^!-3Polymorph^'/(^#ny^i#Ixan Anvol^/%hMaxan Anvol^3%C42,52.19^G'A^2!z18^"%,1^`:mThamner Po^"8#^!!.3273^!!&^&/>5966^"/1irst Aid^'jNThamner Pol^&#YGnome^&&o^a&[wn Thromwy^"u(^&=Ind equip^&Bp532^"'kGladius^'"Y^+!E
.money <0.0536^29~29^!%(^!%o^&B<488,1^&"BDwarf$"0"4^'Bp40^"'kLarge Axe^'"Y^+!E
.money <0.046^1A05.29^!%(^!%o^&B<491,1^,1j$"'"+^&Bp564^"'kStiletto^'"Y^+!E
.mone^##T0^J#K4^("z^%5-$"0"g305^";"Wooden Mallet^;!?^"#T631^I#J3^("z^#&G/^!"m/^%5-^wJ:^<J[^6w}3^%wa396^"9%Freshly Baked Bread]^(2c/^#7T^5!w15^E!Z^&;'^7Mt^'3B/Mage/^%@d^y#9^3Mt^b";^5~O^cHpSenir Whitebeard^(=wSenir Whitebeard^2GJ726,53.826^&I>287^(I2Frostmane Hol^&oz^Z#7Pilot Stonegea^)DHPilot Stoneg^!y=^."O9.622,48.612^(P8^"6=^#MFThe Grizzled Den^d!hPilot^'ms^("pPilot^(ms^/"P9^!TT48.4^"7>c#wChoos^!\K^&/&37^!%#Camping Knife^!E(wreward. Save it^!nE^#DL^(D&^%MV^"n-^%MG^6m}#era^)G9^\!bRazzle Sprysprocke^"K*^%N7zzle Sprysprocke^1[j6.005^!'.37,1^2i?45.846,49.365^&))41^!MS^#(uOperation Recombobulatio^#&Y^B[}3.1,45.0,2^2i?42.1,45.4,^#"sravel to Shimm^!Vndge. ^#futhe arrow^!2Lr^/ge^5=Y0.^!ug3,5^2i?41.5,43.6,5^3i?9.7,4^!i)^2i?42.1,34.3,5^3i?9.7,4^!i)^2i?41.5,43.6,5^2i?40.^!ug3^0f-9^"!_^7!w36.0^!buKill |c#e^'.eSeers|r. Loo^!gum^!*.their |c#l^#%Fweed^%8Pl^#%Fweed|r^"Pflso be looted from^!`J^#%Fweed Baskets|r o^"N_ground^)d[15^%~K^'.eSee^"iK^!ZoMag^"Z[^3S~38.51^!V>927
>>Open^!`JMacGrann's Meat Locker|r. Loot^%*1|c#lMacGrann's Dried Meats^%8PwWait^#tK|c#eOld Ic^%/e patrols out of^!#yCave. Once he patrols out of^!#yCave^&Pjenter^!%'loot|r^!`JMacGrann's Meat Lock^"P8^'dY12^(<v^*8|^>%'^!0nas^!!M^3Kz^!0>on^"!L^-"U^%NT^#0pas^!!M^.[:^!0>on^"!L^-"U^*/6^m#a^(!,12^#<v^`I'undra ^%!E^(.2Tundra ^%!E^0%(4.577,51.65^)2y^"[F^%2eundra ^(!EStolen Stas^"e.^%NU/^#9&^%%/^A2C30.453^#3U^_#LKeeg Gib^!"Y^6@20 mor^%6Y^5<h^%"TKeeg Gib^"0a^)@E^#?G^#@:^A2C30.453^#3U^_#LKeeg Gib^!"Y^*=.wV^"=-trash^("WKeeg Gib^e8ERejold Barley^"j-^'4*ejold Barley^3oV30.18^!4&725^((n5^->WPerfec^!?5ut^(8t^!>Y^#8c^%72Stou^"kS^aY6^!q!^#!(^,!=^#q#^#!(^3oV30.186,45.53^(o3^"q;^/;L^*q#^-;+^.#|27.2^"3e6^23a24.8,39.3,6^23a25^%~t6^23a24.3,44.0,6^23a25.4^"7H6^23a25.00,43.5^*3>L^!IL^![.^:8~Gears|^"4D|c#lCog^+0Z412^"~5^#0Q4^!0I^!7@L^!IL^![.^'#Q^!a=9^*u39^G>=24.509,50.831^#=AE^!4G^1FK^0+0^(!,^(FKeadh^!tw^+0Z287^/7CHeadh^"tw^"#Phardcor^%2=Drop^!{a to this loc^">Sto explore^,FL^!l>there are mobs below, clear a^!7W normall^"P/do NOT drop^!{a|^0E)22.8^!zH16^(0V287,2^-{z^1&4xp 10-2325^4BH24.5^!%e,4^3(E2.1,50.3,4^3(E1.^!o[9,4^5).5^!%e^2(D2.1,50.3^2(D1.^!o[9^5?5^[#l^){txp 10-1400^-#1^1&4hs >> Hearth to Kharanos
.cool^!"qitem,6948,>0^%6?^'#+^BD/^)Lj,15^,C7Kharano^'p7^%#4^;KF^2%u^+Jm$"6Lc^#0k^#JT^%0[^<JE$"OU*^#0k^#SH^%0[^,+D^&SP9^!0b^#2dThe Report^'p7^#7%level ^aja$""~c^%"@2^"tv^#"2Roa^!2JSalv^(%L^1_D$"ip~!$#`(*^:.O5.810,53.039^(l'if Wildheart^amSif Wildhear^!!|^#'<6064 >>^%)Taming^!()Beas^"?*^:.O8.3,56.9^#6MU^*\y2164^!%6Taming Rod^%J@^"lGc#e^"qECrag Bo^"ak^&1B6064^&9?^!qDCrag Boa^/0w^1#510,53.039^amSif Wildhear^"!|^"!U6064 >>^&?jaming^!()Beast^(l'if^('8^'&68^\&+9.4,59.4^W%=Snow Leop^#0i^(#H8^&#<Snow Leopar^"=e$"H"|8^F!J^('8^'&685^Z&*50.4,59.^%QH^O%6^!P1law B^#mb^)&+^&_a^!P1law Be$"O*&^!"I^Z#,6^("Grain^3":^#Oc
#sticky^2;?^"y_>0.1030
+|c#w^"Di^"[hyou have 10s30c, then^!e&into Ironforge|^'*%^%Oc^6%Z7.58^!ad^5?L50.19,40.79^)f"Ironforge,14.90,87.10,4^,@a^&!8^3'A^'!870.86,85.83^&%KBelia Thundergranit^!H@^Y&jBelia Thundergranite^+%{6^*Q`^?#y^-!>62.237,89.628^_&nBixi Wobblebonk^&7Her >>^"76Throw^'{JBixi Wobblebonk^.#f^-!>62.375,88.67^`&oBrenwyn W^!!gsteel|r^"N+stairs^".M^!`F^!-y^!wS4^"g%Balanced^""bing Dagger]^!M!equip i^):c^&!*^!!gstee^'<U^,)1^AG153.5,34.9^4S_52.90,35.62
.zone^((S^!Ooxit^,'e^`;Zudra Amberstil^"=@^#:[udra Amberstill^/(Z60.1^!>8^4nJ63.082,49.851^&++314^(>vProtect^%%KHe^#1W^BG262^!v..3,14^2"?2.^!"&4,10 >>R^%wkis par^&ng^<wa62.6,46.1^)OIVag^!cP^#Ythi^"Yihis^!YJFang^&obThis quest is difficult. Find a^!qap^!Yhhim if needed. Skip^"Ty^!&Oif you're unable to find a^!qap or solo him^(obtch^!!Uvideo^"T8 befor^"nYattempt to k^%OEVag^!cP. It^!nSbe soloed on any clas^-ja^&7fVag^%h:^s#t^)~c^#-C3052^!-8|c#fColdridge Hammer|^#quas your reward. Don't worry^#%. can't^&,q yet,^!#3will ^"I*2H Maces very soon!^&qU^"/!^G)n^+(}^&dy^!(d^%1G^_(U8.5,54.6,6^,3bGol'Bolar Quarry^5&|8.379,54.492^_"'Cook Ghilm^'I.25^&SD^#Hu39^#spCooking^'HYCook Ghilm^5&|8.6,54^"@A^ZpPazan Mogo^"oH^.sE^%(#968^"Nlreshly Baked Brea^"?tb^&+J^*&M^#q5^/sF^%(#968^"Nlreshly Baked Brea^"?tband^;s&^!s<^&+J^"&M!^#&G !^"Sn^&oCazan Mogo^f)1Senator Meh^!lfnehallow^'gIfForeman Stonebro^!kb^%m&3^)lz^!m9ublic Servan^'=5+Senator Meh^!lfneh^!"3^3(*71,55.969^(!k^!Qz^&!Yose Blasted Troggs!^0(*9.084,56.330^'!>^.""^4(/70.7,56.4^4@E70.62,52.39,25^13_70.7,56^!JQ^&2LRockjaw Skullthump^!dv^%",eRockjaw Bonesnapp^-dv43^&ll+Rockjaw Skullthumpe^*m/33^%/3+Rockjaw Bonesnapp^%j/^\#,^0""^&",^0!4^#"3^'S(^"'F^'{3^2'7^7&\^>'"^#!(^"([^*{3^,(G^<'q^>(8^(sO^.'!7.1^"L6^"j.^*s@1^#j#^\"GPilot^#3Pfoo^)>\Pilot^#3Pfoo^00j83.892,39.18^'`g41^!sA^((TLost Pilo^&zNClick^!1/|c#pDwarven Corps^!CP^.%O9.672,36.17^'1S^#"4^)&_^("!^'"<^!iD^#"-A^"!{'s Reven^'B\^&+,Mangeclaw^6>2Cla^!('^.!G8.97,37.14^*zn^&pUMangecla^#%Z$"O#q^#!(41^*iDA^"!{'s Reven^fB\M^#>oeer Barleybre^"('^""wM^#>oeer Barleybre^0'479^!A(.7^4F|8^!EU3.5^41H86.278,48.812^(#/^*,[Shimme^!+au^)'V^)FGStou^!AjKadrel^"J.^B<n86.203,51.260,1^'1FLoch Modan,22.071,73.127,20^,<:Loch Moda^eq(^)!PC^!L{flin^)#n^)!PC^!L{fli^&,<Loch Modan,22.071,73.127^(lU^)FGIn Defense^%DqKing's Land^"nZ^#!:Loch Modan,23.233,73.67^`i/Captain Rugelfuss^!u%^"tuunke^'#JCaptain Rugelfuss^'"e6^)."The^"4) Threa^#/C^+&lHonorStudents
.line^)!~36.72,41^#,k24,43.19,37.33,45.63,36.77,46.2^!OV19,46.88,32.67,49.71,35^!ZK6.88,36.77,46.20,37.33,45.63,37.24,43.19,36.72,41.9^`@/^)#@^#&{^%FH^*#g^#&{^"b!wpatrols^!"=r^!sphrough Thelsam^"ak^&'e^*Cm^.''^''=^!Vh^%szat Catching^&"e133^)5W^)"`Stormpike's Task^2*C^*,t^\#bVidra Hearthstov^"_q^"'NVidra Hearthstove^/(~34.828,49.283^&!*4^*zz^&") Blood Sausage^#)'^6,f^)&?4.757^!w,1^`\mYanni^"!b^&ew^.D0^&YY363^"h6Small Brown Pouch^.C-^&'QYanni^"!b^"e1^&wTPaladi^%{H^)#T5.534,48.40^!sg^Y#7Innkeeper^-&:home >> Set^"QW^&%zn^!V*^&%3^&!SInnkeeper^*%{^"#vlabel^-,N^!!&^)#T7.17,47.94^(}|^)#T7.019,47.806^abgock^">*seeke^!(w^%k#38^)-&^!,M ^',H^&`pock^">*seek^%Aj$"_,?^/%j^("M^38`^)!9^38`^)!E^38`^)!Q^38`^)!a^38`^)!m^(nk^,"[^#!M$%P14 << skip^9y5+^"J6mobs^-wYat least 33 Silver worth of ^"wtand ^"01abl^31i^&"{^*gUElder Black^!|)s^&F(the^"Ezthei^!#=lBear Meat^!#\^'F:^#!8 Boars^&F(the^"Ezthei^!#=lBoar Intestines^!#\^&F:Forest Lurk^!OZ^#F&the^"Ezthei^!#=lIcho^#|Kllect 3172,3,418^&Nv^%!9 Boa^!O)llect 3173,3,418^&NvElder Black^"|).collect 3174,3,418^&NvForest Lurke^%c,Save an^'Wf70:0|t|c#l[Chunks of^!"S^!%U]^#*7to use^!#6leveling^3cV^!*5lat^!0e^"!L^"h2go ou^!n&^!3>way to ^&K:^!l-right now. You'll come bac^!*t^'+g^!gF^#}~^B7Y23.85,17.92,1^*DFn^!&{to^!*)Algaz Statio^&mqrou^1Aa4.764,18.3^m=E^&(K^()i^%(j^%)T^;(Y^'(q^)8)^)(KOrde^'0b30^)0QFilthy Paw^'63^2"0^##wsolo$#C#j^0.4^&!T^#&!softcore^2%zdeathskip >> Die^!,grespawn a^(=v^##wisQuestC^'Q4^`<~^o?#^&5c^!%J^(Z}^9Ct^">Q^*2B^Z"TThorgrum Borrels^!,)^%!_Thorgrum Borrelso^1@l3.938,50.954^&&4^%<S^%&"^-<C^&<[91^)5-id^!?-Ironfor^%Up^/!A3.938,50.95^`@IThorgrum Borrels^!,).fly Ironforg^!?EFl^!,lIronforg^'kCThorgrum Borrels^%*}^\"VGolnir Boulderto^)(qGolnir Boulderto^%(Q^&"1,51.521,26.31^'c?^%%3^%%S^/%#^(Bl^)+ZGry^!8Turde^"!i << Hunt^&4_Do NOT fly anywhere^"3?^Y!_Gry^!8Turde^)&IGry^!8Turde^%&,^&"1,55.501,47.74^'ZN638^*(&Gry^!8Turden^)%<^)nSReturn to^"B;^d!h^%g,Barin Red^!E?^(&H^%g,B^*!B^.#K43.64,50.63^)Cv^'#D39.550,57.49^'m|2^+&tThe Report^"-O^({)^`I[uliwyf^%lqnd^&95Equip the^%:@052^!9L^"~%ldridge^#en|r^"9@now i^!8{ didn't earli^"Hg^%H7uliwyf^%lqnd^.#K61.181,89.514^#}per >>^"}`2h Mac^#-P^!L}$#h&!^(#q^#G0^0F~Perform a Logout^!G0 by jumping on top of on^&e8Gryphon's heads,^!7Mlogging out, then^"?\in
.zone^!7Z^'"31^!!&^.":78.00,52.00,5,^!Jkc#wEnte^!CL Deeprun Tram^a#HMonty|r o^"c\middle platform^(8Hnty^'!M66^)2=Deeprun^!H>Roundup^!!&
.use 171^!lM|c#wUse^)&e94^"&T^&H=er's Flute^"&7on^"A/eDeeprun Rat^+zl6661^%B%Deeprun R^%bj^`:L^!%6^-#v^%)M^##[^%)>^1#K.timer 11,^0#K RP^)#g^)(zMe Brother, Nipsy^7Eyzone^">kwind City^!)Bak^!"|^!&& to^">kwind^#&>Leve^!M2r^#"v5966^!"jFirst Aid^""N^!-N^8GH^&_< while waiting^%J+^(&&c#wYou will^!_:^!Fk^#"v5966^!"jFirst Aid^""Nto be 80^!GVa quest^"M(vel 24|r << Rogue !Dwarf^d!jNipsy|r when^!2Yget of^"-OTram^#W?^%!-^!#Ws^%+*ce^!,/^%*w^(F&^%&c^&En^.&O^%'o^(&D^5&&^",0^'%U^d<Erimand Elmo^!0|^'0#imand Elmor^%5Z^&%UClassic,51^!f{12.091^'H55^!w#^0E5Deliver^#&@^\!nFuren Longbear^)e-Furen Longbear^%2)^&%UClassic,58.091,16.55^'/I^%E=^(_;^,K%^%4KPriest^7Qe^.!P42.51,33.51,2^,|-th^*&Dathedra^'[cPriest^_"kHigh Priestess Laurena^(!vHigh Priestess Laurena^5!Y38.54,26.86^)7_ ^"7O^!S[class spells^&!2563^*_@Desperate Pray^#eb << Pries^%QO^.!P38.62,26.1^`a6High Priestess Laurena^!%3^!#81390^"'y^!#8^."d^<%0^n@;Ils^!%4^3"?76.0^!I}14^)gt^.":80.22,45.3^*iJ^.":78.50^!hg712^C#F^%Q46^*Q+A^%@4's^"#:^!dP^%nUlsa Corbi^'Ec^%@3^G'E72.878^!Fh82,17^&A(^.":71.7,39.9,1^!,u^'7}Taver^'Ec^f&}Harry Burlgu^+.gHarry Burlgu^8.I74.24^!p{24^'Q/^%#8^%)e^3#)^'#?^)j:Bartleby^"=orun^'@<^gF,artleb^)9ZBartleby^6!f3.787,36.32^'TU16^+Y[Bartleby^"=orun^(Y064^!,b^##0Beat Bartleb^"/`^)"T^5!e3.787,36.323
>>Attack^!A!^'#A. He^";bsubmi^!:z1%^(@j1640^%@Y^6!k$"N%'^""!^&"G^*!o^'",65^0%V's Mug$"q(&65^1"K's Mug^)!clock^H)D29.2,74.0^)T2^.!227.2,78.1,1^"!}^&8jThe Slaughtered Lamb^!K0go downstair^*SD^!!P^4!826.117,77.225^_#eUrsula^!;w^#Tv^A6J^""jUrsula^!;wn^"`D^)!Y^4!825.25^!1*9^`=uaki^"?CDarkbind^"P=^&%>^*Z(S^!3< Caledon^'=!aki^"?CDarkbin^%9c^_#eWoo Ping^(*9Woo P^!2E^4@}7.129,57.698^/W&1h Swords^&GE/Ma^!e(^,W"Staves^);}^-W#1h Swords^!'IStaves^*%#^0W#Swords^(+:/Palad^(66^!G: Paladi^%U,^/@w2.623,65.70^`i@Innkeeper Alli^#eNhom^!e;Set^"%Q^&j[n^!bj^'DL^&6Gnnkeeper Alli^%di^&GE
.^"|}<0.200^6(957.547,57.076^_!cGunther Well^*a<Gunther Weller
.vendo^!,5|c#wBuy a^%Nd34^"NWCutlass^&Os e^!b0it ^%,-Main-Hand. ^-b1564^"O_^!atraftsman's Dagg^'aafrom^%aB ^%,-Off-H^"b=^,"I^6"+32,62.08^:.s58.362,61.67^`s=Thurman Mull^"3Hvendo^!,5|c#bBuy a^%Nd425^!NVKeen Throwing Knife]|c#b. ^"b1it^&Ly're^#N*11^*n}urman Mullby
]=])
TS.Guide:Add([=[

#hardcore
#era/som--h
#classic
#tbc
<< Alliance
#name 10-11 Elwynn (Dwarf/Gnome)
#version 1
#group Survival Guide (A)
#subgroup Survival Guide 1-20
#defaultfor Gnome/Dwarf
#next 11-13 Loch Modan (Dwarf/Gnome)
]=], [=[
step
.goto StormwindClassic,66.277,62.137
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |c#fDungar Longdrink|r
.fp Stormwind >> Get the Stormwind City flight path
.target Dungar Longdrink
step
#completewith next
.goto Elwynn Forest,42.107,65.930,100 >> Travel to Goldshire
step
.goto Elwynn Forest,42.107,65.930
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |c#fMarshal Dughan|r
.target Marshal Dughan
.accept 62 >> Accept The Fargodeep Mine
step
>>|Tinterface/worldmap/chatbubble_64grey.bl^/"`William Pestle^("<William Pestle^3#T3.318,65.705^'""^!#u^#!oKobold Candles^!!S << Mage/Rogue^F%Q3.877,66.546,9^(#tupstairs in^!&7Inn^!!S << Mage^I!M^/"`Zaldimar Wefhellt^("<Zaldimar Wefhell^4%?3.25,66.19
.trainer^##tin your class spells^!!S << Rogue^I!M^/"`Keryn Sylvius^("<^*!9^7&'2^"*57^F"S^_!}Remy "Two Times"^(!,Remy "Two Times"^6*P40,67.254^&&v4^)&kA Fishy Peril^&&v47^(&jGold Dust Exchang^e(PMa Stonefield|r and^!!>"Auntie" Bernic^!,1nefield|r^&&v88^(&jPrincess Must Die!^&!*+Ma Stonefield^2"w34.660,84.483^'"+5^(!}Lost Necklace^'!\^8"H^5!C486,84.252^d#LBilly Maclur^)-TBilly Maclur^6-:131,85.722
.turnin 85^!'=urn in Lost Necklace^'"+6^)!}ie for Billy^80S3.154,89.625^a#Gybell Maclur^!-T^#")106^(!}Young Lovers^(/4ybell Maclu^%0U^\#FTommy Jo^-)b^0#d29.840,85.997^&%Y^#"?^%%H^+"1^%"F11^("<Speak ^!2SGramma^&"%Tommy Jo^*'e^6#j^+'@^\!b^;)q>>|c#wSkip^!1jt^#%Gfor now if you don't have enough [Chunks of Boar Meat]^!&:^#%U^!"=^%%H^+#z.isQuestC^#2[ 86^&"%^9'u^6#j34.943,83.861^_!c^"'#^,(B^%'l^"'<^%#%^0'/^&)u^)1fNote to^%:@^&"T^"'#^.":^09.>>Kill |c#e^#9PTunnelers^'0Ke^#9PMiners|r. Loo^!?*m^!"vtheir |c#l^#9I^'0KlDust^&%/The level 5 mobs may^"#{gray during this quest. Still finish it as^!#fneed to ^%9- this quest to unlock^!%!follow up'^!5!^%9- 60,1
.^%9- 47,1
.mob^%9QTunneler
.mob^%9QMiner^8+:0.5,82.3^#%-Ente^"0Jexplor^-AL^+"K2,1^@!_,25,0^3)!7.71,83.76,25,0^;!W,25,0^3)!7.71,83.76,25,0^>!W$%O&0^GJ>20,66.0^?If^q?k^"#DDo NOT vend^"#n|r |T133581:0|t[Bag of Marbles] |c#wreward. This is an incredibly valuable item all^!"'way thr^!0Lto^##;60^`>v^#-c^"=c^%-Q^z=S^DH6^5I?^!Ky928^&"}^"Ml^%"l^0M_^%3@7^);pThe Jasperlode^"MN^&"|^"'L^#"k^3D'3^)@oFurther Concern^eE}^lLa^#"{^"Kf^%"l^,KV^&Kn^*9@hipmen^!);^&Q)^(9t^*"q^.3*^&9I^)MkCollecting Kelp^%"N^&+`Murloc^)+DMurloc Streamrun^31%|c#lKelp Frond^!.s^1#g7.6,63.3,60^41{51.4,64.6,60^41{57.6,62.8,60^41{56.4,66.6,60^41{53.8,66.8,60^41{57.6,62.8^(.`112^%.O^"!1^".8^-!1^M.)61.654,53.608,1^!&=^"44t^0'&^%%}c#wF^".}the^!We^&*kmiddl^!"/^%4*^,'"^&,.Exit^-'# as soon as^!*tobjective^&/D^5'Q60.4,50.2^(%/76^%9[^_@Wuard Thoma^)SvGuard Thoma^3S[73.973,72.179^&)G^",;^%)7^3,.#era^`@Yuard Thoma^)SvGuard Thoma^3S[73.973,72.179^',D^)?)Find^!!8^!IfGuard^')y5^)(pProtec^"a!Fronti^&#Tera^,#LProwlers^)(LProw^,7:^"K@^""w Bears^&(WPrioritize killing any^!!&^"K@^""w Bea^!!.you se^+?c5^&*t+^#!4^('M52,2^"*d+^"K@^""w Bea^)!f>>Click |c#pA half-eaten body|r o^"`(groun^3Qs72.656,60.33^'5e^""V^&%V^9"G4^)20Discover Rolf's Fat^#)E^c%7Supervisor Raele^)4>Supervisor Raele^34%81.382^!\;12^'"454^)20A Bundle of Troubl^)#5^+(U^"!1s
>>^%3e^!3U^'!1Wood^-%h.^!==They are found bene^"/*e tre^"-q^'&\545^%->^"([label^'(G^2%T9.80,55.50^*&+^##?corpse^.%h^"'eBe careful as nearb^"'F^'44may aggro once^!',click|^!3Vp^##?corps^&.V^%4"Forag^"(-|c#wwill cast^#=`5915^!=QDrink Minor Potion^"=>which heal^!.-mselves^!3Z61-68^(KT^"!@^%%"^2#H^&9-^)5`Repor^!5I^#*-^.&B^%'\^2&(6.7,75^97k79.7^!Io^77B82.0,7^:7E76.7,75^97k79.7^!Io^77B82.0,7^:7E86.99,64.8^*IC^E..^N,z^9,B^2&(^!7E2.4,4^57@83.7,59.4,4^57@7^!7E2.4,4^57@^g!k^&!k$"8-Q$"U0"^#(t^%.<^'DG^:.+^#'oea^!4:^[/~ara Timberlai^*/-ara Timberlai^3.l79.457,68.78^';[83^*.=d Linen Good$"W=8^%#0^*KI^2:t^%#1^".?^%"~^..2^&;Y^!z8^%6Keliver^#.)'^#.3^(a#^!z8^..9Gryan Stoutmant^#"c << Warlock^2!671.10,80.66^)*ySurena Caledon^&Eeher^!/(he^#UOhoker^&9dFocus on^&9M|c#eSurena Cal^"!p very quickly^&!IC^'5c6183^!5QFear^"5:on^"6lorga^",W^#LFor|r continously^*,#1688^%0)^'!+edon^69m^-ezDefias Bandit^:\`Bandan^"&A^&+}83^%0)Defias Bandit^7a=69.3,79.0^+0m^"v@^7!lolla^&!Je^%vB^)5p^"6V^!9Vboth of her^"5pePorcine Entourag^'6.^%vB^)5palso^)5e2368^!5QRushing Charge^)5:d^!5-heavy dam^"""^(%4^&&S^%!s^Al'^@%m^!!O4939^!!F|c#lWestfall Deed|r]
.use 1972^"'ZUse^"2kT134939^!!F|c#lWestfall Deed|r] to star^"+6^!bi^)c|^#!Q4939^!!F|c#lWestfall Deed|^#';is a^"'lrare drop. Ignor^#bp^!)P^*p8get it^"%7^!&} 1972,1,184^'*,84^+Vplbrow's Dee^%l(^"-+^`%w^1)?0.5,7^!Nn^53868.1,77.5^7!;68.2,8^!WJ^5!970.8,80.9^7!;^@!D68.1,77.5^7!;68.2,8^!WJ^5!970.8,80.9^7!;^@!D68.1,77.5^7!;68.2,8^!WJ^5!970.8,80.9^7!;^'*S^D+6^",7softcore
#sticky^EU*83.6,69.7,120 >>Die^!BDrespawn a^"+LSpirit Healer^#*>'re low^!F}th, otherwise just run back^!BDhandi^*27^";8^!)I$"P;,^%}Z^!9H^'6o^19:^5!\Redridge Mountains,17.4,69.6
.zone Redridge Mountains^+lpRedridge Mountai^feN^"8%Par^"4=^+8-Parke^%(T^;#5^#/c24^)/WEncroac^!4/Gnoll^#"8^"!'^1#58.581,69.2^!c=^&)[^0#523.325,71.37^*yl^0#529.565,67.930^)yB^0#530.733,59.996^_"2Deputy Fel^!9b^#15STICK TO THE MAIN ROAD AND AVOID ANY CLOSE MOBS EN-ROUTE^(LS24^!/W^%#oEncroac^!4/Gnolls^&!=Deputy Fel^&8/^"!'^0#530.590^!Dh10^_"2Ariena^"oAfeat^!;O
.fp^4*6Ge^".,^0*5flight^!i(
.fly^'oA >> Fly^-oD^""GAriena^"oAfeath^&baah^#"/^&o@ City^!ii12,59.764^_!cAuctioneer Jax^##fBuy^(|ning^!wi^"T)a fas^!iV^#"gat Loch Modan shortly
>>^!y,^!:ysav^"UWtim^!h4you w^!6N^%}8run a^!J[ looking^!5-^!}{to^!@B. Skip^/6ewis^!wMnot buy any
>>Buying extra^"7L437^!7CChunk of Boar Meat] can be us^%_-well^!"@^!~L^!FAT133971^"!C^""F^!=w50^!"@late^!*gT134342^!!C^!!5Intestines]^!%m13402^"!DBe^%!3^!%m^(!ISpider Ichor]^!%m^;!I^'<E3172,3,41^!?|^%<C3173,3,41^!?|^%<C3174,3,41^!?|^%<C769,4,86,1^'&\^,%*^))8^&&.Classic,56.201,64.585^`}0^"ED^(w{^#w11,^*I6^3vP^"*eWe choo^">B^&@m^#EaExplosive Rockets^"C'^#u&reward. It^#F8decent^#F,,^!9>^'(!d^!';"Split pu^!L;" ^"F=is incredibly^#'y^(4b^*"<^.Me^66q^.#A29.2,74.0,2^'<!^.#A27.2,78.1^#v\^'5wThe Slaughtered Lamb^!9>go downstair^"3T^/M`^.#A25.25,78.59^`5Qaki^"K8Darkbind^#4drainer^#5|in your class spe^"/I^#}0688^*!}^+JZ^&B(68^)U'The Binding^':S^0"4^[&B5.2,80.7,18^8%S3.2,79.5,18^8%S6^"AV5,18^8%S5.154,77.40^!7Gc#w^'%(the bottom^![\^0#z^!H5ast 772^!!F^(J5^#(8329^#,zloodstone ^"SK^"'sto ca^"-`th a^#M>Summoned Voidwal^#:Yuse 6928^H#O154,77.406^"JA692^!!F^!GC^#`peSummoned Voidwal^#:Y^)W`9^'WO^.!6^/':^&Ft>>Life tap o^#(away^"E1^=)4^8'U^9&q78.5^)(J^!'s^%(9^)'f^.'9hard^!Fo^y)n^8'U^@*6^((I^!'s^%(9^)'f^.'9^'Ft^K'(78.5
.deathskip >> ^BL*by using ^!'6Tap^!0`st^!K)g^%lOBonfire^!!W to you^<Hh^+IN42.20,66.00,100^+1'Goldshir^*2>rio^3S[41.09,65.77^_%1Lyria Du Lac^(#6Lyria Du Lac^B.v^;o@42.105,65.927^`5oarshal Dugha^"Iu^#~t^*"?^5dC^%k,6^-)CJasperlode Min^'|;2^*jVWestbrook Garrison Needs Help!^'8Z^*!c^dMLWilliam^(;,^1"k3.318^!%P0^(+{1^*kO^#g(ing Kelp^'4+1^)KjThe Escape^&#VWilliam^-8IMage/Rogue/Priest^F&v3.877,66.546,^"!F^"&5up^"6V ^#*-In^"<D << Mag^`+7Zaldimar Wefhell^!d.^##BZaldimar Wefhell^6"Z25^!w"9^F*8 << ^!"|^_!cKeryn Sylviu^)s4Keryn Sylviu^3qz^!"B2^!)F37^F*8 << ^#"u^4"W283^!%<1^`;p^""uess Josetta^(*O^""uess Josetta^H*8^F"l154,89.625,5^,2AThe Maclure Vineyar^%\v^4!8154,89.62^aG}aybell Maclur^)G,^#*n^)-v^,*ZMaybell Maclu^#2+^a/M Stonefield^)Dd^!P@nefield^'_>^*@L^%me Must Die!^2!934.660,84.483^d,e"Auntie" Bernice Stonefield^'UZ^"L}e^&U4for now^+pFhave enough ^"Ops^+Oj^(#D^8!L^'#,^*3qPie^!K/Billy^5"\486,84.252
.isQuestC^&iH6^#(H^#hn.abandon 8^!3qAbandon Pie^!K/Billy^J(H24.82,76.25,8^,'g^/36^.;)^e_BR^!(l^)[i^+4D^=36^&0l^)~"iverpaw^"[@ Bount^3&@24.234,74.450
>>Click^%F@pWanted Post^""(^%!C^"9l^%97anted: "Hogger"^5#q548,74.672^-c3^"",^%-9rou^`).$"/"3 Bount^3&@24.234,74.450
>>Click^%F@pWanted Post^""(^%!C^"9l^%97anted: "Hogger"^5#q548,74.672^-c3^"",^#%}solo^B"o$"y%l^1!5^1+'^!"}E^!Z>^&}3^&#)Runts|r^!E7|c#e^&#)Outrunner^3|z^"b*939^!N"|c#lGold Pickup Schedule|r]^"LK1307 ^"-~^#N5^"b*939^!N"|c#lGold Pickup Schedule|r^!a(star^"E`quest^&.#T^&N04939^!N"|c#lGold Pick^,!o|c#wis a very rare drop. Ignore^/hU^"3Hget i^&!KeGruff Swiftbit^!!?c#wa rare ^!K[, does^"3Ca 100% drop chanc^!7g^%dU1307,1,123^'%p2^!wo^(BC^#Bfor
.unitscan Gruff Swiftbit^'Ay!^'Sq^!+i^00s^m#ii^!TDlArmbands^&!JEnsur^"iF^!3B10^%a{88^"!4^"w\Cloth^"T\for^":Cupcoming Paladin^#:>^#!O << Dwarf Paladin^)Ql1^)dZ2589,10,1648,1,1^0!_mob^'+\Runt^"Y\^/#G^Aa+$#k#o^0!_mob^'+\Runt^"Y\^/#G^4[!^,-c7.0,86.7,7^'e<^,-c6.1,89.9,7^'e<^,-c5.2,92^:!e7.0,93^:!>^g!k5.2,92^:!e7.0,93^:!>^g!k5.2,92^:!e7.0,93^:!>5.9,93.9^)&j^"4O^&&.hi^"&!his^!%sClaw^&-%^"4O^#,hcan^",Y in multiple location^'%fCa^!#[|T1361^#miFea^#-ion^!&F^"4O|r continously^!,Lus^!+Vr regular DoT^&|b him^(4Ei^#*d is difficult. Find a ^!1%^#"Sm if^!}*ed^4|V're unable to find a ^!1% or solo him^+gi7^!w@^&1P^"!5^*=l$(A)'$"g*;#label^'?`$'7(E$%F<k^sm3^2j_^2_(^*m?^&[i^+ka^/Ji^-Tk17^#TW^qm2^a#<^"Hb^)d=^(HMisOn^!"1 12^#aj$"=PO^"NP^%"M^`NCWestEntr^%SOWestfall,59.95,19.35
.zone^!N~fall^/[&fall^d!}Farmer Furlbrow^!!&^"#<Farmer Furlbrow^##(Westfall,59.95,1^""|^%%<8^*j8^%!@'s Deed^*&n84^*4.^'#?^o"G^%.EfVerna^*!_^#N`6^-v+Forgotten Heirloom^&!P+^C!G^""|^%N`5^)UEPoor Old Blanchy^&Nb3^*YN^%"nSte^2!92,19.4^'Wl+Verna^'!A^j"LSalde^*'{^#!GSalde^&'`^'"k6.04,31.^(U`^!\|^(%_Killing Fiel^%qd^\"5Salma^0!ISalma^,!0^'"k6.40,30.50^&'u^"#1^)\v^("}^%#8^!nA^3#+^##82^!}N^##+Goretusk Liver Pi^#oa#softcore^&j)^1iMdeathskip >> Die^!&,re^"<7a^"Y4Spirit Healer, or run to Sentinel Hi^%)K#era^_"6Gryan Stoutman^#~)^#&6^.!6^0&!33,47.52^'-j0^*dpReport to ^.!6^(\P^,'PPeople's Militia^i"'Captain Danuvi^)&;Captain Danuvi^2&"2,47.62^'*Y0^)#hPatro^"'?^l/GScout Galia^+&<cout Galia^0&#4.00,53.00^(*Y^)\ERed Leather Bandana^*yV^)#o55,52.64^_#(Tho^!7)fp^+)+ >> Ge^#)I^))) flight path
.fly Stormwind >> Fly^!).tormwind^0=V^#"0Tho^'Yd!^&=Khs >> Hearth to Loch Moda^'u<^,=Q^!!&StormwindClassic,61.149,11.568,25^&@mStormwindClassic,64.0,8.10^#5\Ironforge >> Ente^"h@Deeprun Tram. Tak^"gWTram to Ironforge
]=])
TS.Guide:Add([=[

#hardcore
#era/som--h
#classic
#tbc
<< Alliance
#name 11-13 Loch Modan (Dwarf/Gnome)
#version 1
#group Survival Guide (A)
#subgroup Survival Guide 1-20
#defaultfor Gnome/Dwarf
#next 13-15 Westfall
]=], [=[
step << Dwarf Paladin
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |c#fBrandur Ironhammer|r
.target Brandur Ironhammer
.goto Ironforge,23.131,6.143
.accept 2999 >>Accept Tome of Divinity
step << Dwarf Paladin
#completewith next
.goto Ironforge,25.27,1.53,9,0
.goto Ironforge,24.35,11.90,10 >> Travel toward |c#fTiza Battleforge|r upstairs
step << Dwarf Paladin
.goto Ironforge,27.628,12.183
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |c#fTiza Battleforge|r
.turnin 2999 >>Turn in Tome o^(%d^%&%1645^(%uhe^#!(^(%d^%!>1645^)!2he^#!(^(%d^%&a^-!Q^S"p.use 6916>>|c#wUse the |T133739:0|t[|c#lThe^#!(^'%d|r] to start the quest|r^&&&1646^(%uhe^#!(^>%d$"<"V1646^)!2he^#!(^(%d^%&%1647^(%uhe^#!(^>%d^.#N1.643,36.199,20^1+&3.401,62.898,20^0+&32.057,78.286,20^0+&47.132,84.932,20^1+&6.719,69.884^_#1John Turn^!,~^!&-fJohn Turner|r |c#wpatrols^!%Eouter ring of^'#I near^!%EAuction Hous^,";7^H"+8^G'}8^F"+778^='}unitscan ^(%"^E(0^I1)^1&>$"!*5 up ^#0)^6-#^&"+^"!M^E!y^)2(^Z(C3.539,8.300^_%{Muiredon^.)>^"-!Muiredon^*,t^&"+77^*.A^;#s83^D#N^f9nGryth Thurden|^/8N55.501,47.742
.fly Loch Modan >> Fly to Loch Modan^&!YGryth Thurden
.zoneskip^("o1^!#0
#optional
.isQuestC^#7G 418^_"UVidra Hearthstov^)!\Vidra Hearthstove^#"vLoch Modan,34.828,49.283^&!:418^!6P^%!)helsamar Blood Sausage^"5}^,7JRTB^#"v^+"0757,48.6^a#MYanni Stouthear^!7,vendor 1682 >> |c#bBuy|r^"7k634^!7bSmall Brown Pouches] |c#bif needed^("TYanni Stoutheart^;!?^)"05.534,48.40^`1sInnkeeper^-"cvendor 6734 >> |c#bBuy some|r^"7k968^!7bFreshly Baked Bread] |c#bif needed|r << Warrior/Rogue
.vendor 6734 >> |c#bBuy some|r^"7k968^!7bFreshly Baked Bread] |c#band^#!M2815^!!BIce Cold Milk^2"5!^#!} !^#!t^#%m^2#5^"%S^/%:7.17,47.94,8^&2e^)%47.019,47.806^aEZock Stoneseek^#De^"(i639^!&U^%(ZReturn to Brock^(Daock Stoneseek^(3dHunt^&DD^+%4^!(w3.457^`*Drok Blunderbla^!=&^!6v^!!Wa^#!M5613^!!BHunter's Boomstick^&"5you can afford i^!&gcollect 2511,1
.money <0.1300^'/B^-"(^%&lrou^-+FBraveSoul
>>Kill |c#eElder Black Bears|r. Loo^!C'm fo^!<*i^!<YlBear Mea^"!uKill |c#eMountain Boars|r. Loo^!C'm fo^!<*i^!<YlBoar Intestines^!!tKill |c#eForest Lurkers|r. Loo^!C'm fo^!<*i^!<YlIcho^!%,collect 3172,3,418,1
.mob +Mountain Boar
.collect 3173,3,418,1
.mob +Elder Black Bear
.collect 3174,3,418,1
.mob +Forest Lur^%#A
.solo^,+EStormpikeStop
>>Kill |c#eElder Black Bears|r. Loo^!C'm fo^!<*i^!<Y$%0&5^1'3MinerGea^*%:Tunnel Rat^9!=lE^!!?
.^%!y 416^%"?Tunnel Rat Scout^""=Tunnel Rat Vermin^""=Tunnel Rat Forager^""=Tunnel Rat Geomancer^""=Tunnel Rat Digger^""=Tunnel^""@urveyo^,#glabel^(,q^6V%^,6w0,18.97,2^!U-Ente^"GuSilver Stream^!#H^+#flabel^(#H^1/z93,22.55
>>Open^"OKc#p^!#Gs' League Crate^3#(^!"k^!#Gs' Gea^&H`wThe |c#p^!#Gs' League Crates|r^!.!be found all throughou^"NqMine^%.bwYou will be able to do this^"Nl at a higher level ^#.(wish^!N{kip it^!"vnow^*"b307^%<Q^2#`$%y(`^(H4/^#<O^/)Z42.867,9.885^_9!Nillen Andem^!(I^%=y^"S#Nillen Andema^%Qosells^%=Y476^%ZefHeavy Spiked Mace|r^!7Qwwhich is a limited supply item^&'QChec^!8Dsee if it's avail^!'<and buy it^%&pcan. I^&7J't^'7A, then grind ^"7"from^!'\nearby^/-\ until^!&mhave enough^&'QD^&'3ickly as another player may purchase it before^!&mdo^(@}Nillen Andema^"!'^/)Z25.05,30.1^'U6^(!,26.06^!?)4^4AW71,16.84^4AW71,16.84,5^'Tp^(!,35.48,16.82,5^'Tp^(!,25.05,30.19,5^'Tp^(!,26.06^!?)4,5^'Tp^(!,37.71,16.84,5^'Tp^(!,35.48,16.82^Y3e^!"?^,"j|c#wcan spawn^)-i^'!,. ^"%*your World Map^()jlocation$"s3+^42~Delivery^%6`^+2n^/&k4.134,18.20^`OYGothor Brum^!U)^)-AwV^"-@and repair ^1MyGothor Brumn^"!'^#3(^/&k4.77,18.4^aYG^#0%e^!6|^#2l^(G0307^)F~Filthy Paw^'[<^%0&e^!6|^#2l^"!'^#6_^&2nDelivery^0&l4.77,18.4^aYG^=#D53^)#!^&"7's ^'".^?"d$#C8o^?5w^0,{9,10.7,9^3,60.9,10.6,9^3-"8.6,15.4,9^3,60.5,26.6,9^3,63.4,30.3,9^3,69.4,33^6!;$"k"o9.4,33^6!;^&"o^I<V^.!28.0,34.9^5!97.1,39.8^5"B9.8^!BL^5"B7.7,25^6!;^!"+22^7!_8.0,34.9^5!97.1,39.8^5"B$"."n^5AP^.!S1.9,16^6&h28.0,2^7'.33.8,40.5^5![6.2^"'5^6%~0,32.1^5![1.9,16^6&h28.0,2^7'.33.8,40.5^5![6.2^"'5^6%~0,32.1^5![1.9,16.4^8MBline^*!N6.72,41.97,37.24,43.19,37.33,45.63,36.77,46.20,35.19,46.88,32.67,49.71,35.19,46.88,36.77,46.20,37.33,45.63,37.24,43.19,36.72,41.97^2"Q72,41.97,15^4(Q24,43.19,15^4(Q33,45.63,15^4"T77,46.20,15^4>.19,46.88,15^2!n2.67,49.71^)~7^)!-6.77,46.2^l4\Kadrell^&}!^)3&Kadrell^0|iroad^%<f^'lW^)zJ^/!`^(sh6^*h}at Catching^%8c$#,u=^/#%$""qe^0fu237^"l>lint^!=vTinde^"JJbalong ^!?s2^%fi43^"knSimple Wood]|c#b. ^!fnny|r^PpA^%2b4470,2^'2d447^!k~^:vp^13g01,48.7^2L)27.68,56.83^4/v35,71.5^2Lk31.54,74.96^43j01,48.74,4^53k68,56.83,4^5/w35,71.59,4^5.m54,74.96,4^6/w8,76.58^)=-^"nUpl^!#\ Troggs|^"D!|c#e^"nUpl^!#\^"GV^:<oTeeth^*G}224^&6{^"nUpl^!#\ Trogg^(G{224,2^#.K^0"B^)!867^;!U^!!&^0"B^#G1era^2%B^"|z
.xp 13+960^!e.G^!Uy^"UF9600+/11400xp^#G1som--xpgat^0+w27.^"|z
.xp 14-230^!e.G^!Uy^'UFare 2300xp awa^#Un^"ad14 (9100/11400)^1L"^3eQ24.78,70.17,1^3%E3.73,75.52,15 >> Run up^!.9dirt path^"V"drop down into^!.9bun^&40^\*UCap^!<bRugelfus^!Th^#-D^-!1s^2"z233,73.675^&1H26^*MaThe^"'7 Threa^#&t^j5SCobbleflin^!yz^03kCobbleflin^1#@2.071,73.127^&1H224^)1<In Defense of^!"(King's Land^"0u << !Dwarf/!^#b[^2*)938,50.954^_!tThorgrum Borrelso^!P%fly Ironforge>> Fly to Ironforge^&-FThorgrum Borrelso^"O9 << ^!#4^%hP^7*HDun Morogh,86.09,51.15
.zone Dun Morogh^!#lravel to Dun Morogh^!!& << ^!#4^%hP^7*HDun Morogh,78.321,58.088
.cast 8593^#VkUse the^&f[39^"4.ymbol of Life^"f2on^":3fNarm Faulk|r
.use 6866^'c*arm Faulk^!!& << ^!#4^%hP^##&Dun Morogh,78.321,58.08^`6BNarm Faulk|r
.use 6866^&#z1783 >>^*'!om^!#TDivinity
.accept 1784 >>Accept^"&wom^!#TDivinit^'Wa^P#`7.3,6^!Ow^'/g^)#57.83,61.7^*5PDark^!(A Spi^9v@Dark^!(A Scrip^!+V^&3E178^&47Dark^!(A Spy^H&_hs >>^#=c to^"WHwind^-nN^7&E^!WGwindClassic,42.51,33.51^#wm^'&t^!w`tormwind Cathedral^-nN^##<^!WGwindClassic,38.82,31.2^*/j^!WGwindClassic,38.67,32^"e?^Z"vArthu^"&PFaithful^!1krainer^##1in^"j.class spell^'cEArthu^"&PFaithfu^'"hHunte^%UK^&.T,69.872,82.89^`GTRegnus Thundergranit^"D,rainer^##1in^"j.class spell^'cERegnus Thundergranit^"`S << ^+uP^&.T,65.905,88.40^`u,Bilban Tosslespanne^"Eorainer^##1in^"j.class spell^'cEBilban Tosslespann^(ugMag^%7i^&.T,27.18,8.6^`&GDin^!/9^H"0Din^'-vMage/Priest/Warlock
#ah^Y#/an^!"M^&!4 Auctione^!"6^0GI14^"F1Greater Magic Wand^&Etit costs less than 33s 40c|^/#N25.800^!;V00,-^%W/^(!44.200,74.600,-^%W/^(!43.800,71.800,-1^'EN1128^!W1^%'6uctio^!7NLympkin^''8uctio^!7NRedmus^'4DAuctio^!7NBuckl^,(C^-&E^."J2.837,17.094,8^&.|^("D1.131,17.276,^'U/^*"D135,15.936^_'uHarick Boulderdrum|r^!A"stairs^#}q^#~~are^!~tble^!%Tcquire^F%(wb^)%*468^#L)oldering^'#dwand equip it whe^!&w^!By15^)K[520^)!yHarick Boulderdrum^)*W^"&:softcore
#requires^!#d2^."K51.1,8.^"Vg >> E^!Dm^"@tilding^."K50.4,6.3^B-/^."8hard^!""^-!1^*!V^.!250.343,5.657^`0+riarthor^!@h^I/,riarthor^'@%^5'h53.2,7.^*\5^'!+52.701,6.07^`-zJubahl Corpseseek^"/2^&yo^!*aBuy^%=[73^"#FGrimoir^!:5Consume Shadows (Rank 1)^#Svnd^%=[73^"#F^)!bSacrifice^,!Ci^"+:can afford i^)IT^0"?^&#vRogue
#optional^1'(958,14.83^`AyHulfdan^"vSbeard^++O^%@z-22^+_(R^!ano Salvatio^'.OHulfdan^"vSbear^'<jRogu^2')49^!,P33^`#'Fenthwic^M3(Fenthwic^'2L^"-e^10/207^!w\5^`2?Toldren Deepir^"LQ^H"#Toldren Deepir^(Km^%Mt !^#<< !^">S !^#*b ski^2U3+Perform a Logout skip by jumping on top of on^&N=Gryphon's heads,^!Z~logging out,^"Syback in^"J~skip^(!21^'N(^+A;^'!178.00,52.00^"2d^!J|^(AYity^+.4Deeprun Tram. Tak^!IJ Tram^*Bl City^#18L^!UKyour^%0<966^"bwirst Ai^'/{^%.#971^!!8Cooking^"!*^&gN while waiting^&J1tram^%<}wYou will^!gL^A!Hto be 80^!J1a quest at^#\J24|r^&*<^#Tz^1\4Fly2WF^5Fd55.21,7.0^`TFBillibub Cogspi^%@z^#.w5519^(.p^&6;302^"6`Bronze Tub^"O%b^!\Nhim (^!<As up)^%<}wThis is a limited supply item. Skip this ^!#&if^%A2libub Cogspi^"@z doesn't have on^!C0bronzetub^':'^0!b^-2lah^6%_7.3^!jS7^`84Marda Well^,B{1 or^'nF343^"<*cimitar^'mQ^.3@ or something better^"dKth^&C( Hous^!!9^%;G2027,2^&!*Marda Weller
.money <0.3815
.itemStat 16,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<8.7^-2lssf^6%_7.3^!jS7^`84Marda Well^,B{1 or^'nF^H%|^1#}^b#N^2#h^58h^11Y|c#wE^!Ac^'_>^.%}]^"Zo2027^"#Acoun^##q1^O#A69^!j}<14^#0!^1'U^!.S,53.612,59.76^`+7^(EqJax^!2w>>Buy^!%2following^!(~s^!,Efas^!/+^"6qs at Westfall shortly
>>^!/1^!2wsave^!'Ytime as^!'Ywon't^"2sto run arou^!6J^!3Y^!!Lmobs to kill^1.oy^!2{s^!\Ynot ^!H/n^!4F^"3i2^"%Etringy Vulture Meat]^!"c13388^"/iMurloc Eye]^!"c13599^"|eGoretusk Snout]^!"c13418^"|/Okra]^!"c13434^"3cGoretusk Liver]^!"c13279^"/iFlask of Oil]^''C729,3,3^!G1^%'A730,3,3^!G1^%'A731,3,3^!G1^%'A732,3,3^!G1^%'A723,8,22,^(Lc814,5,103^3LO^!!q^##4label^<1Y66.277,62.13^`)(Dungar Longdr^#Y7fly^'(b^'nV^%(a^'Wiungar Longdrink
]=])
