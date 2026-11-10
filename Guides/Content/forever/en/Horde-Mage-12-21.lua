-- Tempo Suite · guía de subida de nivel. Licencia: Guides/Content/LICENSE.txt
local _, TS = ...
if TS.Guide.lang == "es" then return end
local faction = UnitFactionGroup("player")
if faction == "Alliance" then return end
TS.Guide:Add([=[

#forever
#disabledungeons
<< Horde Mage
#name 12-17 The Barrens AoE
#version 1
#group Horde Mage AoE
#defaultfor none Horde Mage
#next 17-21 Stonetalon/Barrens AoE
]=], [=[
step << Mage
#era/som
#completewith next
+Note that you have selected the AoE guide. AoE is typically a lot harder than single target mage, but a LOT faster
step << Mage
#som
#phase 3-6
#completewith next
+Note that you have selected the AoE guide. AoE is typically a lot harder than single target mage, and is also slower due to the recent 100% Quest xp changes in SoM
step
.goto 1413/1,-2666.68,-481.94--??
.target Tonga Runetotem
>>Talk to |c#fTonga Runetotem|r
.accept 870 >>Accept The Forgotten Pools
step
.^9"S^,!vSergra Darkthorn|r
.turnin 842 >>Turn in Crossroads Conscription^&"2Sergra Darkthorn^'!Q44^'!EPlainstrider Menace^&&)Troll^"%~^-"T97.08,-400.86^&"2Zargh^,!vZargh^(!T6365^'!EMeats to Orgrimma^"&*^."U36.28,-434.64^&"2Gazrog^,!vGazrog^)!T69^'!ERaptor Thieve^%!)^,"S45.40,-406.94
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|t^)!sInnkeeper Boorand|r
.home >> Se^!+Ur Hearthston^!*<^''2^&#=^.!@^#&Dwind^2"J595.75,-468.43^')@hork^-)(hork^*(e1^'"fDisrupt^"+Attacks^&"s5041^'"fSupplies for^!*8^''2^2"J595.75,-441.40
.fp^!(J^('2>> Get^!*8The^)'3flight path^1&0>>do NOT go^+#q^,"D595.75^&#E^+#-Devrak^('K^#%)^%':^0#w^%#<Devrak^(%28^(&NRid^!*<^;#m^&"i21.1^'&~Apothecary Helbri^-/9Apothecary Helbri^*.w48^'!QFungal Spore^'&+1492^'!QWharfm^!2L Dizzywig^"!6#sticky^12*>>Check this location^!%fChen's Empty Keg. Loot it^!0fstar^"#nquest, otherwise you'll get it late^-"|3021.35,-231.96
.collect 4926,1,819^'&T19 >> ^#!NChen's Empty Keg^1!63011.22,-184.66
>>Kill Quilboar^!0(the area
.^%2( 871,2
.^%2( 871,1
.^%2( 871,3^&#J!Undead
#stic^5%}If^!!uFlawed P^!6IS^!-uin^".&bags has less^"6v10 minutes left, drop it, then go back^!%.loo^"%%Purple S^!-unext to Ak'Zeloth again^&)6926^())Flawed P^!6ISton^'27^*!.^.%}BeakCave^%"-some^*2Js en route if^'7[time on Flawed P^!6IStone^#%7them^!%LBeaks^)!G44,1^.!7^,(&484.28,126.12,20 >>Run up^!!umountain her^'27^&!.label BeakCav^.2#200.55,315.3,20 >>G^!*!the c^!=Murrounded by B^!%~g Blade orc^"1@^)!m>>R^!0Ccli^!+We Alt^//k241.08,322.0^**/86,1,924^("w92^%"i^;'~^!#}^"5Z^!',^"=Use^.#1^!#w^#5ZHeads -^)*dmore^%*S^'"u69^#"h^%%"^*#q^4#0^,-|24.82,-556.2^!*/^."s
>>Top o^"'[tow^.*N^'-m75.18^52[^%9G^!29^%%p^22-^*2i^'2B^(,DThe^%![ion En^(9[Darsok Swiftdagger^-5Farsok Swiftdagger^*;t7^'!+Harpy Ra^!#V^p@54^(!g^1>B^@>u^(=%The Zhevra^9&ACrates^'%~zormanes while getting^#7Mates^!,Vkilling Kreenig^*.@2^,.B2,2^@&A^%#N brown box^!7Tund^4.p5041^&&C^"(_^%"Z^##8^#"Z Snarlsnout^#*Ihi^"*?his Tusk^-5=315^!5*218.4^),K872^#4+^%!)^##?^,5<305^!C[^"6,,40,0^-5=294.95,-211.69,40,0^-5=305^!C[130.61,40,0^-5=39^"BA63.05,40,0^a!l^,5<122^!&<96.83
>>Finish^&"ethe^(#2^B"Q^F4#^!#6any^##fs^5+aHoove^+/o5^>5_3690.15,254.49^'?Q^%8)^-?6^%8)^(+l92^)+_^!-uemon See^#E+^M!b. Mak^!3q^!<Z^"6G4 before entering Ratchet^.&257.46,277.46,150,0 << ^25O3852^!%0806.^*2K845^+/bfloor^%/Qbuilding^-#9730^!#&840.02^)H4lowe^/H%lowe^),~8^(,oSouthsea Freeboot^4,W377^";*894.07^!BnRatchet^)HM^#!(^.H3^.!K6^!8b-900.8^'EHSputterval^!<m^*2"puttervalv^*"&9^(F/Samophlang^":`
>>C^&9'Wanted poster. You can bank^!:d too^%<Dwan^.%872^!:)-921.0^(Ac9^(0iWANTED: Baron Longsho^#:a^.!K00^!#N934.61^&"KMebok Mizzyrix^,";Mebok Mizzyrix^*2s^(0i^%75orn^3!Q^#'K-981.90^,";Brew^%C~roh^*1c^!AU^&Q'^-AF^%#6^-!_^'"Z2^(OQ^.!2^+5#^"2W^%(g^%,>^&(gmob^6F\87^+/:87^%5'^-*c8^"/y1569^51g821.88,-170^!;q^11<^%%>1745.3^32-88^"/y1569^51g821.88,-170^!;q^11<^%%>1745.3^32-88^"/y1569^51g821.88,-170^!;q^11<^%%>1745.3^#2-^#,=^,#m^03KH^!0l^'&F9^&0:#requires^''+^;/p^6/>^%(L^!.z^%(?^2.l^-/N^'+4^,bEMissing Shipment^'(N^!++^%(?^J*|91.48^4(}^1P*^((P^#P8^%(?^2P*^&(M90^,2eMissing Shipment^&('^2P*^'+4^,?{Missing Shipment^(+56^(\qiner's Fortu^#IE^a'G^*#0^:"O^.&48^(WUStolen Booty^!!&^/3T9.19,-898.12
.fly^,\YFly to^,\A^!!&^e`v^#"h^#_U^&&[^8_E^'F_^)#/^1Ei^oDG^)%O^(B[^>C0903^(l9rowlers^%;~Barre^%58^?@s^:NJtheir Kidney^*@#21^&G'^"3+RegtharDeathgate1^,"L1972^!.Y306.95^_hnRegtha^*Js5^(,!Kolkar Lea^!JL^%!)855^)[Qentaur Brac^),@Regthar Deathgat^#('^+@jKodobaneT^!!e^%.F|c#eKolkar Wranglers|r^!G[|c#eKolka^!U"rmers|r^->"their |c#lBracers|r
>>|c#wThis^"\a does n^!wZv^!gtbe ^%"Zd now|^*Ud55,1
.mob^%#Y^%"*
.mob^%#Y^#!j^1"cBarak
>>C^#WG|c#lLaden Mushroom^!"!^!YV^2u.^4!8^!wZv^!gtbe ^%"Zd now|^*Ud48^3H-1943.16,89^"i.Dive underwater^%Yi|c#pBubb^!GTFissur^!-=^(G.0^,KyBa^!h5^+%~716.18,23.43^)"=Barak^&"L^&!b^)3}|c#lHead^&!;Be careful as^!!wBarak^&"L|r's melee hits deal^#z(of damage^!(she is prote^!~~by a^1).|r. They^!C`n^"tV^"j_hoot ^#_Cfrom ranged distanc^,#850^%'E^+!T^3%/^y+e^%.S^!*\^%.E^6*N^(?EVero^"MHDervish^'.U^!*6^&@*^F*(.is^!}\C^('P^+Qm^+)B$",+v^n%=^;0'^3\Hlaw^(\.$"'e_^83N^,"057^"NN42.78^1@t1470.95,261.2^#Uy^,"057^"NN42.78^1@t1470.95,261.2^&UyDon't focus on^&[pall^#3gm now^,2[^+*6Claw^&\.^%3o^3.h^!!L^!-@Tus^.j"^+"u^)l703^41:45^!?c335.57^3#-0^!v|626.0^2G61693.88,592.3^2_7145^!?c335.57^3#-0^!v|626.0^2G61693.88,592.3^#_7^#!FHarpie^4!8Talon^*8T67^&!_^>%&815.48,788.24
>> I^"OQstill didn't^!%Uthe Heavy Spiked Mace cons^!e5tr^!=Tbuy it^"-/Vrang Wildgore << Druid/Warrior
.vendor^!Quo vendor at this guy if need^%`G$"(?P^,AM879^""n^!Hs^0%H2909.88,^!v0^3&7^>&C2879^""n^!Hs^0%H2909.88,^!v0^3&7^7%4^#,D^3#nhe^!B)^3pk^"W3o^"PcControl Consol^.u=686.95,828.77^(ED^)`c^)WF^'@+^(<o^:WFV^!`~^4";42.29^*-P0^%&l^)!-Valve. Mobs w^!~cpawn when^!)V^"{#eith^/v8676.82,842.29^*-P0,3^."<76.82^&"&^(-N^&<5^e"\^"!K^;!k^(3G^0!>^!#@Tinkerer Sniggle^&Wa^%cq^,;?^#"Osole Key^-"<727.48,^!#}5^*-P^4j3^4"-90^*HH^2#Q^(Sb^0#1^##8Igni^!MN^!.dthe Shredd^.&Z3102.42,1105^!3J^%T-izzlecrank's Shredd^.{-Wizzlecrank's Shredd^+zg5^(PGIgnition^%#&Grind^!oNo level 16^"eYis important, du^!C\the^!-M 3^"Cqs being quite hard.
.xp 16^!.4rind to 16^*#&Sup^!9(or Lugwizzle (He patrols^"4zve^""B^!}2)^0"OIgni^!MN^/"43082.15,1031.4^*}W5^&C6>>^!Cv^!&|begin an escor^.eC^,&j^E&8^&?k8^(((^&%T^<&Y^'iF^(QiThe Escap^%>_^#fvlugs
>>2^.,}at^"=ipoint. ^!#*^!/|then wait^&G'RP even^!E-the en^-pP2980.82,1085.5^*f36^&95^#%E^.fT^)0&until Cats Eye Emerald drop^.z:609.08,1321.9^)9C896^@6-54^!!&841.9,1647.15,40 >>Run^%#twest entrance of Orgrimma^#Jv^+!s4224.67,1472.41
.traine^!:&Trai^!2[r class spell^"Y: << Troll Mag^'0~^"!j4440.81,1632.1^-'eInnkeeper Gryshka^(';638^)4TRid^!*j^'!0^%&uInnkeeper Gryshka^&&S638^(o2Doras^"qlind R^!:hM^!bl^"!'^"!Nup^%!IF^"tGM^!bl. Do NOT fly anywher^'0~^"!j4313^!wZ676.25--c:^&!0,45.120,63.889^!tl^&!0^)t`^&!0^)tI^(wO^+'cDoras^(';638^)H#Doras^"qlind R^!:hM^"bl<< ^)'#^#%a^!!@^)%E^(gwRetur^&(@^(eE^+''^(#mto Grommash Hol^'*w^&'j9.02,1917.4^'2EZor Lonetre^-zTZor Lonetre^)z8106^(6"The Spirit^!a?Stonetal^%19^1(}hs >>Hearth to^-e-^4'(^%4j07^!{m407.6^'}&Zargh^,!sZargh^+!\6^)&#etur^&(@^'cd.^34B36^"E834^"UT^,g2ro^)iu86^)tu^#IKThieve^*qlro^'nI328^);w^"kvSilv^%*h^3=b^Nhc^"gK^%!0^5g>^>gp88^(%QEcheyake^&&yUse^"Fqorn of Echeyakee ^%-9bags to summon Echeyakee^#1Chim^!KMl^.tWid^-#?3001.08,443.6^)=C88^6:=^Vhi8^)9hEcheyake^''k^8gh^(+1The Angry Scythec^!S%^N"`Tonga Runetotem^)!w70^!3@^(n'^-ej^&pMonga Runetotem^'%e77^(is^!+Ftagnant Oasi^4o%46.42,-522.480^&!PMankri^-pAMankri^!p-^&ty9^)isonsum^"aIHatred^&!74921^(isLost in Battl^&%CTop^%&2^!;2^."Z05^!|N475^/2NDarsok Swiftdagg^+9+6^)z0Harpy Ra^!Js^'-jarsok Swiftdagg^)8B7^(("^"!TLieutenant^<wm27.89^'%6Apothecary Helbrim^,"6Apothecary Helbri^*&v48^)&fFungal Spore^<wm^".S^!y9Ratchet >>^#y&Ratchet^4ya^!)t-900.83^-)1puttervalv^)zj^"E;^2EY^&!l3^-&f^#=z^&(Fputterv^"KD^%1S483^(#.Ziz Fizzik^2%\^,~9^'%6^2|T^J~)89^!H"^%#,Miner's Fortu^3l#3700^!4b934.61^(+<ebok Mizzyrix^-++ebok Mizzyrix^+7`^)*cDeepmoss Sp^!:%Egg^#":>>^%At cr^!i4^+"2821^!)G1711.5^*A,88^'Pw^%At cr^!i4^,"220^!hE1738.60^9YDNes^&Y%any r^#el^4e`^"TNHorn^"aKFeath^!Wm^+nEthey thrash^*BH5^'B:^%At ches^"C,^+3H>>Save any Sunscale feathers^!PCge^"C,^#d~^,Kf93.62,-1927.77,9^/\63254^!1B2029.12^("332^'5[^+#L^!le^Iz3^,1l^2wu^)Wi^-w!^(w9^.6+11^!<"1272.42^*vk^'ce^>a8^#oV^4[\b^%oL^,{,^)Is^!le
^&Myany^&oW^#ymthe lake^#Ge^!">^"IN^"le(^#k,see a Yell in chat^"WChe^"IOs)^.<642^!3C1209.5^)_g85^(n)oop
.line^!&8^#=z,55.72,42.14,55.49,41.75,55^!jk1.58,55.03,42.24,55.27,43.17,55^!o23.47,56^!L63.28,56^!;n2.58,55.72,42.14^.%?23.3^!!*34.58,25^/'T000.07^!!)8.23,25^0dS59.54,-1196.75,25^0dS5^!Gf-1241.34,25^0dS77.78,-1304.17,25^/'T029.46,-1324.44,25^/'T06^!Yq-1311.61,25^/'T059.86,-1264.31,25^/'T023.3^!!*34.58,25^!ci^|&`egg. You^!mv^!!&s^..u^&a7^#0[^5He1508.8^+f<^(/Q^'!+egg. You^!mv^!!&s^..u^&a7^#0[^.<)97^!7V1535.9^)Ut905,3^**:^#0m^'!+egg. You^!mv^!!&s^..u^&a7^#0[^5>)1529.1^)Zn905^3le3183^!5G2015.6^3kQ^%=u1529.16^1jg3183^!5G2015.6^3kQ^%=u1529.16^1jg318^i!m^U!m>>Finish kil^!2%^:p*^!6*^55U^%98^#C8's Wif^.NZ372^!K?1792.6^)hh49^'|P^+!21997^!7{2373.69
.home >>Set^"I7^"O'ston^!W'Camp Taurajo^1"v188^"!E2387.2^*CZgletoot^-N,Mangletoot^!Mt^&@K^(e_Tribes at W^-Z0^"!*188^"!E2387.20^!Te^)"|^)[J^)"|^)[5^"C~^(YC^&Cn^,Uo^<T-^,S)^<Si^#Qm^&Bf^?Q\^UMY^"L>^)B?^/L-^>Lc32^)VfJorn Skyse^5QP^*Ka--??^HKP^)F~^1.B^=J\8^(|%Altered Bein^%D6^:Of^GOD^#!n^#NA^%!a^1N2^?<zPlainstr^!L\^3,%Kidney^*+f21^3/d1976.6^!na.30^,"5Regthar Deathgat^)Hn85^)%y^";+the D^!ogh^&!CRegthar Deathg^!C3^%!)5^(tHHezrul Bloodmark^3*\76.6^!na.3^')=Regthar Deathgat^-`*Regthar Deathgat^)Hn855^)Kz^%AJB^%B)isQuestC^(A}$"~%/^&&4^"6}CeB^#B)^cBO^,'N025.2^!=844.050
>>^%"B^&vC^'AAbig WC^!A8^*@)2^&?wrequires CeB^%B)^-"*^!:c^m!q^"%s^&Zn^-%d^%!)^<(+^3'N^k!w^%\H0^!,c^&\gunterattack!^%7Q ^!|4^!~J can be very^!~8^!dvolo, if^"LCot no ^#5ygroup ^!,-cons^!P=grouping up^!#tit or kite it nea^"}%building^%[u^!~J giver.
>> Skip this if it's too difficul^-{y1869.19,-288.7^)=B40^(6b^-'f4021^8'J9^'-<^[!a^#&J^&'w^0&;^,"+410^!K:^!jI,8^/?611^"H5545.01,8^/?61460.82,585.55,8^/?61410^!K:^!jI,8^/?611^"H5545.01,8^/?61460.82,585.55,8^/?61410^!K:^!jI,8^/?611^"H5545.01,8^/?61460.82,585.55,8^/?61410^!K:^"jI^#+\Witchwing Slay^02:^-bL R^!43^)O\^4*~1572^"9*2.78^%+_Savannah^'lm^4~W^'1HTusk^-8#^2!{954.15,-^!Vn9^.=lereth^"ytbrea^)9G^#z4^*dk^3z!^'<vereth^"ytbreak^)a:2^(a-Goblin Inva^*i3Makaba Flathoof^.9`kaba Flathoof^(,b65^"g/^%:Mvenge My Village
]=])
TS.Guide:Add([=[

#forever
#disabledungeons
<< Horde Mage
#name 17-21 Stonetalon/Barrens AoE
#version 1
#group Horde Mage AoE
#defaultfor none Horde Mage
#next 21-30 Silverpine/Hillsbrad AoE
]=], [=[
step
.goto 1442/1,-695.02,12.09,50,0
.goto 1442/1,-758.5,116.29,50,0
.goto 1442/1,-890.35,171.65,50,0
.goto 1442/1,-773.15,-13.96,50,0
.goto 1442/1,-695.02,12.09,50,0
.goto 1442/1,-758.5,116.29,50,0
.goto 1442/1,-890.35,171.65,50,0
.goto 1442/1,-773.15,-13.96,50,0
>>Kill Grimtotems in the area
.complete 6548,2
.complete 6548,1
step
.goto 1413/1,-943.1,-265.13
>>Talk to |c#fMakaba Flathoof|r
.turnin 6548 >> Turn in Avenge My Village
.target Makaba Flathoof
.accept 6629 >> Accept Kill Grundig Darkcloud
step
>>Enter^!#`v^""" through^!#`Western path. Make sure you kill all 6 brutes before starting^!#`quest inside.^+!Ein front of^!#`main tent^,%;255.52,93.5,6^/%>367.83,109.78^)#B629,1^)#B629,2^%!.Start^!#`Kaya Escort^,%;343.42,122.80^&!zKay^(!j^+"jKay^+"T^%!\523^(!OProtect Kaya^&!.scort Kaya and stay close to her. 3^)#nwill spawn at^!#`bonfire. Eat/drink before she gets to^!#`cam^-'v455.73,-59.55^**<23^-*-^"!'240.87,-180.03^&#SXen'Zilla^,#<Xen'Zilla^)"}461^("lBlood Feeders^""Q#sticky
#label deepmossegg
>>Click^!!9spider eggs nea^"'ytrees^(%E1069^%*-^#*nthe Deepmoss Spider^,*\^)!.437.92,435.4^0%}574^!+=75.42^0%}677.2,578.68^0%}696.73,454.94^0%}613.72,500.53^0%}574^!+=75.42^0%}677.2,578.68^0%}^n"I^)'f461^++>461^%+-^*!.365.2,878.29^,&zZiz Fizziks^(/:148^!)d^%/'Ziz Fizziks^&'/Ziz Fizziks^&&\109^))dSuper Reaper 6000^,&5requires^*%~#^%%Cwith next^%%/Loggers as^!-9search for Operator^!(4ge^"(_Blueprint^,%F2^%%6#requires^,%~^!%,Venture Co. Operators until^!-9ge^"(_Blueprints^+!/179.10,1168.06,4^.'E232.82,1239.70,4^/1l16.23,1441.59,4^/1l^#1{1291.80,4^01l82.48,1135.50,4^.'E^-!1^!'E^("L9^&-P>>Finish^!31ing^%#1^,!?15.62,1070.37,4^01l38.53,1148.52,4^.'E115.62,1070.37,4^01l38.53,1148.52,4^.'E115.62,1070.37,4^01l38.53,1148.52,4^.'E115.62,1070.37,4^01l38.53,1148.52,4^!'E^2"L^`&W^#+k^%,A^/+[^<,-4^(+hFurther Instruction^#2g.hs >> Hearth to Camp Taurajo^1<O1926.95,-2380.44^,!GJorn Skyseer^(!-32^!3%^%,AJorn Skyseer^&,.Jorn Skysee^'31882 >>^#+dIshamuhale^22fLizard^%)TStormsnouts. Loo^!))m^!*La Horn^(!}821,3^22fLakota1^1+%^+<I2443.75,-1975.07^("D^"<A2038.42,-1711.58^("D^"<A1967.48,-1934.53^0!B37.08,-1887.24^!C1Find &^"?[^""E'mani (Gray Kodo) around^&74^##)his Hoof. If^!/'can't find him, skip this^"?3.
.collect 5099,1,883^(#}3^'#o^""E'Mani^*7Za LOT of Quilboar^.#*their tusks. Save^#.|ood Shard^"0Oge^-",1866^"C>921.02^+CV^#!Z149.8^!!+88.58^+CV^%!757.35,-2056.14^+CV^#!7866^"C>921.02^+CV^#!Z149.8^!!+88.58^+CV^%!757.35,-2056.14^+CV$"2"6$"+"6^')b78^*9687^+HP878,3^))d9^&=Q^&)J^*)2^(*Y^#%PPlainstr^!=2^3%7Kidney^)5q82^&9&^'5V^&*8Go^)'%lake^!AOAoE Turtle^4%8Shell^'1p^"!E3001^"'[265.66^))d80^&5a^6<ea Zhevra^)C'^#!yit^#/iCarcas^.!Z55^".?563.0^!%B^",*1033^&N9^#/<^*#LUs^"*lFresh Zhevra Carcass^%Fvdead^!Cc to summon^(#M^#Jqand l^",g^"!mhis Fang^-!Y44^"1y441.4^*%S8^&4P^h#A^,!W730.68,-840.02
>>Run bac^!1dRatchet^&1%Gazlowe^,1jGazlowe^(1K888^(1<Stolen Booty^123376^"!E900.8^-TlSputtervalv^)!h^#8z^%!S^28i^%"1Sputtervalve^)9&5^'1d^88i^,!700.28,-927.85^'Szebok Mizzyrix^-Tkebok Mizzyrix^)!g65^(!VRaptor^!5\s^(9h69^(!V^,I2 Egg^%8S^+!7690^!,N981.9^'9;Brewmaster Drohn^,"!Brewmaster Drohn^)!g2^)78Chen's Empty Keg^3!>71.22,-894.07
.fly Crossroads >>Fly^!8>rossroad^2#>2666^!)J481.94--??^,"ZTonga Rune^!Sz^*(\0^("+Altered Being^'&~Tonga Rune^!Sz^'&f489^'&VHamuul Rune^!Sz^&&f3301^'&VMura Rune^!Sz^1!k2646^",n22.48^(Zonkrik^.[bnkrik^)"99^)#aConsumed by Hatre^&Z&Top^%WHtower^-24605^!1~475.180^,"ZDarsok Swiftdagg^*=?875^)?NHarpy Lieutena^!FL^#"tDarsok Swiftdagg^)<_76^)I=erena^"<Kfeather^&#.his^"`ts a timed^"=z^-"q58^!G!-427.8^-EsApothecary Helbri^*')^!c)^'-2ngal Spore^'!\Apothecary Helbri^'%v85^(=NApothecary Zamah^2%K595^!@G434.64^#(:^(D&^((*^<D&2747^#@G07.51^%0C^&=!^#3*^(<J^)=q75^2Cw896.5^"CZ7.2^-"OMangletooth^*"-^).CTribe^!1jWa^'BiMangletooth^&!>505^(BD^*BCof Agamaggan^&!u^#!/^%!e^*BCof Agamaggan^3Io16.82^LIP^"H?^%!e^(80^:H`907^'!+Enraged Thunder^#;)^(Jh130^'!+Melor Sends Wor^#*(^-=V16.82^'IP.isOnQ^!f[^!CV^1H_^BIF^"CI^%!e^(Ds^3Io16.82^LIP^"H?^%!e^(80^:H`^s%s^,M7Owatanka2^?L~1856.02^!-H3.1^/K`2362^!3d2616.91^/D7403^!4P2441.25^!K:S^(\+watanka (Blue^,%\^(Jnis^#?C^#JH^'J;^#=?s Tailspi^#@~^!-m^'lv^EJJ^(*!102^!In4^&!*884^'%=Owatank^#iP^,"D68^"LT2461.52,3^8D82691.23,3^0D8^%SY2515.57^"!6^#0F^,'i^3B;bloo^!0%^#Av907^3w-^TVo^"("^%(T^6'q^:(?1^(2"Cry^%60^#%,hawk^BW(^[*H^)?C^&"/^**Y4^kW(^"("^%(T^6'q^:(?^V%P^%/D657.45^3(l39^#(,49.35^1(D^'/F657.45^3(l39^#(,49.35^1(D^'/F657.45^3(l39^#(,49.35^*'}a^)%:^+KNits W^">}^''>1^.to^51%^W#c^"%Q^&<g^8%C^@,{90.47,-2391.9^!F#^#!byour^+9d^#-E Spirit^%!|Wind buff from^):`^&0.accidentally sold any s^!9Z^)/s^"#7^0:f^B;L^!DF^'gSpirit^%!|Win^,7*56/1,182.67,-1315.51,60 ^"ME^#|?lift^!0Btake it into^&(FBluff^+#856/1,38^"aq3^!J(
.home >>Set your^#fCston^!Oj^%(EBluff^+#856^!!@25.64,-1413.06^.I_^!3Atone^%~(^%Hs^"3P^%!)^.3C^'Iv^!3Atone^!~D^(3[^(IuSteelsnap^%E}Go^%#he Pool^!?OVision^+"U202.5,-1058.7^,+B^!"K276.6,-996.12^'Mz^.Cs^6E7^!Cg^)&%^!D"^&%o^;Cs^!"K254.06,-995.78
.trainer^!%sra^%'|class sp^!ZO>>Don't respec to^!Zyyet (i^!'.'ve gone fire spec)^0"[220.24,-1042.7^'OsClarice Fost^.)TClarice Fost^")8^#!+26^(59U^!ujDeath Do Us Part^0"[26.07,-1196.75
.fp^+"k >> G^#|[^*!. flight path^GSC^%oy^/L/^%lYer^"_5e^!)zd^-.C3^"0|788.24^*e!6^302954^!U#272.4^-K6Seereth^"(4brea^)Ng106^)@TGoblin Invaders^.,<kaba Flat^,(u662^)NV^!0mGrundig Darkcloud^&%{652^)/&Protect Kaya^(,Pkaba Flat^*(.64^)OsKaya's Aliv^'@>Seereth^"(4break^(We6^(3iThe Elder Cron^#w5^%%t^"|h235.9^!t>0.0^'HBXen'Zilla^,#dXen'Zilla^)#B4^*y+^"3kFee^!#h^<|9^1{+^D{v^)_%^?`F^!|,926.25,1015.02^'Waammra^!1Nfield^-YKammra^!1Nfield^)#B^"""^&#0^)!p^/|9^!)f47,968.13^!(/Sun Rock^('ySun Rock Retreat^*'_^64W^-z<^>/c213.96,-1065.01^/TFgatha Grim^-a6^#(A^&1j^-(3^')Hgatha Grim^,`N0^!.|^%Z8Forsaken Ai^17N-303.93^!/l8.7^-gmArch Druid^.`3^)%m^"`?^([%^-`0^%2Wrch Druid^7`31490^(Z;Na^!#Eldma^-(&^"!'272.93,-107^!iB^%#uNa^!#Eldman^-huNa^!#Eldman^*gN490^)1mNa^!#Eldma^-(&^/2o^G2?^%&l^&+q^)&Z^68q^(&u^!c?^##NJourne^!3UTarren Mill^f7g if needed
>>R^&6oFrost^!6g^"6[ haven't alread^,nK^"!a8.19^!4S7.92^"3mThe^23hThe^>h@^.d#Go upstair^:c!^Jcp^!bS^&>&^5bE^6_o7.35^"3mOrgrimma^!7:^#3W^&!5
]=])
