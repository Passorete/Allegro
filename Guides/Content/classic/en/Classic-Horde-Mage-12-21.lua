-- Tempo Suite · guía de subida de nivel. Licencia: Guides/Content/LICENSE.txt
local _, TS = ...
if TS.Guide.lang == "es" then return end
local faction = UnitFactionGroup("player")
if faction == "Alliance" then return end
TS.Guide:Add([=[

#classic
#tbc
<< Horde Mage
#name 12-17 The Barrens AoE
#version 1
#group Horde Mage AoE
#defaultfor Horde Mage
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
.goto The Barrens,52.2,31.8
.target Tonga Runetotem
>>Talk to |c#fTonga Runetotem|r
.accept 870 >>Accept The Forgotten Pools
step
.goto T^0"L0^,!}Sergra Darkthorn|r
.turnin 842 >>Turn in Crossroads Conscription^&"8Sergra Darkthorn^'!Y44^'!KPlainstrider Menace^&&)Troll^"%~^#!(^+"L5,29^(":Zargh^,!}Zargh^(![6365^'!KMeats to Orgrimma^"&*^%!)^)"L1.9,30.3^&"8Gazrog^,!}Gazrog^)![69^'!KRaptor Thieve^+!/^)"L1.99,29.89
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|t^)!zInnkeeper Boorand|r
.home >> Se^!+Hr Hearthston^!*0^''.^&#=^.!@^#&@wind^8"J5,30^))<hork^-)!hork^*(_1^'"fDisrupt^"+5ttacks^&"s5041^'"fSupplies for^!*,^''.^8"J5,30.4
.fp^!"?^('.>> Get^!*,The^)'/flight path^1&,>>do NOT go^+#o^2"D5^"#B^+#-Devrak^('G^#%'^%'6^0#u^%#<Devrak^(%08^(&JRid^!*0^A#k^!"g1^&!yApothecary Helbri^-/3Apothecary Helbri^*.p48^'!YFungal Spore^'&-1492^'!YWharfm^!2@ Dizzywig^"!<#sticky^11{>>Check this location^!%hChen's Empty Keg. Loot it^!0Wstar^"#squest, otherwise you'll get it late^2#"5.7,27.3
.collect 4926,1,819^'&V19 >> ^#!UChen's Empty Keg^6!<5.6,26.6
>>Kill Quilboar^!/ythe area
.^%1y 871,2
.^%1y 871,1
.^%1y 871,3^&#N!Undead
#sticky^11{>>If^!"/Flawed P^!6GS^!."in^".0bags has less^"6t10 minutes left, drop it, then go back^!%@loo^"%7Purple S^!."next to Ak'Zeloth again^&)F926^()9Flawed P^!6GSton^'2=^;!DBeakCave^%"Csome^*2Ps en route if^'7Ytime on Flawed P^!6GStone^#%Ithem^!%bBeaks^)!a44,1^.!M^0"b0.4,22.0,20 >>Run up^!"/mountain her^'2=^&!Dlabel BeakCav^12*47.6,19.2,20 >>G^!*0the c^!7Qurrounded by B^!&3g Blade orc^"1H^)"%>>R^!0Mcli^!+he Alt^2/v48.0,19.^!(U^%*:86,1,924^(#-92^%"}^;(3^!%2^"5b^!'>^"=Nse^.#C^!%-^#5bHeads -^)*smore^%*d^'#+69^#"|^%%5^*%(^4#B^1"f8,32.^*(U^&"~
>>Top o^"'otow^3*`^#-u9^52e^%9I^!2A^%&'^225^*2q^'2J^(,SThe^%26ion En^(9ZDarsok Swiftdagger^-5Karsok Swiftdagger^*;s7^'!<Harpy Ra^!#f^n@.4^(!z^1>=^@>o^(=!The Zhevra^9&NCrates^'&.zormanes while getting^#7Nates^!,dkilling Kreenig^*.K2^,.M2,2^@&N^%#_ brown box^!7Uund^4.}5041^&&P^"(kKreenig^%#wK^"!0 Snarlsnout^#*Thi^"*Ihis Tusk^1&a8.6,27^+*#72^#43^%!9^##O^0&`8.5^!61,40,0^1&a8.4,27.0,40,0^1&a8.5,25.8,40,0^1&a9.4,24.8,40,0^a!~^0&`6.7,25^!;CFinish^&"vthe^(#B^B"e^F4,^!!'any^##ws^5+kHoove^+/y5^B/h62.3,2^*?h^%8=^-?F^%8=^(,-92^)+}^!.3emon See^#E3^M"-. Mak^!4+^!<l^"6_4 before entering Ratchet^0!458.03,19.76,150,0 << ^6!:63.9,35.8^2!U^#/tfloor^%/mbuilding^0!462.7,36^+H>lowe^/H-lowe^)-;8^(-.Southsea Freeboot^8,u63.1,3^!'Bfp Ratchet^)BgRatchet^.BI^0!463.0,37.2^'1[putterval^!=1^*2Jputtervalv^*"_9^(FHSamophlang^";%
>>C^&9GWanted poster. You can bank^!;) too^%<gwan^1%n62.6,37.5^'"Z9^(15WANTED: Baron Longsho^#;&^0!462.4,37.7^&#)Mebok Mizzyrix^,"uMebok Mizzyrix^*3<^(15^%7Worn^7"/2.3,38.4^,"uBrew^%D<roh^*2/^!Av^&Q6^-Ag^%#(Brew^%D<roh^(1A2^(Ik^3Ah^&/M^"3-^%)F^%,{^&)Fmob^6G'87^+/u87^%5T^0"w4.2,47.1^51v63.6,49.1^51v^!&!49.7^51v64.2,47.1^51v63.6,49.1^51v^!&!49.7^51v64.2,47.1^51v63.6,49.1^51v^!&!49.7^%1P^!,w^,%S^03}H^!+B^'*~9^&*q#requires^&)G^:*I^6)y^%)<^!/\^%)/^2/N^-04^'+}^,b\Missing Shipment^')>^!+s^%)/^M+f3^3)j^1PM^()@^#P_^%)/^2PM^&)=90^,3DMissing Shipment^&(s^2PM^'+}^,@KMissing Shipment^(+~6^(_/iner's Fortu^#Ip^T!Y^%)<^!P[^)3AMissing Shipment^.05^'5l^(Y*Stolen Booty^94J8^!5"6
.fly^,_)Fly ^#"6^G_`^Da#^#!_^#`#^&'u^8_p^'G;^-!S^-FA^mE'^)&j^(C;^>Cm903^(f\rowlers^%6j^#"/^EJe^:I&their Kidney^*@j21^&Gc^"4#RegtharDeathgate1^1QI5.35,28.41^_i7Regtha^*KM5^(-8Kolkar Lea^!K+^&'}55^)\(entaur Brac^)-WRegthar Deathgat^#)?^+!hKodobaneT^!#(^%!S|c#eKolkar Wranglers|r^!H:|c#eKolka^!UTrmers|r^3!=|c#lBracers|r
>>|c#wThis^"_2 does n^!p~v^!bJbe ^%!gd now|^*OC55,1
.mob Kolkar Wrangler
.mob Kolka^!UTrm^#s=^-VWarak
>>C^#W}|c#lLaden Mushroom^!#>^!Z-^!'9^-uE^a"U48^7Hp45.06,22.54
>>Dive underwater^%Z=|c#pBubb^!H<Fissur^!.V^(Gs0^,LS^"!*^0'>2.82,23.52^)#[^!!*^&#l^&#"^)52|c#lHead^&"YBe careful as^!#7^!!*^&#l|r's melee hits deal^#z>of damage^!#;he is prot^"y@by a^1#S|r. They^!>Vn^"n(^"e6hoot ^#W#from ranged distanc^!.V^(!{0^%(l^+"w^8&S^s-(^%/{^!,&^%/l^6+v^(@CVero^"N8Dervish^'/}^!+[^&A(^F+K.is^!}}C^'!+5^+SO^+*i$",-=^%/{^!,&^%/l^6+v^(@CVero^"N8Dervish^>+=^3_"law^(\d$"'f0^84j^0#D1^"Va5^5B"4^!iU0^7WC41^"Va5^5B"4^!iU0^%WC>>Don't focus on^&\Gall^#5#m now^,3v^++LClaw^&\d^%5,^30%Claw^"\5Tus^2dW41^"Va5^)fn03^8,[0.2,18.9^5B"40.7,14.6^5!942.6,15^7H"^>!B40.7,14.6^5!942.6,15^%H"^#"gHarpie^4"VTalon^*9u67^&"~^B&?3.8,12.2
>> I^"PCstill didn't^!&qthe Heavy Spiked Mace cons^!eptr^!>pbuy it^".HVrang Wildgore << Druid/Warrior
.vendor^!Sdo vendor at^"yhguy if need^%Y)$"(:h^0BW4.3,12^8f[4.6,16^7N`^>'N54.3,12^8f[4.6,16^7N`^3&B^#-K^3!Uhe^!C2^3q/^"Wno^"QEControl Consol^1u_52.4,11.6^(FK^)a8^)Y&^'A6^(=|^:Y&V^!Ya^2BW4,11.^*sd00^%!)^)WpValve. Mobs w^!y*pawn whe^!{J^#tHeith^3vV2.3^1!w3^3"23^##:^*!o^k#|^""e^;#&^(4J^0"U^!%VTinkerer Sniggle^&Y?^%dC^,<B^##hsole Key^3"28,10^,!t^9ja^.#=90^*IM^2"z^(Ml^0"U^#"_Igni^!H`^!)~the Shredd^3vV6.5,^!_i^%N7izzlecrank's^'!O^,V\izzlecrank's^&!O^*I}^(QP^%!d^%!tGrind^!p(o level 16^"f9is important, du^!Dkthe^!.f 3^"E"s being quite hard.
.xp 16^!/Irind to 16^*%FSup^!:1or Lugwizzle (He patrols^"6*ve^"#f^!}V)^0#t^&!d^4#U6.3,8^*'-85^&DC>>^!E'^!(<begin an escor^2ka^%!2^,V\izzlecrank's^&!O^*;!8^("O^%!d^'!+izzlecrank's^(!O^&d0^(SsThe Escap^%?d^#gVlugs
>>2^..9at^">npoint. ^!%K^!16then wait^&H,RP even^!F2the en^1q&55.3,7^+pf6^&:?^#&j^.g7^)1=until Cats Eye Emerald drop^1:m61.5,4.3^*ba6^>7=Orgrimmar,11.5,6^"z# >>Run^%&9west entrance of Orgrimma^#L"^""UOrgrimmar,38.79,85.68
.traine^!5ATrai^!.%r class spell^"SM << Troll Mag^%,FOrgrimmar,54.2,68.6^,":Innkeeper Gryshka^((k638^)5uRid^!,5^'"i^%(E^.!2^&('638^(ouDoras^"sKind R^!<"M^!cu^%&%Run up^%#'F^"u(M^!cu. Do NOT fly anywher^/!`45.120,63.889^!uI^&!U^)u=^&!U^)u*^(y*^+!@Doras^((k638^)I.Doras^"sKind R^!<"M^"cu^,!l^#(DDora^'FE638^(c-Retur^&#(^(`[^+!l^#&#^##*Grommash Hol^%&Q^("P9.1,38^({YZor Lonetre^-t@^)!<^(3(106^(7FThe Spirit^!bOStonetal^%2e^1*Uhs >>Hearth to^-f9^2(e^,5\6,29.9^'!Eargh^,!0Zargh^+#_6^)'e^4"I.^8f.9,30^1hCro^)k"86^)u_^#JYThieve^*l~ro^'i_328^)7F^"g.Silv^%&S^490^Kcz^"bg^%#I^5bW^>c-8^)"{Echeyake^&)2Use^"HCorn of Echeyakee ^%/0bags to summon Echeyakee^#3/him^!Lwl^.uvid^2&[5.5,17^+1!8^;;|^Nj,^!"{^%!fEcheyake^'*&^6!:90^(-,The Angry Scythec^!MJ^8jF0,31.9^-"<Tonga Runetotem^)#c70^!/7^(iL^-a4^&kuonga Runetotem^&!*877^(e<^!'dtagnant Oasi^9jH0^!"~60^&"&Mankri^-qwMankri^!qb^&vI9^)kJonsum^"b~Hatred^&!i4921^(![Lost in Battl^&'vTop^%(d^!=&^3+G6,30.9^-13arsok Swiftdagg^+;%6^){_Harpy Ra^!LS^'03arsok Swiftdagg^):<7^(#aHarpy Lieutenant^:sJ0,30.20^&"&Apothecary Helbrim^,"vApothecary Helbri^*"U48^)"EFungal Spore^>sJ3^"swRatchet >>^#sbRatchet^9{5,37^!Ui^*+cputtervalv^)|>^"G,^2GH^&%E3^-)<^#?s^&*}putterv^"M/^%4"483^(&dZiz Fizzik^6!e63.30,38.4^'"q^2~)^,A>^0~(^*|=^!Cl^%!{^G},40,37.7^('lebok Mizzyrix^-'Yebok Mizzyrix^+4'^)'4Deepmoss Sp^!6CEgg^#!e>>^%=j cr^!da^/=>3.6,49.2^*,<8^'SZ^?!Z2^"!5^#I[^3ZyNes^&Z\any r^#g:^4g.^"V2Horn^"b~Feath^!ZG^+osthey thrash^*D?5^'D1^'!Zhes^"D}^+5s>>Save any Sunscale feathers^!S)ge^"D}^#fJ^/([7.4^"Me9^4W?8.0,53.9^(!.32^'20^+9F^!h8^Iti^,.A^2sK^)SP^-qS^(qm^32Z6,42.7^*yD^'eG^>b|^#q0^4_Gb^%q'^,|f^)Ko^%"`^#Olany^&q1^#"6the lake^#Ie^!&+^"KK^"n<(^#lbsee a Yell in chat^"Z2he^"KLs)^34295,41.77^*N8^(ihoop
.line^-!172,42.14,55.49,41.75,55.09,41.58,55.03,42.24,55.27,43.17,55.78,43.47,56.15,43.28,56.08,42.58,55.72,42.14^3!772,42.14,25^3#H5.49,41.75,25^3#H5.0^%"|^8!<^%"n^7!<^&"c^7!<^&"T^5!<^("I^5!<^("=^7!<^+!l^~)Legg. You^!i"^!&#s^.+(^&ZM^#,l^5DY46^*.*90^(+d^'(Segg. You^!i"^!&#s^.+(^&ZM^#,l^3%05,46^,a"5,3^*,Q^#2}^v"10,46^,uL5^8mm7.3,53^7kw52.0,46^7wd57.3,53^7kw52.0,46^7wd57.3,53^7kw52.0,46^7wd57.3,53^7kw52.0,46^%wd>>Finish kil^!.C^:kB^!2B^51p^%5J^#?A's Wif^13[49.3,5^+j&49^'}T^/!345.6,59.0
.home >>Set^"K5^"P|ston^!YYCamp Taurajo^5&G44.5,5^!:"^'EYgletoot^-P&Mangletoot^!Om^&BO^(f|Tribes at W^+[\^)!-44.5,5^!:"fp Camp Taurajo^)VGCamp Taurajo^)V2^"@1^(T@^&@"^,Pp^0!4^'Nz^,N.^<Nn^#Ms^&>z^DMc^MI\^"NK^)DU^/N:^>Np32^)YjJorn Skyse^?!s^-Id^9MN^)I1^10w^=Lk8^(vMAltered Bein^%@Y^4)f3^"oO^DK[^#!(^#J[^%"*^1JJ$":|l45.39,28.4^-UtRegthar Deathgat^)K085^)"~^"=[the D^!q;h^&#VRegthar Deathg^!EV^&t)^(uzHezrul Bloodmark^A!T^%#URegthar Deathgat^-b6Regthar Deathgat^)K0855^)HE^%>+B^%>eisQuestC^(>Z^O!TRegthar Deathgat^)K085^)"~^"=[the D^!q;h^&#VRegthar Deathg^!EV^&t)^(uzHezrul Bloodmark^,"b^"3lCeB^#>e^c?0^2%#87,40.80
>>^%"<^&y?^'D<big WC^!D3^*!72^%!)#requires^(!s^3%#7^n&Q^)Q<^.";^D%i^!!&^3%#7^e&Q^%W~0^!*<^&Y<unterattack!^"!'>> ^!w)^!z< can be very^!z*^!aFolo, if^"I+ot no ^#3>group ^!)econs^!L|grouping up^!!Iit or kite it nea^"~jbuilding^%`A^"""giver.
>> Skip this if it's too difficul^1}d44.33,28^!G5^':)0^(9{^-+54021^:*z4^f&:^#"M^&#{^0">^/#Z39.8^!fF,8^3;|37.4,15.8,8^3;|40.3,15.2,8^3;|39.8^!fF,8^3;|37.4,15.8,8^3;|40.3,15.2,8^3;|39$")"-^#"-^%.SWitchwing Slay^054^-dD R^!7+^)Ql^9-t1.4,24.5^%.SSavannah^'n_in^!'Larea^3.BTusk^-4p^6-q35.3,27^.8YSeereth^"tSbrea^)68^#ts^*`_^3t`^'9\ereth^"tSbreak^)[02^(["Goblin Inva^*e!Makaba Flathoof^.6M^*!?^(/O65^"h}^%==venge My Village
]=])
TS.Guide:Add([=[

#classic
#tbc
<< Horde Mage
#name 17-21 Stonetalon/Barrens AoE
#version 1
#group Horde Mage AoE
#defaultfor Horde Mage
#next 21-30 Silverpine/Hillsbrad AoE
]=], [=[
step
.goto Stonetalon Mountains,80.7,89.2,50,0
.goto Stonetalon Mountains,82.0,86.0,50,0
.goto Stonetalon Mountains,84.7,84.3,50,0
.goto Stonetalon Mountains,82.3,90.0,50,0
.goto Stonetalon Mountains,80.7,89.2,50,0
.goto Stonetalon Mountains,82.0,86.0,50,0
.goto Stonetalon Mountains,84.7,84.3,50,0
.goto Stonetalon Mountains,82.3,90.0,50,0
>>Kill Grimtotems in the area
.complete 6548,2
.complete 6548,1
step
.goto The Barrens,35.191,27.791
>>Talk to |c#fMakaba Flathoof|r
.turnin 6548 >> Turn in Avenge My Village
.target ^,!i
.accept 6629 >> Accept ^##(undig Darkcloud^""B>>Enter^!"qv^"!0 through^!"qWestern path. Make sure you kill all 6 brutes before starting^!"qquest inside. ^##(undig in front of^!"qmain tent^9#V71.7,86.7,6^<#Z74^"%4^*"U629,1^)"T629,2^""B>>Start^!"qKaya Escort^9#V73.5,85.8^&!*Kay^'!d^,!zKay^+!daccept 6523 >> Accept Protect Kaya^""B>>Escort Kaya and stay close to her. 3^)**will spawn a^"#-bonfire. Eat/drink^&&Ehe gets to^!#,cam^:.&75.8,91.4^*)[23^+)J^5%L4,95.1^&"NXen'Zilla^,"8Xen'Zilla^)!y461^(!hBlood Feeders^"!M#sticky
#label deepmossegg
>>Click^!#,spider eggs nea^"'5trees^(#J1069^%)J^#*0the Deepmoss Spider^,)}^7"v57.5,76.2^>%.54.7,71.9^>%.52.6,71.8^>%.52.2,75.6^>!B53.9,74$"="A52.2,75.6^>!B53.9,74^I"A^)&u461^+*b461^%*M^8!<58.989,62.599^,&"Ziz Fizziks^(.s148^!(}^%._Ziz Fizziks^&&5Ziz Fizziks^&%d109^)(}Super Reaper 6000^,%;requires^*%'#^%#Iwith next^%*3Loggers as^!2osearch for Operator^!-Ige^"-uBlueprint^,*J2^%*:^3!I^#*2Venture Co. Operators until^!2oge^"-uBlueprints^9#O62.8,53.7,4^<%G61.7,51.5,4^<%G66.8,45.3,4^=1<1.7,49.9,4^?1<3^"%)4^<%G62.8,53.7,4^!%G^(*G9^&,d>>Finish^!2king Loggers^9#O64.1,56.7,4^=1<3.4,54^@#s^H!L3.4,54^@#s^H!L3.4,54^@#s^H!L3.4,54^&#s^2'D^o*a^#).^%)c^/(}^<)K4^()+Further Instruction^#1I.hs >> Hearth to Camp Taurajo^5;k44.9,59.^-ABJorn Skyseer^("v32^!7e^%"bJorn Skyseer^&"EJorn Skysee^'7q882 >>^#!}Ishamuhale^27GLizard^%,uStormsnouts. Loo^!,Fm^!-ma Horn^(#y821,3^27GLakota1^1.B^/!35^!BY3.1^&%H^)!-46.0,49.2^&%H^)!-^!*t52.5^&%H^)!-45.0,51.8^!BQFind &^">{Lakota'mani (Gray Kodo) around^&6!. Loot his Hoof. If^!,Mcan't find him, skip this^">O.
.collect 5099,1,883^&"18^!5c^#&`^#"FMani^*<Aa LOT of Quilboar^.%{their tusks. Save^#2@ood Shard^"3uge^1#}4^!/v2^+I#^*"p7.1,53^+I#^,"p2^"*~^(H~^,((^!##^*I"^*"p7.1,53^+I#^,"p2^"*~^(H~^,((^!##^*I"^*"p7.1,53^+I#^,"p2^"*~^(H~^,((^!##^*I"^*"p7.1,53^+I#^,"p2^"*~^"H~^'%`78^*<t87^+Mz878,3^)!-9^&BC^&+G^*+/^(,U^#'[Plainstr^!B#^3'@Kidney^)9@82^&<c^'9(^&,5Go^)).lake^!FSAoE Turtle^4'AShell^%4f^**s5.5,42.6^)!-80^&90^6::a Zhevra^)A|^#'@it^#+lCarcas^%4f^)!G61.0,32^"H{^"(91033^&Mg^#+?^(,U>>Us^"&}Fresh Zhevra Carcass^%F"dead^!BY to summon^(,V^#J<and l^"(w^"%@his Fang^1%.9.9,30^*Jy88^&6\^h&t^0"h2.7,36.3
>>Run bac^!3bRatchet^&3"Gazlowe^,3hGazlowe^(3I888^(3:Stolen Booty^54.63.0,37.2^,3hSputtervalve^+5j4^(3:^24i^%3!Sputtervalve^)5&5^'-t^84i^/"g2.4,37.6^'SCebok Mizzyrix^-T6ebok Mizzyrix^)%@65^(#'Raptor^!7Vs^(#469^(#'^,N! Egg^9!}3,38.4^&!VBrewmaster Drohn^,!>Brewmaster Drohn^)%@2^)93Chen's Empty Keg^8#w1,37.1
.fly Crossroads >>Fly^!:6rossroad^6!}^!I}31.^-<!Tonga Rune^!S'^*%@0^(#'Altered Being^'"dTonga Rune^!S'^'"J489^'"=Hamuul Rune^!S'^&"J3301^'"=Mura Rune^!S'^5!|52.0,31^)(Nankrik^.c%nkrik^)"z9^)'>Consumed by Hatre^&aDTop^%_jtower^1!;1.60,30.90^,#;Darsok Swiftdagg^*?:875^)AFHarpy Lieutena^!Iz^#"KDarsok Swiftdagg^)>W76^)Lierena^"8`feather^%--This^"`@s a timed^":.^1!;1.4,30^.*JApothecary Helbri^*"{^!bQ^')wngal Spore^'"NApothecary Helbri^'!j85^(9cApothecary Zamah^6!@1.5,30.3^#*|^(E{^(*j^@E{53.0,52^!EK^!2w^&?)^#5Z^(>Q^)?z75^8En6,59^."{Mangletooth^*%w^)"ETribe^!4?Wa^'DdMangletooth^&!l505^(D?^*>Qof Agamaggan^&"P5052^("D^*>Qof Agamaggan^8En8^HEN^"DA^%"A^(4k^:Db907^'!`Enraged Thunder^#7_^(Fg130^((Nelor Sends Wor^#,w^9#&.isOnQ^!l&^!Ef^1"!^D"e3^("9^(G#$#(#,elor Sends Wor^#,w^,I&Owatanka2^CHk4^!_32^5H:9.2,62.6^3@/9^!_`.^"p+S^(YGwatanka (Blue^,#Q^(Lais^#Aa^#L;^'L.^#?_s Tailspi^#C8^!0C^'s#^EL=^(,\102^!Ka4^(KY4^'#4^%!/^6&42.5,60.3,3^8FI63.7,3^3F(^!N961.1,3^(w"^,#P^3>Ybloo^!,_^#>6907^7v9^LQI^"#i^%%>^6#Z^:%*1^(.UCry^%2b^#!jhawk^?"p^[-&^)A[^&%u^*-54$"l"p^#!jhawk^:,*63.2^8%G^!#f6^6%G4.8,63.2^8%G^!#f6^6%G4.8,63.2^8%G^!#f6^*#`a^)#S^+MPits W^"A6^'*%1^,z7^43M^W'L^"#m^&?#^8#_^E/J54^!8(7
^'%Qyour^+66^#*6 Spirit^%#[Wind buff from^)72^&,qaccidentally sold any s^!6.^),W^"#E^078^B8!^!@j^'c(pirit^%#[Win^,3\^"%=Bluff,32.0,66^!sI ^"IY^#z{lift^!-*take it in^-!V^7!b45.814,64.711
.home >>Set^"%+^"glston^!Qq^*!S^7!b61.538,80.91^-Gv^#5wtonehoof^)Mf^"6(^%!~^.5w^'L)^!5utonehoof^)62^(F7Steelsnap^%BAGo in^#%OPool^!<"Vision^3![0^!0[.0^+(H^)!P23.00,21.^(hd^.@:^6A\^!@/^)"3^!@F^&"!^;@:^)!P25.16,20.95
.trainer^!!ora^%+/class sp^!\Z>>Don't respec to^!_%yet (i^!*>'ve gone fire spec)^8!O8.4,27.7^&"\Clarice Fost^.,fClarice Fost^",G^#%026^(7~U^!ypDeath Do Us Part^8'd7.003,49.832
.fp^+!D >> G^#yf^*!C flight path^GNd^%kO^/HV^%h?er^"YFe^!')d^0+V39.2,1^#Zw^&a*6^7-A35.3,27^.MzSeereth^"%<brea^)K1106^)C2Goblin Invaders^./Lkaba Flat^,+{662^)P}^!"wGrundig Darkcloud^&!*652^)25Protect Kaya^(/dkaba Flat^*+364^)S7Kaya's Aliv^'Bz^/!>^(Z{6^(6cThe Elder Cron^#qm^"!l^5}}3,95^(2zXen'Zilla^,!MXen'Zilla^(!,64^*sc^"1#Feeder^*U:^@vs^1u`^DvK^)Y?^=Zb^2"U47.5,5^)`GTammra^!4{field^-\+ammra^!4{field^*#0^!&/^&'=^)&!^(!,^2"U45.12,59.84^!+:Sun Rock^(+'Sun Rock Retreat^**j^68%^-|)^D3(70.0^3W=Magatha Grim^-[m^#%J^&.~^-%<^'&Qgatha Grim^,[*0^!,,^&|Lorsaken Ai^84v78.62,28.56^-/Qrch Druid^.Zj^)#*^"b}^(_d^+!/^'5t^7!;^(c*90^("0Na^!'3ldma^++4^,!h5.65^!au2^&"YNa^!'3ldman^-kCNa^!'3ldman^*j"490^)"wNa^!'3ldma^++4^561^G5W^%"4^&(N^)"#^65s^("<^!_h^#",Journe^!0JT^!.{ Mill^j4h if needed
>>R^&3lFrost^!9\^"9P haven't alread^,p[^*7S6.8^!Nw^"6[The^26UThe^AjW^*f?Go upstair^:eA^Jf4^!dv^&A2^5dh^3b5^!*K34^"6[Orgrimma^!!U^#6FOrgrimmar
]=])
