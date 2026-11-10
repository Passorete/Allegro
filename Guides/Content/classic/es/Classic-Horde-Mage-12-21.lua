-- Tempo Suite · guía de subida de nivel. Licencia: Guides/Content/LICENSE.txt
local _, TS = ...
if TS.Guide.lang ~= "es" then return end
local faction = UnitFactionGroup("player")
if faction == "Alliance" then return end
TS.Guide:Add([=[

#classic
#tbc
<< Horde Mage
#name 12-17 Los Baldíos AoE
#version 1
#group Horda Mago AoE
#defaultfor Horde Mage
#next 17-21 Espolón/Baldíos AoE
]=], [=[
step << Mage
#era/som
#completewith next
+Ten en cuenta que has seleccionado la guía de AoE. Suele ser mucho más difícil que el de mago a un solo objetivo, pero es MUCHO más rápido
step << Mage
#som
#phase 3-6
#completewith next
+Ten en cuenta que has seleccionado la guía de AoE. Subir en AoE suele ser mucho más difícil que jugar con un mago a un solo objetivo, y también es más lento debido a los recientes cambios que aumentan al 100 % la experiencia de las misiones en SoM
step
.goto The Barrens,52.2,31.8
.target Tonga Runetotem
>>Habla^!#H|c#f^"!8Tótem de Runa|r
.accept 870 >>Acepta la^!!wón Las Charcas del Olv^%&7^8!a0^%!)^!#H|c#fSergra Espinoscura|r
.turnin 842 >>Entrega la^!!wón Servicio milita^!#~El Cruce^&!ASergra Darkthorn
.accept 844 >>Acepta la^!!wón La amenaz^"""os zancudos^!"!lanura^&&4Troll^"&,^2!`5,29^(!CZargh^%!)^!#H|c#fZargh|r
.accept 6365 >>Acepta la^!!wón Entreg^!""carne a Orgrimmar^6!f1.9,30.3^&!AGazrog^%!)^&"P^"!/^)'V69^2"3Raptores ladrones^9![9^!"o9
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|t^!!&^!"Pel^"'sabernero Boorand|r
.home >> Establece tu Piedr^!!thog^4%UInnkeeper Boorand Plainswind^8![5,30^)(=hork^%!)^''whork^*'V1^2"3Interrupc^!""^##Zataques^&"@5041^2"3Suministros para^'%O^7!Z5,30.4
.fp^!!NCrossroads >> Consigue la rut^!%avuelo de^+!v^,*H>>NO vayas^*(z^7!f3^.#JDevra^!#5^#,:^#)F^0,-^:)-^%#YDevrak^()O8^3+1Un viaj^E({^!!M1^&#ZApothecary Helbri^+.3^#&<Boticario Helbrim^)#448^3)Bspor^!-8 hongo^'"M1492^2"?Maestro^!2zuelles Vertipeluc^"*N
#sticky^11}>>Revisa esta ubica^")Zen busc^!&)El barril vací^!!qChen. Despójalo e inici^)"),^")T contr^!#'^!65tendrá^#5ytard^2035.7,27.3
.collect 4926,1,819^'"u19 >> ^0"el barril vací^!!qChen^6%%5.6,26.6
>>Mata^#5dJabaespine^"0Qa zona
.^%!F 871,2
.^%!F 871,1
.^%!F 871,3^&'\!Undead^;!PSi la^(+_energí^"#9imperf^"7A^"4ptu invent^!#'tiene men^"0S10 minut^!5`stantes, tírala, luego regresa y despoj^!%i^#"EMorada junto a Ak'Zeloth de nuevo^&,J926^3,=La p^A"D^D#!BeakCave^'#|algunos Z^/6O por el camino si^"!js tiempo mientras realizas^)%h^"#`p^A"D^)'F^#.k^!&ler Picos^)#244,1^.#!^0%:0.4,22.0,20 >>Sube corrien^"=2montaña por aquí^/#!label BeakCav^1&U47.6,19.2,20 >>Ve ^!%icueva rodead^!#gorcos Filo Ard^!AG^.!o>>Haz clic derecho e^!0&Alt^23"48.0,19.^!*,^%,,86,1,924^(#"92^%"q^;)f^(*p^&9>que vea^9#D^!%tas Cabez^"/;r^!9= -^.,fdespué^*##69^#"p^%&!^0%k^?#C^1"Z8,32.^**,^&"s
>>En lo al^!A\ la torr^2,M^#0U9^763^%>"^!5l^0'5^;;Z^*<F^';~^35*La perturb^#3vtermina^'7farsok Swiftdagger^/8garsok Movedag^*EV67^25)Arpías saqueadora^7?5^VD[4^3!7^CBf^@CD^3A3La zheb^#B?^4&>Crates^+&"Cr^%0eAcer^(+=ob^#+Ilos Caj^!/#y mat^!?.Kreenig^*6*2^,6,2,2^@,;D^&3{s cajas mar^!E1^!+`se en^!OCra^!9h^/6Q5041^&,=^".ZKreenig^'!aKreenig Gruñucico^*9>^*)zsu Colmillo^1%E8.6,27^+)H72^#5y^%.\^#!g^0%D8.5^!84,40,0^1%E8.4,27.0,40,0^1%E8.5,25.8,40,0^1%E9.4,24.8,40,0
>>D^&3{s cajas mar^!E1^!+`se en^!OCra^!9h^/6Q5041^%)8^0";6.7,25^!DZT^",i^"WYtar^3(Q^B'f^F;k^%(Vas Z^!)(^21Za^,/vsus Pezuña^+5{5^B5j62.3,2^*BI^%9O^.+#^&9P^(*Z92^7*KSemilla^!PuDemoni^#Pj^'(Yas Z^!)(^21Za^,/vsus Pezuñas. Asegúrate de ^"%A4 ^!::^"6`tr^"I8Trinquet^2.o8.03,19.76,150,0 << ^7%63.9,35.8^2%P
>>Planta superior^!"ledifici^1+/62.7,36^+S*lowe^1Qulowe^)2!8^31pLos filibuster^#/vos Mar^!!Nl Su^6Hj63.1,3^!*pfp Ratchet^>Kp^'!>^4(#63.0,37.2^'/hputterval^!=y^+#WPetardol^)2!9^3I8El churumbel^#LJ^(9;^"9(Cart^"`YSe^"E[. T^%[ipuedes usa^!C?banco^"@c si quier^20>62.6,37.5^(",^356SE BUSCA: Bar^"%Ongave^%4u^2&\4,37.7^&"`Mebok Mizzyrix^."GMebok Mizzyrix^*7t^356Cuer^#FD^"<o^6#&2.3,38.4^1M|^%LScerve^!43Drohn^)6L^!IY^1O~^5I>^%"_Brewmaster Droh^(5B2^3Ss^;I?^&,N^"0HSouthsea^+4Lenemig^-+8^4NF87^+2y87^%9:^0#w4.2,47.1^55763.6,49.1^557^!'B49.7^55764.2,47.1^55763.6,49.1^557^!'B49.7^55764.2,47.1^55763.6,49.1^557^!'B49.7^%4q^"!,l^.&j^;7K^!B}^)-:9^&--#requires^'!8^9,`^8,0^%*+^!1k^16)^B1O^-2C^'-;^3m3El envío perdid^'Q8^"-3^1kd^O,v3^@*e^3ZO^(*/^#Zu^0){^<ZY^&*,90^6)~envío perdido^&)JWharf^%)=izzywig^(-<^3E/El envío perdido^(-<6^5A:fortu^"?Hun miner^6s[^J(@^5#U^7"T^.'#8^3cCBotín roba^7s\63.08^!6d6
.fly^,gpVuela ^GhH^Fj/^#"y^#hu^1&3^6hW^'L(^4#T^6Jn^qI7^4,=^'M%^>Mb903^3hpe^"Yi^!VUe^"-\Baldío^#O?^EW)^KU2sus Riñ^!`H^(/)21^&K=^"4@RegtharDeathgate1^1Wt5.35,28.41^[sU|c#fRegthar^)7Z5^4{3os jefes Kolka^(7Y55^3e\Los brazales centaur^'&[Regthar Deathga^%<-^+DKKodobaneT^!((^%&8|c#eRet^#&s^""5|r y |c#eAgit^"VC^#"6|r^<%s|c#lB^#!c|r
>>|c#wEst^'!sn^%hS^"LLr ^#!.ada aho^"(/^'%E55,1
.mob^#"6 Wrangler
.mob^#"6 Storme^#=#^+!/Barak^!mtcoge |c#lChamp^#%N cargados|r alreded^!Ds Las Charc^!\{l Olvido
>>|c#wEst^'!sn^%hS^"LLr ^#!.ada aho^"(/^(E:8^7K~45.06,22.54
>>Sumérgete bajo el agua ha^#l||c#pFisura burbujeant^!-6^(Jv0^,P(^"%-^0"@2.82,23.52^',6|c#e^!%- Aterrako^!#c^:;J^!#{^!;,^&&`Ten cuidado ya^!"vlos golp^"LF|c#e^!%- Aterrako^"#ccausan MUCHO daño y está protegido^!hiu^!)q^%'a^('9Pueden atraparte^!)uuna red y disparar^!LYs^"?edistanci^-&&0^%%p^!%-^&'}^8"F^u*Z^%.'^!)U^49l^4)9^3A"Verog ^!Thrvich^(5[^!/)^4!i^I.h.isQuestC^(,&^+`*^+.#$#(#,Verog ^!Thrviche^>.T^3btlaw^,bV$"<k_^88l^0&N1^"c55^5HL4^!vN0^7cw41^"c55^5HL4^!vN0^%cw>>No te^!'K^#9*conseguirlos todos^"/|^,7a^#!(^%dg^)"S^)93^<3HGarras y^&eG^1Qs41^"c55^)sU03^%!)^0&N0.2,18.9^5HL40.7,14.6^5HL42.6,15^7HN40.2,18.9^5HL40.7,14^F"-^#%/^#q`^<c?^"#U^*(-7^&%D^B'i3.8,12.2
>> Si todavía^&61s la Maz^"+Hpinchos pesada,^!%oidera^!5}rar^!CBVrang Sangrevaje << Druid/Warrior
.vendor^!CIe a venderle a este tipo si es necesar^%ch$">>b^0@}4.3,12^8j24.6,16^7O/^>(z^c!g^3'l^%/@^<"_c^".f^5~h^)bkla^!dko^!j" control^0!452.4,11.6^(KI^4jB^+c%^'ET^6Q-^;c!la Válvul^1St52.4,11.4^**00^%"&^+bmla Válvula.^!0{^&Z9aparecerán cuando hagas^&bhcual^!az^!L;ella^2wN2.3^1"<3^3"T3^#%&^*"5^p%k^"#@^H#m^6c2^/#%^#)uManitas el Risita^!1u^(l}^"&Eoja a Manitas el Risit^--7la Llav^!ni^#%O^3"T8,10^,"9^9u/^.%)90^4N:^5#W^6T,^/%5^2ZQl^%#!contacto^!HUMachacador^1"96.5,^!mO^%[Wizzlecrank's Shredder^3_Schac^!C[de Rabiair^*s-5^3WMLa l^%#!contact^&vlSube al nivel 16^#n!mat^!(F^%(a, es importante, por^!Dcas próximas 3^!!-^!I%son bastante difíciles.
.xp 16 >> ^!%"^&(ahasta el nivel 16^+%+l Supervisor Pal^!3&tre (Patrulla^!Cltod^!!1torre)^7EG^)#&igni^!T8^1"96.3,8^*-185^&M`>>Esto iniciará^!I6escolt^2)o^%&z^J&M^&C88^6Z0^/%V^<&p^'qi^3YDLa fug^#[,^%nQlugs
>>2^3.ben algún momento. Mát^!2@y luego esper^!"Eevento Roleplay^!'@fina^2,N5.3,7^+{O6^&;{^#"J^&"n^",izon^,5Y^""eque caiga Esmeralda oj^!dLgat^2zv1.5,4.3^*o26^>>fOrgrimmar,11.5,67^!D+ >>Corre ^!%5entrada o^!<Qde Orgrimma^*y-Orgrimmar,38.79,85.68
.traine^!<jAprende tus hechiz^";_clas^"-k << Troll Mage^#!5Orgrimmar,54.2,68.6^*&y^"ShfTabernera Gryshk^)b7638^46mUn viaje a Orgrimma^'m<Innkeeper Gryshka^&%I638^3yTDoras, m^'jIjinet^#mEvien^'+>Corre^')\^(jJVuelo. NO^!~Fes a nin^!#Glad^%!6Orgrimmar,45.120,63.889
.fp^'!= >>^!5qig^!0S rut^!8Uvuel^!!k^&!< << Undead^.h`^!"Q^+#t^4Qh^A"Q^-%i^##4^!"Q^)"y^3nPRegresar^(k@^,%i^*",al Fuerte Grommash^/&[9.1,38.1^&#6Zor Lonetree^.h`Zor Árbol Solitario^(1|106^37I^!:`spíritu^""9Espoló^%|_^0'ahs >>Usa tu Pied^":&hogar^".Tir^-k@^2%i^,;46,29.9^'#Nargh^/#9argh^+'+6^3&y^"%So^(!F.^8q<9,30^3tfrog^)2T69^3&y^&T=ladr^"G5^'slro^'v>328^4"aa plata^"s3^9o.3^Pnl^"mH^1wk^9m/^>mm88^4=Pcheyake^&%2Us^!)!Cuern^!&PEc^#!C en tu inven^!)j^#(Dnvoc^"+B^%!D.^";la^'!F y^!Z3^4g9Pellej^14655.5,17^+3y8^;A9^Suc^!!`^1@a^&!D^@tc^3/hLos seg^#">furios^%sg^3uz0,31.9^/#5Tonga Tótem^!8Vun^*u770 >> ^288^2jV^&wkonga Runetotem^'!j77^3o,El Oasis E^!jpad^#53^2#*0^!"o60^&!_Mankri^/~gMankri^!~M^%!A99^3!7Consum^%koel odio^&!C4921^3!7Perdida^#;#batall^#*b>>En lo al^!EB^&@s^3,Y6,30.9^/3?arsok Movedag^*"@67^3%H^#YM saqu^!)Ga^')1Darsok Swiftdagg^)=T7^4#`as tenientes a^"YL^8,`50,30.20^&!_Apothecary Helbrim^1?#Botic^!-h^#!<^)#M48^4))Esp^!{H^!4Lng^8**1.5^"28.fly Ratchet >>Vue^!_<Trinque^%ih^0@43.0,37^!`.^+#nPetardol^*/l2^BLd^&#I3^6))^"C&^&*}puttervalv^'L>1483^3&#Ziz Fizzik^6!z63.30,38.4^'!QWharfmaster Dizzywig^1!5^(:nmuelles Vertipeluc^*#N9^!Gp^3D8fortun^!:Eun miner^6-W62.4^!&!7^(-3ebok Mizzyrix^/-!ebok Mizzyrix^+;Z^4,UHuev^"Cmaraña musgon^%-Y>>^%U?la caj^1K/63.6,49.2^*2B8^'Zy^%U?la caj^1K/62.6,49.^#M@^3d)Nes^(ck^&Z!^#7G^Ao!sus^#4%s y Plumas. ^0za^"}~vapulear (2 ataques extras)^*G85^'G*^%U?el cofre^.LG^*6Z>>Guard^)#9^!"L de Solescam^""7^!!9g^%\#^'u(^/,}7.4^"Zp9^4g58.0,53.9^(!k32^'85^+#T^!w,
>>Recoge^!i`|c#lChamp^#i# cargados|r alrede^#PN^03j^(!j4^(QS^,``Fisura burbuje^!T~bajo el agu^2Q.5.6,42.7^)!k7^'l[^>j'C^#{2^="|^%{<^*Qc^&!\^#Nl^!w,
^%Td^"iaC^#{2^"4Vlago^(LQ^!ULzca^#~+(ve^!|0un Grito^#dMchat^%h5^!ULzca)^39M95,41.7^*#*5^(y6oop
.line^-#?72,42.14,55.49,41.75,55.09,41.58,55.03,42.24,55.27,43.17,55.78,43.47,56.15,43.28,56.08,42.58,55.72,42.14^3#E72,42.14,25^3&s5.49,41.75,25^3&s5.09,41.58,25^3&s5.03,42.24,25^3&s5.27,43.17,25^3&s5.78,43.47,25^3&s6.15,43.28,25^3&s6.08,^"%;^8"-^*#n$"2+wel huevo. Nece^"iwlas^#/A^+-Ud^"+or^#I8^5Kc46^*1C90^(.N^)*mel huevo. Nece^"iwlas^#/A^+-Ud^"+or^#I8^3'35,46^,ln5,3^*(V^#09^)*mel huevo. Nece^"iwlas^#/A^+-Ud^"+or^#I8^4?C,46^,}j5^8|P7.3,53^7z[^&!7^6z~7.3,53^7z[^&!7^6z~7.3,53^7z[^&!7^6z~7.3,53^7z[^&!7^%z6Termi^"9fmat^!K5los^Ez*^#5@^54Q^*\sEspos^!!_^%Dm^/!I49.3,5^+o)492^8I{45.6,59.0
.home ^!g3ablece^1S7^"))Campa^!it Tauraj^6?L44.5,5^!=2^'Jlgletoot^/Y#Quebrantad^"F[^)JB7^3q>Tribu^!Slguerr^6U.44.5,5^!=2fp Camp Taurajo^=aCl Campa^!it Taurajo^"D?Crossroads^(D2^*Yl^:W'^,Up^>Ve^#UV^3?{^DU9^QOO^"N.^1?{^3Tu^>UT32^4c0Jorn Vide^!vael Ciel^9Q;^!!t^/NJ^>T'^4My^12a^=S-80^2&YSeres alterad^:Ta^"P{^IPs^#!B^#O_^0!5^8OA^?;S^"*VZancud^"D#llanur^,nE^.*9R^#9)^)0#21^73|45.39,28.4^/enRegthar Portamort^*&'5^4"W^"?\el Dervich^'\ZRegthar Deathgat^'N*852^2%"Hezrul M^!ZBangr^6*_45.39,28.4^'*:Regthar Deathgat^/ijRegthar Portamort^*&'55^5L)o^'@h c^#@(
.isQuestC^(@Y^8.t39,28.4^/enRegthar Portamort^*&'5^4"W^"?\e$""&<^&(v^";<CeBracers^oG1^2"587,40.80
>>^%%Opatrulla^*>h^#Engrand^!z>la^!6"v^":blos L^"1*^+FQ2^&DIrequires CeBracer^1:@45.37^q#|^4V+^0%N^V#0^8)N^i#&^%et0^!/e^/'[¡Contraataca!^%;{^!1_^&!@puede ser muy difícil^!:<ace^!:4s^%vS, si no^"T%s grupo, busca a alguien o kitea cerc^"@ha ca^!;`l PNJ^"T)e e^.!I.
>> Omite esto si ^!z%masiado difícil^38:33,28^!I,^';10^(;&^-)f4021^:)J4^i"|^#&j^0(K^1&M^/"/39.8^!s:,8^3CD37.4,15.8,8^3CD40.3,15.2,8^3CD39.8^!s:,8^3CD37.4,15.8,8^3CD40.3,15.2,8^3CD39.8^!s:,8^3CD37.4,15.8,8^3CD40.3,15.2,8^3CD39.8^"s:^'4oas Destrip^"ia Alabruj^)4L^%Y<^),KAnill^"4Z^%hs^#hi^*T|^9,*1.4,24.5^%"Z^'}#^#*ssaban^!;:el áre^=:BColm^!!n^,9v^6!C35.3,27^0>NSeereth Petrajad^)("10^!?C^5.Bespíritu^"Z!Espolón^(?kereth Stonebreak^)fO2^3fBLos invas^!?zgoblin^(<6kaba Flathoof^0<&kaba Pezuña Pla^">)^#,g65^"m;^/,VVenga mi aldea
]=])
TS.Guide:Add([=[

#classic
#tbc
<< Horde Mage
#name 17-21 Espolón/Baldíos AoE
#version 1
#group Horda Mago AoE
#defaultfor Horde Mage
#next 21-30 Argénteos/Laderas de Trabalomas AoE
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
>>Mata a los Tótem Siniestro del área
.complete 6548,2
.complete 6548,1
step
.goto The Barrens,35.191,27.791
>>Habla con |c#fMakaba Pezuña Plana|r
.turnin 6548 >> Entrega la misión Venga mi aldea
.target ^#!wFlathoof
.accept 6629 >> Acept^*!E^##AGrundig Nube Negra^""Q>>Entra al pueblo a través^!#&camino occidental. Asegúrate de matar^##=6 toscos antes de comenzar^)!Den el interior. ^##AGrundig frente ^!!Etienda principal^9#s71.7,86.7,6^<#v74^"%M^*"g629,1^)"f629,2^""Q>>Inici^!!EEscolta de Kaya^9#s73.5,85.8^&!*Kaya Flathoof^.",Kay^0!qaccept 6523 >^1'PProtege a^"">^%'!^#"Ga^"!gy mant^!%7cerc^!"Bella. 3^/*-aparecerá^!%\la hoguera. Come/bebe^'%|que llegue a^!&Wpamento^:"95.8,91.4^*)Z23^+)I^5#q4,95.1^&!oXen'Zilla^.!VXen'Zill^*!3461^3'SChupasangres^""\#sticky
#label deepmossegg^!!Vz clic en^!&,huevo^!%varaña cerc^!"Blos árboles^("o1069^%)I^'*9as Arañas Musgondo de la zon^:)057.5,76.2^>*E54.7,71.9^>*E52.6,71.8^>*E52.2,75.6^>*E53.9,74.2^>*E54.7,71.9^>*E52.6,71.8^>*E52.2,75.6^>*E53.9,74.2^>*E54.7,71.9^)%K461^+)g461^%)S^8%458.989,62.599^.#VZiz Fizziks^(4A148^!-l^04.Ziz Fizziks^&*bZiz Fizziks^&*0109^4-lSúper Segadora 6000^,)Zrequir^!,.^')A#^%!twith next^%(@Maderero mientras buscas Operadores para obtener^!(gPlano^,(Y2^%(G#requir^!,.^))A^!(=Operador^",.Ventura y Cía. hasta^!,)obtengas^!(gPlanos^9!_62.8,53.7,4^<"T61.7,51.5,4^<"T66.8,45.3,4^=0:1.7,49.9^?!C^!<[4^A"B^,"H^(%#9^&14>>Termin^!.k^)7}^%%e^;"j4.1,56^@"B73.4,54^@!E64.1,56^@"B73.4,54^@!E64.1,56^@"B73.4,54^@!E64.1,56^@"B73.4,54^&!E^2%#^q.Q^#,p^0-Q^2,T^<-24^4?6ás instruccion^%5Q.hs >> Usa tu Piedr^!&Fhogar^"+5ir al C^&7k Taurajo^"!'^/A%44.9,59.^/@bJorn V^!>.e^!>=Cielo^(-h32^!5y^0-QJorn V^!>.e^!>=Cielo^&-3Jorn Skysee^'6(882 >>^/,iIshamuhale^"!'^,5ILizard^&+dorrotormentas. Despójalo^,14un Cuerno^((6821,3^3!bakota1^11v^/#q5^!H#3.1^&(f^*#k6.0,49.2^&(f^*#k5.3,52.5^&(f^*#k5.0,51.8^!G{Busc^"?"^!:0Lakota'mani (Kodo gris) alrededor^'GV^)!-^+13su^%@!. Si no lo encu^"1K, omite est^&!w.
.collect 5099,1,883^("23^2"&Lakota'Mani^,::MUCHOS Jabaespine^*!.^,14sus Colmillos. Guard^":-Esquirl^!%D^";U^!5nconsiga^%2"^,*c^!%{^*ND^*%j7.1,53^+NE^,%j2^".8^(NB^,*c^!%{^*ND^*%j7.1,53^+NE^,%j2^".8^(NB^,*c^!%{^*ND^*%j7.1,53^+NE^,%j2^".8^(NB^,*c^!%{^*ND^*%j7.1,53^+NE^,%j2^".8^"NB^''W78^*:d87^+M5878,3^)'Z9^&@5^&'B^*'*^((d^*TdZancud^"F_llanur^**d^0(SRiñ^!1O^+-M^#@D^'<I^&.7Rodea el lago^%+=Tortugas^!08AoE^((ba^1(Saparaz^!1O^0,i5.5,42.6^)!Z80^&!J^6=aa una Zhebra^#J.zon^)*da^/-iadáver^0"S61.0,32^"MN^")h1033^&Sv^#-0^(!,>>Usa el Cadáver reci^#/C zhebra^#O)^"FA muert^#*Uinvoc^!8*^'!,. Mátalo y d^7*`^%.:^1%f9.9,30^*O!88^&9l$""'y^0#02.7,36.3
>>Vuelve a Trinquete^&50Gazlowe^.6;Gazlowe^(5o888^35`Botín robad^66a63.0,37.2^.6;Petardol^+8w4^35`^07Z^%5/Sputtervalve^)8#5^2/C^67Z^/#/2.4,37.6^'YBebok Mizzyrix^/b?ebok Mizzyrix^)%265^3"j^"9J^!'%rapto^)"z69^3"jH^-SUm^#Q[^8!L3,38.4^&!+Brewmaster Drohn^*#7el^#b3^"W5cervecero Drohn^)%22^4;ZEl barril vací^!QTChen^8#Z1,37.1
.fly Crossroads ^"%sa a El Cruc^#:C^0'n2.2,31.^/?3Tonga^%WAde Ru^*ay880^3"jSeres alt^!G}^'"?^"!vRunetotem^')"489^2(qHamuul^,!p^&)"3301^3(qur^-!q^8"L0,31^)('ankrik^0h9nkrik^)!a9^4&`Consumido por el odi^#&->>En lo alt^%YMtorre^1"G1.60,30.90^."+Darsok Movedag^*!b75^4DZLas ten^!/"s arpía^'!+Darsok Swiftdagg^)@m76^4PEerena S^!9gplum^(`sto i^"blun^'!Ccon tiempo limitad^23b1.4,30^,0+^#+4Boticario Helbrim^)"y^!mW^1*`spora^!,8hong^((#Apothecary Helbri^''f85^3A1Boticaria Zamah^6&L1.5,30.3^#)kamp^%HQ^')Y^IHa53.0,52^!H*^!3)^(@Q^-67a^0?m^)AP75^8HI6,59^00+Quebrantad^""G^*"y^40sTribus en guerr^)t&ngletooth^&%~505^3LJ^%"c^!&G^#ESde Agamaggan^&!S5052^5&g^""a^!&G^#ESde Agamagga^60(44.8^UN"^"LL^0!C^(;1^:Lm907^3G&os truenagartos iracun^!-w^%-V130^3,nelor manda saludo^64544.8^"N".isOnQues^!G+^3Ln^NMz^"M+^2/[^&Nl$#u&7^,PtOwatanka2^CP[4^!hw2^5P,9.2,62.6^3G49^!iD.^"}D^"O!a Owatanka (L^"#0 Trueno Azul)^!@_st^%BASi^-Mo^8?~Pun^"|Ocola e^%42^'%*^%T}puedes encontrarlo^1Tf^(/U102^!T?4^(T94^2%4^%"#^6'[2.5,60.3,3^8M_63.7,3^3M:^!W861.1,3^""2^!01^!!m^!!uso^:Dc^(/_^#D4907^+aQ^h\:^"%y^1'}^8%\^:&81^31zEl chilli^!{:l halcón^"!}^@d>^i.g^4GM^&&B^*.w4$#4#8^!{:l halcón^"!}^9d>8,63.2^8%u^!%46^6%u4.8,63.2^8%u^c!g^)!g^(UP H^#"V^"._^9d6s Ala^)P+91^&qv^:52^f';^"#'^3HK^>"g^E0654^!:y7^!Bf^"#utu^2a[^**[el buff de El espíritu^!"_vi^!<Tde ^-:a^!-Iacc^!%<alm^!%:vendiste alguna e^#8M^(3&e pas^'n_^)?b^I@h^!K<^1GH^4"!^+&,under Bluff,32.0,66.9,60 >>Corre haci^!Zmascensor y ús^&&V^!4-r en Cima^!!q^"&h^+&,under Bluff,45.814,64.711
.home ^!E~ablece^1pden Cima^!!q^"&h^+&,under Bluff,61.538,80.91^/Le^"6c^#ik Pétre^)G\^#6~^1T;^06b^'Q[lor^"t-hoof^)7*^4J_etaleador^'Nat^%d5s Poz^"D=las Vis^#Zv^1&E0^!6~.0^+-G^)#%23.00,21.^(yg^(J!^"I<^)"fla^*J|^#I>^)'1^!Ia^1&}^:IF^)#%25.16,20.95
.trainer^!LNprende^!)Qhechiz^"V{clase
>>No cambies a talent^"V{daño en^"p2 (AoE) todavía (si va^!EvFuego)^7#328.4,27.7^&!`Clarice Fost^0+NClarice Foster|^'0'26^38IHasta^!t2la^"h2e nos separ^,Z~^*+#7.003,49.832
.fp^+"@ >>^!Unigu^!U@ru^"?Uvuel^"[q^,*8^E[B^&2s^/S/^7i|su Cabeza^0/u39.2,1^#i8^&n(6^72#35.3,27^0ZZSeereth Petrajad^*)506^4D:Los invasores gobli^+\{^"VAkaba^')Dla^*Z3662^4V)^#2pGrundig Nube Neg^!Kc^"%j652^46`Protege a Kay^)QU^!"&Flat^*.564^4`HKaya está viv^'QU^%#,^!.:break^(hD6^5|\ bruja ancia^+_}^!.:talon Mountains,71.3,95^(7PXen'Zilla^."9Xen'Zill^*!p46^4d2Chupa^"5-^*Ly^!.:talon Mountains,58.989,62.599^&({Ziz Fizziks^."9Ziz Fizzik^)2|^#h;^Ci'^(#a^!.:talon Mountai^"8|5,5^)e/Tammra Windfield^/hLammra^!\=^!,YV^!8>^*#p^!'0^0"!^-&u^>!T5.12,59.84^!-.Sun Rock^<,wl Refugio Roc^",OSol^7<'hs >> Usa^16F^"t}r a^G6070.0^5cpMagath^&f.sini^!jU^+)w^51U^.&#^%!)Magatha Grim^,g80^!.3^0b8La ayud^!,dlos Reneg^!gO^7#M8.62,28.56^1fpArchidruida^3lg^)"Y^"m"^1"E^4lf^%8>rch Druid^%lg^1m690^3!QNara Ferocrí^,_g^*#@5.65^!kT2^&!~Na^!'sldman^/wdNara Ferocrí^)p:1490^4"HNara Ferocrí^,_g^38Y^K8'^%!V^3"D^4!8^68?^((n^!o?^/%nViaje a Molino T^!6U^p=4 si es necesario
>>Cambi^!+2especializac^!![a Escarcha AoE s^!Y0lo ha^"<O^9C06.8^!Uz^"8JThe^Uv;^*o|Sub^"?Gescaler^;no^Ioo^!nC^4tz^1n(^3k%^!*=34^"8JOrgrimma^!<b^%87^&!6
]=])
