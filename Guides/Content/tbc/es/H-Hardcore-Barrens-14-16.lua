-- Tempo Suite · guía de subida de nivel. Licencia: Guides/Content/LICENSE.txt
local _, TS = ...
if TS.Guide.lang ~= "es" then return end
TS.Guide:Add([=[

#tbc
#version 7
#group TBC Guía de Supervivencia (H)
<< Horde
#name 14-16 Los Baldíos
#version 7
#subgroup TBC Survival Guide 1-30
#next 16-18 Tierras Fantasma
]=], [=[
step << BloodElf/Undead
#completewith next
.goto Orgrimmar,48.97,92.84,50,0
.zone Orgrimmar >> Entra en Orgrimmar
step << BloodElf/Undead
.goto Orgrimmar,45.12,63.89
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |c#fDoras|r
.fp Orgrimmar >>Consigue la ruta de vuelo de Orgrimmar
.target Doras
step << BloodElf/Undead
#completewith next
.goto Orgrimmar,48.97,92.84,50,0
.zone Durotar >> Sal de Orgrimmar
step << BloodElf/Undead
#completewith next
.subzone 362 >>Viaja a Cerrotajo
step << BloodElf/Und^'&?^#"F,50.8,43.6^a%}Takrin|r
.accept 840 >>Acepta la misión Nuevo recl^##mla Horda^&#PTakrin Pathseeke^=&V^#"F,55.94,74.40^a%}Vornal|r
>>|c#wEsta es una misión de bajo nivel que recompensa 10x|r |T134712:0|t[Superadhesivo] |c#w(raíz instantáne^!#k10 segundos en enemigo). ¡Esto es extremadamente valioso en situaciones peligrosas y podría salvart^!&=vida!^&#OOmitir este paso si no deseas obtenerlo^)&t18^2&eUn espíritu responsable^&&3Master ^"#V^7),loop^-%Z9.64,73.84,0^-%Z9.64,73.84,6^!)Q^+%W8.11,77.30,6^!)Q^+%W7.27,79.38,6^!)Q^-%W66,80.47,6^!)Q^+%W3.8,83.14,60,0
>>Mata a los |c#eReptadores de espuma pigmeo|r y a los |c#eReptadores de espuma|r. Despójalos para obtener sus |c#lMucosidades^!#OMata |c#eCaparapieles makrura^!"?|c#ePinz^#",^#!(^B!yOjo^!1+^%.d 818,2
.mob +Pygmy Surf Crawler
.mob +Surf Crawler
.^%.d 818,1
.mob +M^"!' Shellhide
.mob +M^"!' Clacker
.isOnQues^!',$"G+k^H'`turnin^#'+Entreg^[&|.isQuestC^#.c 818^O0:The Barrens,62.26,1^!*e^!2d ^%4Ela Avanzada del Puente^"5Kskip The Barren^76A^"!'The Barrens,62.27,19.38^a%+Karg^!#>^&"d^!2d^0"S^82I^&2l2^2--Servicio militar en El Cruc^'"(Kargal Battlesc^F5+CrossRoads1^(4V80^(4HEl Cruce^!!T^#!(The Barrens,51.93,30.32^a%+Gazrog^)3H69^2#yRapt^!.%ladrones^&#BGazrog^8"-44,30.15^a!eHelbrim^(3H149^3#zMaestr^!<mmuelles Vertipeluc^)%)^33;Espora^!/:hongos^&#BApothecary Helbrim^8"-50,30.87^a!eThork^)3H71^2#yInterrupc^%6Alos ataques^&%(5041^3#yuministr^%3i^.*L^!"1^6#=^!."31.93^b"vonga^*",^3>sLas Charc^!#hl Olvido^'>?onga Runetote^"#> << ^")t/^%)~^1#82.24,31.01^a"vSergra^*+k2^3+[^;*d^&%14^2!7La amenaz^"+7os zancudo^!#gllanur^'>@Sergra Darkthorn^"#=#label^+/Q$"u.{ << Orc/Troll^3%%62,29.8^b,`Zargh^("t6386^%Jq^,"\Regreso^)/0^%!?Zargh^"!'^+/bDisruptTheAttacks^/;}Z^/!S^B9lPic^-9A44^%8JGreater Plainstrid^%>gFleeting Plainstrid^#In
#optional^1:6^."0Buscaqua|r,^("*Tejespin^"@"^'")Ca^#?q^+!971^%!)+Razormane Water S^"Iq^(!671^&?%Razormane^!-Dnweav^+>P71,3^"!'+Razormane Hunt^#In^1%Q5.70,27.30
.use 492^!#7Despoja el |c#pBarril Vací^!17Chen|r^!+Ws^!N\y comienz^)#,^#<5S^!;yestá disponible, lo conseguirás más adelante^"!9llect 4926,1,819^(E49 >> ^00kl b^""{v^*"s^&+eShaman
#sticky^%-qFireTar2^1#\4.97,25.23^#TI^/#Z4.2,24.60^#TI^/#Z3.57,25.51^''%u^!*N^&&o Crin^"G'Acero|r o a u^!*N^'&V Crin^"G'Acero^:(eu^!*NlAlquitrá^!Pj^&%-1525^%&"^5%vmob ^3%D^)-v^/)@^0#[3.63,24.50,25^&H4^*#T4.26,24.64,25^&H4^*#T4.81,25.19,25^&H4^,#T^!"-.61^8!<86,26.3^7",5.83,27.15^8!<41,27.41^8!c50,26^"&~^5!`05,26.11^6!<3.5^!!C2^7!d^-"5$#?,}^C-=cad^"L6^"7{|r^![jveas^@4TCabez^"d|^'"#69^%"vSunscale Lashtail^"!qSunscale Screech^,)e^)3GBeaks^*Vq^,%871,29.19^5%A3^!'L28,8^6,C23,28.41,8^:,C9.58,8^4,C2.91,32.90,8^4,C1.31,32.91,8^4,C0^!AZ1.05,8^4,C0^!%u9.77,8^4,C0.9^!')72,8^4,C2^#'+91,8^6,C^&%}^!!;$"e;)$"6Bn4^3AP^D@U^&@y5^5@mzheb^>@1$",Gy^%#k^!LW^0#\^BL?87^3OFLa perturba^"L7termin^(k|^:K5^'<;,2^4(45.78,20.0$"!<2Esper^#YDreapari^"L7^"[kha aparecid^![S^s:K^6.SKreenigSnarlsnou^1Ys56.75^!4b9^68F9^%:`7^"!:^'-ca^"-UGeománticas^0=`^)6;Defens^!Iq^.=4^*5!2^05qGeomanc^,5#2^05@Defen^EE:^%%J^#-WpCaj^!n(de s^&QS de^&G_^&d%Tiene múltiples localiz^%n+de^!#3^"#B^*,l5041,1^*2O^B!m8.69,27.08^'-d|c#e^#!m Gruñucic^,=&^--,^"3Eolmil^"cN^(4}2^%4o^#!m ^("`^?%d^;(M^=(,$#"'d^58%8.38^!":1,3^6(.4^!'o58,3^4(.8.38^!":1^5(-4^!'o58^!'e$"H%<^6%*9^!F/37^5"v3^!J@38^8.V^"C@46^8.V63,23.88^8.V06,23.8^7.W8^!VE3.98^6.V7^!:V4.28^6.V6.87^!"Y5^6.V6.74,25.3^#.3^0"s7.25,25.46^6.V7.52^!F.^7K(7.65,25.08^6.V8^!Cb4.98^6.V8.9^!F/3$#&.3^)TJ^4/s^"TF^#{%$"\H.^)TJ^4/s^"TF^#{%^(H.ualquier^"AQ^!=M^3Gpa^5A+ezuñ^-G94^&P<Zhevr^!g*n^#!( << Tauren^%TG^/#F$#;u9^-&k^+z@allofFire3^%8z^+&@^"#Q^#&:,3^!-557.78^"~# ^#&:^'~Fhacia ^%&:.isOnQuest^!YA^.&lrequires^,&A^66j^#&:,3^!-557.78,1^'+K^#&:,36^!,?8.15,8^&+J^#&:,36^!,?8.15,8^&+J^#&:,36.77^!+68,8^&+J^#&:,36.85^!2e2,8^&+J^#&:,37.24,58.13,8^&+J^#&:,37.86,58.18,8^&+J^#&:,38.05,57.79,8^&+J^#&:,38.93^!,H4,8^&+J^#&:,3^!Hl57^!K4^&+J^#&:^!!?^!"=56,10 >> Sigue el camino montaña arrib^%&[^!H|elf|^/,d^#pQ^)'Q^4&)^*!.,38.52^!#?^cvYelf^()<1525^6KNllamada^!Evfuego^'|C5^!FF^2G{llamada^!Evfueg^(u0elf Joola^'tt^2'k^1%_^!":58.58
.cast 8898 ^"7JUsa la|r |T134732:0|t[La sap^"(hfuego]^"FN6636^-&:^*!.^!!a^!'m22^)6m^!1hManifest^#MOMenor de Fueg^:Cf^%gKscua resplandecie^&k9^'g46^%0nMinor Manifestation of^!i|^?!C^!'m22
>>Haz clic en^&L/land^!<k^'Kk^)%?6^T%27^G#S^D2UFireEnd$#&46^,ea$"58S.dungeon RFC^4-l^%#1^2TG86,19.9^b|KKran^*5v^#%/^F%c^#*hKranal Fiss^3&o$%"TA^4PD6^!HP31.66,10^(Do^!D\alop^"ns^#b<^Cf&^Z?)$#S>>^%'ORatchetE^!mA^2>=68,36.23
.sub^!:f392^':Wa Trinquete^):?84^":0^3>>^&!{^`%bGazlow^!4d^%#18^42Cos filibuster^#hnos Mar^!Ivl Sur^&+OGazlow^%"N^D(,09,37.16^a%cBrago^!fefp^%"A >> Cons^!;Yla r^##Bv^!*+de^)!V^#+MBrago^#e1^`%bPetardol^!J8^"*OfCartel de Se busc^!iP^%#194^2#'El churumbele^3(298^!CN2^(!O^3nMSE BUSCA: Bar^"&`ngavera^3(25^!%K47^'n.puttervalv^':'Undead Warrio^4)024,37.4^P+_|c#b^&".|^!4zfIronzar|r|c#b. Compra un^#<k5353^!<`Espadón] |c#ba este vendedor^)/12024,1,89^#,Fney <0.6397^&"zIronz^!F:temStat 16,QUALITY,<7
.itemStat 16,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<12.^'F)Undead Warrior^6.3BaronLongshore
+^!5iquipa el^:#gwcuando alcances el nivel 16|r^"6i2024^"">coun^%#,^n"W.xp >16^#`P^Z!`^!5iquipa el^6#g^"6i2024^"">coun^%#,^n"W.xp <16^#`P^!20roll$"S&9147^!%6Bastón nudoso^@*q30,1,850^**B5544^|*11.9^4"h^\%|147^!%6Bastón nudos^%Hs2030^+#{30^l#i1.9^&"hOrc$"J"W^%O?2394^!%(Hacha barbada^A0z5^1'D30^#+&^f#I8^2"\^[%l2394^!%(Hacha barbada^'+05^,+%^!0J^j#M8^-a#$"I"M^#%53046^!%*Martil^"<[roc^B'\^!GO^,'06286$"+67^,"U^[%n3046^!%*Martil^"<[roc^"'\^%3|estés^#Q|^03f6^,#h^!S}$""3:^,"U^[%n^7#|$"3#9^+5z^:lt$"w5B^,<O$"/35^<U-^A!E$"O7?Rogu^4Fg$"45C534^"=QCimitarr^B-q7^0#2381^#1!^c"`8.^/-1^%!pRogue^Q!b^&eT^0#k^&-m^#"[^&-[7^k'B8.^'k!$"?&Bómprale una segund^%!)^5#k^!YZtu mano iz^!cbd^!M8^*#<2^>#.7^4"g7^`"Kski^7Zv^:!E^C#{wen^3#J^C'g^a"`^7Zy27,38.39^aUFDrohn^)_Q^!cN^0_@^6c6^&S?21^5T)^3c3^'U[ewmaster Droh^#b|^2&F05,39.41^[UF^#TPTabernero Wiley|r^"j?b^"0s^%:)918^!'_Parg^%a&do boquilarg^66J^!j>b^"0s^%C;79^"9|Zum^!"Smel^7V% << Mage/Warlock/Priest/^"4W/Druid/Paladi^!j@T133918^!'_Parg^%a&do boquilarg^"6Jwson extremadamente baratos, c^"0qtantos como ^!':^"g3home >>Establece tu Piedr^!\khog^"d2^&\[ << !BloodElf !^"P:
.vendor^!c7en^"dpBasura^(if592,20^%)y^%**1205,10^")y << Mage/Warlock/Priest/^"4W/Druid/Paladi^'"JInnkeeper^"'j
.bindloc^"|a392^4"j^(hs87^1fM^,.+.destroy 5088 >>^!%'Elimin^)@#735^#?pnua^!c1instruccion^!fk ^"(&sol^!#&control^"%(de tus bolsas, ya^!v9ya no se necesita|^".S^E.D^'~;o^!m6eSalte^#mf^1fv^!cBa^!ft|c#eCañon^6f|^+m(8^!,jmob +Southsea Brigand^)m&87,2^"lq+Southsea Cannone^(l`^:.HSouthSea^'v[|c#eTazan^+tN^-t?^#~zrtera^%,gwPatrul^!%|lina arriba y abaj^#vV^#"'1963,1
.unitscan Taza^%u`^"oh^,#o#loo^2.y4.21,47.14,0^3l.57,49.14,0^4nV4,49.72,0^1.w4.21,47.14,50,0^3l.57,49.14,50,0^4nV4,49.72,5^(tta^!-se^-gS^+tN^-t?^(~z^%,gwSe le puede en^!%l^")sun^!,Alos camp^!*jo^,t!^"(yunitscan^"&?^!"Q^"&5^)&J^&(,^9&/3^!#d^4#54.40,44.09^8#\62,46.26^6#74.23^!#d0^+"o$#&*M^2#U70,44.3^#"p^2#170,44.07^8#718,44.47$"T(#$".}P^%=O^!|7^0=B^E{}^#=N^!ut^0=B^9uZ^&u}0^5<fenvío perdido^3{S^2#g35,38.45^a>AVertipelu^"vw^#=O14^!~%^0=BMa^!3g^!9<uelles Vertipeluca^'=Q90^6=E^-#k^&%22^L%(Wharf^%A|izzywig$"<'{^5"%^C#n$#>{U^-at$"Vy"FlyToXroads1$#_~SFlyToXroads1$(#{a^@(4$'L~7^?'y$'h~6^?(3$#N~4^?(3$%|{6$">7>$&Q}3^,'|$"L~E^6,C$&"|S^<('$";~3$""&@^f{A^#b\^*&@^+&N^"&;T^!OZs3^3UB09,37.16^aPMBragok|r
.fly Cross^!&:^!p3uela a El Cruce^(w*agok
.subzoneskip 380
.is^!u9C^&e?4^"<)^,#>next^'cWcad^"cNRapt^!z{que veas^)cAs^-c5^!f9^#j'^,i@69^%e_Sunscale Lashtail^"e2Sunscale Screech^#dw^6hV55.27,37.8^3l&48.33,36.75^2c|55.27,37.82,8^3c}53.84,38.52,8^3c}52.63,38.07,8^3c}49.4^!"e20,8^3c}48.33,36.75,8^"f}Ter^!tLde mata^!)GeZheb^!y:^(cAas^-c5^!f9lPezuñ^"y9^'&L4^!Fbmob Zhevra Runn^'%l^!*G^,*'^`)QThork^!l:|c#fSerg^!hn^%_`5041^4ehuministr^%&t^((E^#_\7^4_SLa perturbac^!_@t^"!q^&(=+Thork^1#,1.50,30.87^'_a4^4eiLa z^!!Z^'_a4^4_SServicio milit^"oT^%(E^'>|^&an903^2abMerod^%lWe^"f@Baldíos^&(=+Sergra Darkthor^1<=52.23,31.00^&2oHunte^1KZ51.67,29.9^Pj/^15VBarg|r
.vendor ^!nqb^";&^&MF82^!1|Sharp Flechas^"4_o^&MF8^#M<eavy Shots^"4_de él^!&G^#.Bar^#g#^+-eRegtharDeathgate1^/szZancud^#l8lanu^-wK^4(LRi^!s1^,(.21^%q4Greater Plainstrider^"'wFleeting Plainstrider
.maxle^"FO$"{-k^!.g^/&+^00P5.35,28.41^a.P^#&+|r^'o'5^3s=Los jefes Kolka^'&M^#&+ ^&&#^1#!Barak
>>Recoge^"!|hamp^#%& cargados|r alre^!AW d^!!K Charca^"t6Olv^!lA^(/58^#Ie^10Q5.06,22.54
>>Sumérgete bajo el agua haci^!*,|c#pFisura burbujeant^!lz^'!j70^#Ie^%.jBara^1,#42.82,23.52^+wfBarak Aterrakodo^+/k^5~=bez^'}~Ten cuidado ya^!)Alos golp^!{2^5!D causan MUCHO daño y^!Tj� protegido por u^!&`eRetador^#&"|r. Pueden atraparte^!&cuna red y dispararte desde la distanci^#AG^%"2^%A2b^"!v Kodoban^2%\^w)d^"}zEst^'&6no tiene^!)Aser ^#"4ada aho^"3P^~9_41.6^!(L4^4>E1.6^!(L42,5^4<G1.30,24.31,5^4<G0.52,22.88,5^4<G1.00,21.19,5^4<G0.32,20.69,5^"<#^!#Z|c#e^*5m^"%Qsaban^C1@Gar^!;`^"9TlColmillo^+.b903,1^,0k^%!yavannah Prowl^>!E4.55^!(K3^3<F4.55^!(K3,4^4<G5.09,22.04,4^4<G5.43,22.93,4^4<G4.97,24.0^#!D$"910^u38^%<w^!24^1=9^.1y^&2<1^222Verog el D^!<Qh^'G>^B1_^!G_Roads3^&G. 380^!GQiaj^*GI^40.51.44,30.1^P:9^+2VHelbrim^(??848 >> ^0%GEspor^!'1 hong^(ACApothecary ^#!:^6"F^"V-1.0^b&I^.E@^"A{^0%G^;Aa^%%!8^3#uEcheyake^'#J^.A7^)4l^*"w^2A%6,31.9^cF8ong^)E;87^!"_^2C4^3'8^%%!77 >> ^/#pEl Oasis E^!76ado^&#h^!", Runetote^7'31.93,30.32^a"pGazro^!E:^%""69^3%m^"65es ladrone^'%832^4%-La plata robad^'InGazrog^0Sl6^"e=^,*"Samophlange^/CQ^"65e^,9o$"&@l^-4Gytheclaw^6'25.80,17.03
>>Usa el^!JQ422^"ldCuern^!sf^&*o]^""qinvocar^#@)^&*o^!;O^(@-^&*o^9?l^"T"llej^!sf^&*o^&;OSi^!#2^&*o|r no aparec^!=Apué^!-Wusar^'lq422^"ldCuern^!sf^&*o]|c#w o no le^!=7e el primer^">} al aparecer, salt^#i>paso^+"P8^&6/^(*ouse 10327^##b^&aF^;Lz.abandon^#+-|c#wSi^!#2^&*o|r no apareció despué^!-Wusar^'lq422^"ldCuern^!sf^&*o]|c#w o no le^!=7e ^:#|^#"F^30s, luego regres^!*/a ciudad y acéptal^![Pnuev^!#K^'f;5100,<^68[^w2i^c1)^(f<5100,<^68[$"m(+^M#G^"6[^)0e^2&o40,11.65
>>Haz clic en^%MLConso^"':contro^"WD^#2L94^32CEl churumbele^(\5^3P<El churumbel^7;V2.33,11.57
>>Haz clic en^%MLVálvul^'KY¡^(KM! Dos enemigos^&(0án^*)6que cier^"2( Válvul^+G0900,2^9&v9,11.40
>>Haz clic en^%MLVálvul^'KYUn enemig^&,=rá^*)6que cier^"2( Válvul^+G0900,3^8&v^"'U^@"[^+!K^9,{^Z'U^"&A^H&n^4+V^D&(84,10^""\^()HManitas el Risit^!I%en el edificio^>S)Llave^#I_c^"'5^,!N^&(HTinkerer Sniggles^8!<^Z'U90^4g=^5%}2^E%b^5{[^+U`$"ZeYob Ornery^*d,idney^#":^6sh4.3,12.^3MY54.3,12.3,9^4q34.6,16.7,9^4LE2.6,15.1,9^(Os$"h<I#sticky^,'oEnterRFC^'NW243^"G.hora deberías busca^!a%grup^#*vSima Ígnea
.dungeon RFC^&oODruid^,'oDruidTrainB1
.cast 1896^!GkLanza Teletransporte a: Clar^!5Cla Luna
.^&}nMoonglade
.xp <16^#-} << Druid^.<wMoonglade,52^"T|^"21^\9,Logana^#PIrain 783^!G-prende tus hechiz^"'@clas^!p~wotlk
.tra^!3Q25^!G-prende tus hechiz^"'@clas^"p~BC^&7oLoganaa^!")oldown item,6948,>0
.xp ^"%5.xp >1^%YT$"G%+893^!Sf^:!w^J!N<18,1^!!&>2^%3s^(%+^":O^+&;$"2#q6756^>!|^J!N<2^%3s << !Undead !BloodElf^/IGuT^!4w1
.hs ^"Bktu Pied^!-: hogar^#B=r a Trinquet^#@e6948^6!sbindlocation 392^K!OuT^!4w1^(\K92 >>^%\:Trinquete^2!s<^'}E^0!D^&@NuT^!4w^1u.62.98,37.2^bQsPetard^,5!2^5Zd^24S14^!)W^/47Ziz Fizzik^'Z9Sputtervalv^"3u^3!H^/0.63.09,37.6^bK)Pelard^!Ke^%:H59^2",¡A^!s~la botella!^&!gCrane Operator B^!;{fuzz^J!N62.37,37.6^b#aMebok^)J965^2",^"HV^!)6r^!5W^'"90^!W|^/")Huev^")7araña musgon^(ZYMebok Mizzyrix^F&i^&Fq^"%*^0!463.09,37.16^a%=Brag^"#Qfly^"e'roads >>Vuel^*j3^%"6Bragok^&,*^!7D38^'+J^"!q/^E!i^+jF^Hj7$#3aw^)LQ^?!N$"!g[^"Wk^10;^'TN^&G*^3++Los seg^#l{furios^(n}^4l,^*&n^#".End
.destroy^"TA^#\tDestruye^D\8 |c#wya^!M|ya^![fo nece^#Iq^D'-^'1k2^3&)50^!%l4^a!wDevra^&'yRatchet^('d^(2S^#"fDevra^-'?9^"O4^1'($"q1_^0q2^F7&^@#*$"~6/^@#*$"~6/^.&V^-9C^1,*$#O9_^%!;/^"!B^8.+$"0,'Orgrimmar >> ^%*eOrgrimmar^(KaOrgrimmar^-*P^C,\^)-y$"06P^=#Q^,<"^0#1^054^!\j.skill firstaid,4^!T8|c#wCrea^#4M3685^!4BVenda^"\Iino^"4*hast^"4"tu habilidad sea 40 o superio^!Jqskill firstaid,<1^+e*^&#(,34.18,84.53^a!tArn^!!+^"4bOmitir^'ud si no tuv^!s2suficiente^#4M2889^!4BPañ^"Ssino^"4*^!Hklleg^!mG40^!Hvabilidad^'Jp327^*Jc|T133688^!4BVend^!Hwlino gruesa]^&"|Arn^!;t^5%T^@''5^4&\^(!M^&&8^#!:s^>&/5$"`%he^l#"alcanz^!"+5^8"%4^)!dOficial de^#y~os auxili^(;F^%!)^,%T4^)O_Priest^.Ui^(%g5.59,87.80^Z%N|^!zLfUr'ky^!6E^#[G1^";L^CWMUr'kyo^:_-^#!8^"!'^(%g5.59,87.80^Z%N|^!zLfUr'ky^!6E^""@97^!'9^CWMUr'kyo^(ZK^%!@Shaman^.!2^(%g8.82,36.4^b75Kardri^!f(^#[G019^GWQ^#!d Dreamseeker^:&G^#"{$"2"h91^?fu^&!*^#!d Dreamseeker^0#1Rogue^."i43.05,53.7^b+fShenthu^"Ap^#`q6^!Jk^B!FShenthul^&#'ski^/,'43.05,53.7^b+f^V#"^#?=237^3?3Zando'Zan^M"D2.72,52.95^a!eZando'zan^(Gl237^4QAZando'zan^&??238^3yTDesdi^!0+^/IeZando'za^"M9 << Warlock^8)p48.62,46.95^a!eMirket^'"w145^?l7^'DV^!!V^:-`^%"p$"2"\01^*5A^2!6^'DV^!!V^0+:^%"p^."\7.54,46.7^b"@Kurgul|r y compra^"9473^"9,Grimorio Sacrificio]
.collect 16351,1,89^!-V^%+Uurgul^:-`^%"p^."\7.54,46.7^b"@^E#LDescarg^!@fFuego (Rango 3)^+"v16^;"e^,"9rior^8*&79.91,31.3^bG.Grezz^'&S28^H(_Grezz Ragefis^>(+rior^."&79.91,31.3^bG.Grezz^)9=9^HvdGrezz Ragefis^1%pHunte^9&U66.05,18.5^bT%Orm^"N~^#,W379^H%3Ormak Grimsho^;#SHunte^/#.66.05,18.5^bT%Orm^"N~^#%;64^H8AOrmak Grimsho^1!5Hunte^/#.66.34,14.8^b5%Xao'tsu^(%?4557^&cyna lo^+##tu mascot^'l[^#!3^0"QTroll^#"?/Orc^#"?/^4D@81.52,19.6^[C|^!!8Hanashi^(!,^!i&^%#.el us^!6aBast^"m6^#"jHanashi
.money <0.10^'p!Tauren^5"?81.52,19.6^[C|^!!8Hanashi^(!,64^(:#el us^!6aArc^(G9Hanashi^&"GTroll^%*4/Tauren^%*4^#WK^6*4$"!#A19^3%MHach^"QBdos man^!!~^T%U^<)G81.17,18.69^O#6|c#b^-IDZendo'jian|r|c#b. C^"3zu^!I<T135490^!3jArco reforzad^"N=ba^"O%vended^"P_^%3:3026,1,3281,1^(#|3588
.itemStat 18,QUALITY,<7
.itemStat 18,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<7.4^'<Pendo'ji^!E+^%&=,3^74!^+Z(FoodandWater2
+|c#wEquipa^'ui^5#"
.use^!"C^"!icoun^%"D^m"&^3W91.74,37.8^b1(Thrall^&V+This is a prerequisite quest for^#45re Chasm. Skip this ^!%bif you do not wish to do it|r (NOT TRANSLATED IN :esMX YET)^&C&5726^2BuEnemigos ocult^((uT^!#8
.dungeon RFC^7b#zone Durot^!h%S^"[=^(gsdungeon RFC^)%CDurotar,53.08,9.19
>>Mata ^"3[|c#eFilo Ard^%\Len Roca del Cráneo ^'`tobtengas una |c#lInsigni^!??Ten^#\L$"J#1^%'D^!!V^!&9sOnQ^!"m5726
.dungeon RFC$"0%C^%IG^#!U^1}\^.(6^'(Y^!2(^O(His^!"\C^)"s^1't^7[s^v",^'(Y^!2(^O(His^!"\TurnedI^"!*^@"P49.6,50.^bqPNeeru Hojafueg^)w[5^#Qm^.(HMat^!cpla besti^'?0^"!hFireblade$"E#!^))i7,1^!hepgossip^&#G^"!hFireblade^,)W7$"H)F7^O'v8^j'>7^:&K^#}4OrgPickups$"6,.^_"C^)*.^2!P^*3PEnterRFC
.destroy 14544 ^"19Destruye l^%t64417^!8Z^11P^"owy^"1kya no la necesita^!f-^/!M^"!1EnterRFC^.%852.77,48.97
.sub^!3=2437,^!lsEntra por el port^"3-la instancia a Sima Ígnea.^!EQa en^!"9azmorra^0!O^"19Si es posible, haz^!#Plos miembr^!KBl grupo^!Y[artan las sigu^!#as^!&Wones^&7@^/6anobody has thes^#7!s^I:w^3d`Buscand^!#Gcartera perdida^)&t3^3.Iidiendo fuerzas^!')el e^"&L^C9l^#8M|c#eTroggs Furia^)88y^!8AC^!mAes Furia^(88^+,<3^"A!b +^&6qTrogg^+,<3,2
.mob +^&6q^%mB^*+`3^3!L^\a(au^!GV^'0H2^30=^D&9^!M8^.%hLa vuelt^!+)^1&0^%f'aur^!T[totem^,"-2^:.s^a!eau^!GV^'%y^!M8^.%hLa vuelt^!+)^1&0^%f'aur^!T[totem^2,I2^7*S^"#\^""3s$#!#j#^!D9res^,#4^++pBazzalanandJergosh^)#&Cultores^!9Y Abrasadora^&"`Brujos^!9Y Abrasadora|r. Despójalos para^"D{er^%EUlH^(ZWlas Sombras^!"`^#ETlEncantamient^!.~s^"Q'infiern^.9N5,1^+!o5^%!`Searing Blade Cult^!c)mob Searing Blade^'j(^*!B5^0!4^&E`^!"{aragama^!,4Hambriento|r. Despójalo para^"D{er su^!DlCorazó^!sO^(!m6^#N2b Taragaman the Hungerer^+!D61^0!4^#*2^7'J^""h^%'J^!%k^""h^#'? el Convoca^&UC^'%"8^&)"^%'J^+%'8^&(U^#'?^!!QInvok^-!F28^0!4$%@'7$"2@W^&5O^!HD^05A^HH-^/Bd^2)($"5E48^OCw9^jC?^1&q$"5Az9^j@_^A#@$"+)H^!!p^K%f30^K!n^5'c^)!-$"?#@^&%u30^E%i^?!C^1#@^.H_BarrensEnd^&il^#p7!Rogue/BloodElf !Rogue
.hs >>Usa tu Piedr^!>?hogar^"2"ir a Tranquillien
.bindlocation 348^!4&^#Ifskip 3488^&ilBloodElf Rogue^%p8Rogue
.hs >>Usa tu Piedr^!>?hogar^"2"ir a Ciudad de Lunargenta
.bindlocation 348^"SB^"Ieskip 3487^&il!^#p7!BloodElf^,:jZeptoUC2^,c#45.54,12.14^?cY^%ik!^#p7!BloodElf^%!)ZeptoUC2^-c#0.8,13.8,40 >>Sube^"-qTorre^!H#Zepelín^#cYTirisfal Glades >>Toma el z^#!J haci^"hUCla^"M~^&!=^"!C^!#s^,!<^F#iPorttoSilvermoon^%"'^,!<,61.80,65.06,20,0^#!CUndercity^'ONen^"Ntñas^"!C^!#sUndercity^F#iPorttoSilvermoon^#"&Undercity,62.0,11.3,18^%!flas escaleras^?"PPorttoSilvermoon^#"&Undercity,54.9,11.3^#!CSilvermoon City^!%qe^!9F|c#pOrbe^!}Nraslado|^'"Q^#%|^!"#Silvermoon City,79.70,52.16^a*1Zelani^'T}Asegúrat^!"Ique^!TVentren^!"?^!Yb6058^!YVForzar cerradura^"Y<^!,)un^'/Udespué^!W{^#2<1037^!W%^/2.Una investigac^!/Odiscreta^%wE6^#e0^#|Ytus h^(>3clase^(wZlanis
.xp <16,1^'#j^'.'^"#`^2p:^!"*Eversong Woods,56.43,49.91^#"vEversong Woods^'*9^)+p^&&5^-"%1^'#j^'.'^"#`^#",Eversong Woods,54.37,50.73^a!eGloaming|r
.fly^*3A >> Vuela^.3C^#%BSkymistress Gloaming^("eGhostland^'*d^92_$"G#j^:2_$"%")Gloaming|r
.fly^*3A >> Vuela^.3C^#%BSkymistress Gloaming^("eGhostlands
]=])
