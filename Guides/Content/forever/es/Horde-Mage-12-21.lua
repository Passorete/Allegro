-- Tempo Suite · guía de subida de nivel. Licencia: Guides/Content/LICENSE.txt
local _, TS = ...
if TS.Guide.lang ~= "es" then return end
local faction = UnitFactionGroup("player")
if faction == "Alliance" then return end
TS.Guide:Add([=[

#forever
#disabledungeons
<< Horde Mage
#name 12-17 Los Baldíos AoE
#version 1
#group Horda Mago AoE
#defaultfor none Horde Mage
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
.goto 1413/1,-2666.68,-481.94--??
.target Tonga Runetotem
>>Habla^!#N|c#f^"!8Tótem de Runa|r
.accept 870 >>Acepta la^!!~ón Las Charcas del Olv^%&=^;!g^%!)^!#N|c#fSergra Espinoscura|r
.turnin 842 >>Entrega la^!!~ón Servicio milita^!%'El Cruce^&!ASergra Darkthorn
.accept 844 >>Acepta la^!!~ón La amenaz^"")os zancudos^!"(lanura^&&:Troll^"&2^-!f97.08,-400.86^&!AZargh^%!)^!#N|c#fZargh|r
.accept 6365 >>Acepta la^!!~ón Entreg^!")carne a Orgrimmar^3!l36.28,-434.64^&!AGazrog^."S^"!'^)'T69^2"-Raptores ladrones^3!T45.40,-406^"&Q|Tinterface/worldmap/chatbubble_64grey.blp:20|t^'"Oel^"'pabernero Boorand|r
.home >> Establece tu Piedr^!!mhog^4%PInnkeeper Boorand Plainswind^2!T595.75,-468.43^'(9hork^/'~hork^*'T1^2"-Interrupc^!!z^##Uataques^&":5041^2"-Suministros para^'%K^1!S595.75,-441.40
.fp The Crossroads >> Consigue la rut^!%evuelo de^+!y^,*P>>NO vayas^*)"^5!h^"(P^-#KDevra^!#7^#,B^#)L^0,5^:)3^%#[Devrak^()V8^3+9Un viaj^?)#^&!V21.1^'#_Apothecary Helbri^+.=^#&@Boticario Helbrim^)#648^3)Hspor^!-B hongo^'"O1492^2"AMaestro^!3-uelles Vertipeluc^"*W
#sticky^120>>Revisa esta ubica^")ben busc^!&+El barril vací^!!qChen. Despójalo e inici^)"),^")[ contr^!#'^!6Itendrá^#60tard^-0?3021.35,-231.96
.collect 4926,1,819^'"u19 >> ^0"el barril vací^!!qChen^1%'3011.22,-184.66
>>Mata^#5zJabaespine^"0aa zona
.^%!F 871,2
.^%!F 871,1
.^%!F 871,3^&'b!Undead^;!PSi la^(+genergí^"#9imperf^"7V^"5)tu invent^!#'tiene men^"0b10 minut^!5ustantes, tírala, luego regresa y despoj^!%k^#"EMorada junto a Ak'Zeloth de nuevo^&,P926^3,CLa p^A"D^D#!BeakCave^'#|algunos Z^/6c por el camino si^"!js tiempo mientras realizas^)%j^"#`p^A"D^)'J^#.v^!&per Picos^)#244,1^.#!^,*z484.28,126.12,20 >>Sube corrien^"=Jmontaña por aquí^/#!label BeakCav^.6;200.55,315.3,20 >>Ve ^!%kcueva rodead^!#horcos Filo Ard^!Ad^.!o>>Haz clic derecho e^!0+Alt^/3,241.08,322.0^*,486,1,924^(##92^%"s^;)g^(*q^&9Kque vea^9#E^!%uas Cabez^"/@r^!9J -^.,kdespué^*#%69^#"q^%&"^0%l^?#D^,0q24.82,-556.2^!,4^."}
>>En lo al^!Ay la torr^.!L^&0c75.18^76>^%>4^!5y^0-/^;;V^*<C^';{^34~La perturb^#3ltermina^'7_arsok Swiftdagger^/8`arsok Movedag^*E\67^24}Arpías saqueadora^4?4^\De4^6-2^@Bf^@CG^3A4La zheb^#BB^4&/Crates^+%oCr^%0UAcer^(+0ob^#14^!!>aj^!4jy mat^!?)Kreenig^*5z2^,5|2,2^@,,D^&3ls cajas mar^!E0^!+Mse en^!ONra^!9_^/6D5041^&,.^".JKreenig^'!HKreenig Gruñucico^*95^*)isu Colmillo^-7(315^!6p218.4^),=872^#5j^%.L^#!N^,7'305^!Gm^"8*,40,0^-7(294.95,-211.69,40,0^-7(305^!Gm130.61,40,0^-7(39^"F:63.05,40,0
>>D^&3ls cajas mar^!E0^!+Mse en^!ONra^@&1^,!u122^!*p96.83
>>T^",M^"Watar^3(7^B'H^F;V^%(;as Z^!(i^21Da^,/asus Pezuña^+5g5^>5U3690.15,254.49^'B8^%9=^.*e^&9>^(*>92^7*1Semilla^!PuDemoni^#Pj^'(=as Z^!(i^21Da^,/asus Pezuñas. Asegúrate de ^"%'4 ^!:(^"<Btr^"O*Trinquet^.D1257.46,277.46,150,0 << ^3#g852^!(W806.^*8,^'#w
>>Planta superior^!"=edifici^.*j730^!';840.02^)Qylowe^1Qhlowe^)1_8^31NLos filibuster^#/Qos Mar^!&nl Su^2HU377^"B_894.07^!KtRatchet^>K`Trinque^#95^-#a76^!8I-900.8^'H1Sputterval^!=_^+#+Petardol^)1_9^3I&El churumbel^#L<^(>y^">dCart^"fQSe^"K?. T^%ccpuedes usa^!C+banco^"@J si quier^//}72^!?m-921.0^(IP9^34vSE BUSCA: Bar^"%%ngave^%4U^-"K00^!&w934.61^&".Mebok Mizzyrix^.!uMebok Mizzyrix^*7V^34vCuer^#F0^"<V^"!'^3*W-981.90^1Mj^%LBcerve^!3sDrohn^)60^!IE^1On^5I,^%"-Brewmaster Droh^(5&2^3Sh^;I-^&29^"6;Southsea^+:Aenemig^-*z^4NA87^+2`87^%9-^-->8^"3G1569^55H821.88,-170^!A:^14~^%'&1745.3^35m88^"3G1569^55H821.88,-170^!A:^14~^%'&1745.3^35m88^"3G1569^55H821.88,-170^!A:^14~^%'&1745.3^#5m^%/6l^.&E^;7>^!Bu^),~9^&,o#requires^''g^;2<^81i^%)T^!1B^15b^B1*^-1{^',k^3m6El envío perdid^'Q)^",c^1ke^L,F91.48^A*3^3ZD^()Y^#Zi^0)F^<ZL^&)U90^6)Ienvío perdido^&(wWharf^%(iizzywig^(,l^3Jm^0!\^&!*6^5Fwfortu^"?%un miner^2s\^P'O^5"_^7!\^.&-8^3c6Botín roba^3s_3769.19,-898.12
.fly^,ggVuela ^EhA^Jj,^#""^#hm^1%<^6hO^'Kl^4"\^6JT^tO*^4+J^'Lk^>MI903^3hge^"YY^!VEe^",kBaldío^#O,^EVv^KU"sus Riñ^!`;^(.821^&K(^"3nRegtharDeathgate1^,#.1972^!/1306.95^[sT|c#fRegthar^)7-5^4{8os jefes Kolka^(7,55^3kELos brazales centaur^'+Z^#!i ^&"|^##3^*%EKodobaneT^!'#^%%4|c#eRet^#%n^"!1|r y |c#eAgit^"V'^#!2|r^<#n|c#lBrazales|r
>>|c#wEst^'!En^%h<^"L%r ^##Aada aho^"'+^'#A55,1
.mob^#!2 Wrangler
.mob^#!2 Storme^#<G^,eoarak^!macoge |c#lChamp^##J cargados|r alreded^!DD Las Charc^!\al Olvido
>>|c#wEst^'!En^%h<^"L%r ^##Aada aho^"'+^(Dk8^3KQ1943.16,89^"z<Sumérgete bajo el agua ha^#sc|c#pFisura burbujeant^!21^(PD0^,V`^"#&^,!9716.18,23.43^'+/|c#e^!#& Aterrako^!"Z^::M^!"s^!:/^&%VTen cuidado ya^!!nlos golp^"Kv|c#e^!#& Aterrako^""Zcausan MUCHO daño y está protegido^!hKu^!(j^%&W^(&2Pueden atraparte^!(muna red y disparar^!L+s^"?(distanci^-#|0^%#i^!#&^&&u^3!?^{)W^%3/^!.`^4>~^4.A^3FPVerog ^!TArvich^(4a^!.+^4>~^I-j.isQuestC^(+(^+_m^+-&$"."2^%3/^!.`^4>~^4.A^3FPVerog ^!TArviche^>-V^3bYlaw^,b=$"<kI^88h^,&N57^"Z442.78^1HV1470.95,261.2^#cc^,&N57^"Z442.78^1HV1470.95,261.2^&ccNo te^!'K^#9&conseguirlos todos^"/w^,7[^#!(^%eC^)"S^)9/^<3DGarras y^&f)^-S>157^"Z442.78^)t<03^%!)^,&N45^!?t335.57^1HV1501.35,626.0^2I"1693.88,592.3^2d*145^!?t335.57^1HV15^Q"0^#%+^#s@^<cq^"#P^*(-7^&%@^>'i815.48,788.24
>> Si todavía^&6-s la Maz^"+Hpinchos pesada,^!%kidera^!5yrar^!CBVrang Sangrevaje << Druid/Warrior
.vendor^!CIe a venderle a este tipo si es necesar^%d;$">>\^,@{879.48,78^!I_^0!62909.88,484.2^3([^>(i^L!P^3([^7'W^%/5^<"Dc^".Y^3.,^+c.la^!e.o^!jF control^.F{86.95,828.77^(K>^4ji^+cA^'ED^6Q&^;c>la Válvul^-Sn2686.95,842.29^*)}0^%!j^+c.la Válvula.^!0n^&ZOaparecerán cuando hagas^&!`cual^!h8^!%4ella^-0=2676.82^3"'3^."=76.82^&#m^*!{^q%S^"#*^H#T^6cP^/"j^#)eManitas el Risita^!1m^(mJ^"&0oja a Manitas el Risit^--)la Llav^!o9^#%:^-"=727.48,^!&z5^*!}^4u`^4#u90^4N5^5#@^6[2^/#{^2ZTl^%"fcontacto^!HPMachacador^-W%102.42,1105^!6)^%[Zizzlecrank's Shredder^3_Uchac^!C[de Rabiair^*sZ5^3WMLa l^%"fcontact^&w?Sube al nivel 16^#nImat^!(2^%(I, es importante, por^!Dcas próximas 3^!!B^!H~son bastante difíciles.
.xp 16 >> ^!#g^&(Ihasta el nivel 16^+#ol Supervisor Pal^!2wtre (Patrulla^!Cltod^!!Ftorre)^7EG^)"jigni^![5^-&s082.15,1031.46^*Hf^&MY>>Esto iniciará^!I5escolt^.ht^,&b^J&0^&C78^6Z+^/%8^<&O^'s0^3Y?La fug^#[)^%nvlugs
>>2^3.Ien algún momento. Mát^!2-y luego esper^!"(evento Roleplay^!'&fina^.,7980.82,1085.5^*n#6^&;t^#"-^&"M^",Nzon^,5J^""Dque caiga Esmeralda oj^!jNgato^-&}609.08,1321.9^)B'896^@>c54^"ph41.9,1647.15,40 >>Corre ^!#wentrada o^!<Mde Orgrimma^,yZ54/1,-4224.67,1472.41
.traine^!<fAprende tus hechiz^";Yclas^"-W << Troll Mage^&"B54/1,-4440.81,1632.1^+&\^"SnfTabernera Gryshk^)b;638^46bUn viaje a Orgrimma^'mHInnkeeper Gryshka^&%/638^3z'Doras, m^'jTjinet^#mQvien^'+*Corre^')F^(jUVuelo. NO^!~}es a nin^!*&lad^''m^##|313.46,1676.25--c:^&"g,45.120,63.889
.fp^'"h >>^!5Uig^!04 rut^!8<vuel^!!4^&"g << Undead^.hW^!!{^+#<^4Qf^A!{^-%6^#"Z^!!{^)"@^3nPRegresar^(k>^,%6^*!Pal Fuerte Grommash^/&,9.02,1917.4^'2KZor Lonetree^.hWZor Árbol Solitario^(1Z106^370^!:Fspíritu^"!aEspolón^7-1hs >>Usa tu Pied^"?bhogar^"4,i^)#D^9+2^%;:07.22,-407.62^'"Cargh^/".argh^+&#6^3%p^"#Ko^(#C.^3:q36^"M}34^"c'^.tKrog^)1|69^3%p^&T+ladr^"Fs^'sWro^'v.328^4!Sa plata^"q~^4nv^">p^SnU^"m2^1wY^9lu^>tU8^4"}Echeyake^&*,Us^!.7Cuern^!+JEcheyakee en tu inven^!(j^#'Dnvoc^"*Fcheyakee.^";Ea Echeyakee y^!Z,^4g2Pellej^.3e001.08,443.6^)Df88^6@v^[u_^!"}^1@=cheyake^'+&^8tL^3/,Los seg^#!8furios^%sZ^KuoTonga Tótem^!8,un^*u,70 >> ^2=i^2pI^&~a^!!@Runetotem^''c77^3u}El Oasis E^!j`ad^#4I^-!t46.42,-522.480^&"sMankri^/~QMankri^!~;^%'a99^3u}Consum^%k_el odio^&"V4921^3u}Perdida^#:Fbatall^#)Q>>En lo al^!Du^&@B^.!u05.88,-475^-6_^!2-arsok Movedag^*!.67^3#6^#Y2 saqu^!(8a^'(!Darsok Swiftdagg^)<~7^4"Jas tenientes a^"!u^2&S595.75,-427.89^'&/Apothecary Helbrim^1DGBotic^!,_Helbrim^)">48^4'zEsp^!{:^!3Ing^4({595.75^&14.fly Ratchet >>Vue^!_&Trinque^%i\^,+a76^!+L-900.83^."bPetardol^*.c2^BL=^&":3^6'z^"BQ^&)oputtervalv^'Kw1483^3#sZiz Fizzik^2(z379^!Y+-981.90^'&/Wharfmaster Dizzywig^3JJ^&=Nmuelles Vertipeluc^*)B9^!MI^4"lortun^!9Nun miner^2,W3700^!7:934.61^(,2ebok Mizzyrix^/+~ebok Mizzyrix^+:e^4+THuev^"C>araña musgon^%,Y>>^%U*la caj^.Jm821^!)p1711.5^*EC88^'Ze^%U*la caj^.Jm720^!s(1738.60^9d%Nes^(ca^&Yk^#6L^Ao#sus^#3(s y Plumas. ^0zc^!k` vapulear (2 ataques extras)^*Lo5^'La^%#(el cofre^.S,^*;`>>Guard^)")^!!< de Solescam^"!'^!!Sg^%[j^'u*^,Pi93.62,-1927.77,9^/f`3254^!2<2029.12^(#@32^'77^+"C^!w.
>>Recoge^!iS|c#lChamp^#hv cargados|r alrede^#P.^02j^(#?4^(Q5^,`HFisura burbuje^!Tbbajo el agu^."v011^!>e1272.42^)#@7^'lP^>izC^#{4^=(bbrazal^+nh5^&'B^#U@^%#j^%>7los^&!*^"9Mlago^(S&^!U&zca^#~'(ve^!|,un Grito^#d2chat^%gz^!U&zca)^.Dp42^!:V1209.5^)g/85^(y.oop
.line The Barrens,55.72,42.14,55.49,41.75,55^!t`1.58,55.03,42.24,55.27,43.17,55^!z:3.47,56^!PN3.28,56^!=E2.58,55.72,42.14^.")23.38,-1234.58,25^/%V000.07,-1208.23,25^0l{59.54,-1196.75,25^0l{5^!KD-1241.34,25^0l{77.78,-1304.17^3"L29^"!C324.4^2!8306^!hN-1311.61^3"L59.8^!!A64.31^3"L^1"\$"2*del huevo. Nece^"ielas^#.5^+,Hd^"*[r^#HA^5Jp1508.8^+m/^(-B^))Yel huevo. Nece^"ielas^#.5^+,Hd^"*[r^#HA^.;|97^!6q1535.9^)Zh905,3^*'@^#5(^{"M^#D11529.1^)g6905^3|O3183^!:<2015.6^3{?^%D21529.16^1zQ3183^!:<2015.6^3{?^%D21529.16^1zQ3183^!:<2015.6^3{?^%D21529.16^1zQ3183^!:<2015.6^3{?^%D21529.16^%z/Termi^"8fmat^!JAlos^Ez"^#49^53J^*d@Espos^!!~^%Im^,"M372^!T"1792.6^)um492^4N~1997^!<72373.69
.home ^!lsablece^1YA^"'dCampa^!iZ Tauraj^2>L188^""<2387.2^*Iygletoot^/W4Quebrantad^"Ec^)IJ7^3q-Tribu^!Qzguerr^2T<188^""<2387.20^!`kCamp Taurajo^=`[l Campa^!iZ Taurajo^"CBCrossroads^(C5^*Y"^<V7^,U"^>Ut^#[{^3E0^?[[^ZUv^"TI^1E0^3T0^>Tn32^4bPJorn Vide^!v\el Ciel^4PS^*S`--??^OSO^4M0^11Q^=QD80^2#~Seres alterad^5Sz^*P;^IP-^##<^#V"^0#/^8Ud^?@[^"/1Zancud^"I:llanur^,uB^..pR^#8"^).U21^32k1976.6^!{[.30^.!=Regthar Portamort^*#A5^4('^">bel Dervich^'[{Regthar Deathgat^'M?852^2"=Hezrul M^!Ycangr^2)(1976.6^!{[.3^'+sRegthar Deathgat^/i5Regthar Portamort^*#A55^5K=o^'?l c^#E'
.isQuestC^(EW$#<%y^&'7^":5CeBracers^oF:^,(i025.2^!@s44.050
>>^%"qpatrulla^*=g^#Dygrand^!z7la^!4Zv^"9Ylos L^"/T^+E\2^&CQrequires CeBracer^-99197^!>>^s"?^4_0^0&>^'!+^K)0^3(D^n!}^%ek0^!.V^/&P¡Contraataca!^%;*^!0Q^&&Gpuede ser muy difícil^!9Bace^!9:s^%vU, si no^"Sis grupo, busca a alguien o kitea cerc^"@4a ca^!:ll PNJ^"Sme e^.'E.
>> Omite esto si ^!z+masiado difícil^.7=69.19,-288.7^)A840^(:/^-(Z4021^8.99^'5-^`(_^#%T^0'8^1%:^,!j410^!O!^!s-,8^/BK11^"Kz545.01,8^/BK1460.82,585.55,8^/BK1410^!O!^!s-,8^/BK11^"Kz545.01,8^/BK1460.82,585.55,8^/BK1410^!O!^!s-,8^/BK11^"Kz545.01,8^/BK1460.82,585.55,8^/BK1410^!O!^"s-^'3Yas Destrip^"iK Alabruj^)9.^%`n^)10Anill^"9:^%nS^#nI^*[D^40j1572^"A;2.78^%!<^'|t^#)_saban^!:&el áre^=9.Colmill^+/L^5E{954.15,-^![J9^0?eereth Petrajad^)&l10^!>7^5-/espíritu^"YQEspolón^(>_ereth Stonebreak^)f62^3f)Los invas^!>lgoblin^(;!kaba Flathoof^0:mkaba Pezuña Pla^"<s^#+P65^"m(^/+BVenga mi aldea
]=])
TS.Guide:Add([=[

#forever
#disabledungeons
<< Horde Mage
#name 17-21 Espolón/Baldíos AoE
#version 1
#group Horda Mago AoE
#defaultfor none Horde Mage
#next 21-30 Argénteos/Laderas de Trabalomas AoE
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
>>Mata a los Tótem Siniestro del área
.complete 6548,2
.complete 6548,1
step
.goto 1413/1,-943.1,-265.13
>>Habla con |c#fMakaba Pezuña Plana|r
.turnin 6548 >> Entrega la misión Venga mi aldea
.target Makaba Flathoof
.accept 6629 >> Acepta la m^#!n^##lGrundig Nube Negra^""~>>Entra al pueblo a través^!#Mcamino occidental. Asegúrate de matar^##h6 toscos antes de comenzar^!!&^#!nen el interior. ^##lGrundig frente ^!!'tienda principal^,%5255.52,93.5,6^/%8367.83,109.78^)#2629,1^)#2629,2^""~>>Inici^!!'Escolta de Kaya^,%5343.42,122.80^&!VKay^(!G^-"WKay^0"A^%!;523^,!0^#!nProtege a Kaya^""~>>Escol^!#jKaya y mantente cerc^!#*ella. 3^/*Uaparecerá^!&.la hoguera. Come/bebe^'&Jque llegue a^!'*pamento^,"~455.73,-59.55^**(23^-)u^#%?40.87,-180.03^&"`Xen'Zilla^."FXen'Zill^*"#461^3!oChupasangres^"!G#sticky
#label deepmossegg^!"Fz clic en^!&Yhuevo^!&Earaña^!!&^!#*los árboles^(#T1069^%)u^'*das Arañas Musgondo de la zon^,#!437.92,435.4^0%.574^!+375.42^0%.677.2,578.68^1!@96.73,454.9^1!e613.72,500.53^`!d^1!@96.73,454.9^1!e613.72,500.53^=!d^)&F461^+*L461^%*;^*!:365.2,878.29^.%ZZiz Fizziks^(.|148^!(g^0.gZiz Fizziks^&%nZiz Fizziks^&%<109^4(gSúper Segadora 6000^,#hrequir^!')^'#M#^%"dwith next^%"LMaderero mientras buscas Operadores para obtener^!*4Plano^,*(2^%)t^3"*^#!Z^(!8de Ventura y Cía. hasta^!-@^!!(gas^!*4Planos^+%<179.10,1168.06,4^.&*232.82,1239.70,4^/1?16.23,1441.59,4^/1?^#1L1291.80,4^01?82.48,1135.50,4^.&*179.10,1168.06,4^!&*^(*%9^&,U>>Termin^!*8^)2v^%!Qs^+%<115.62,1070.37,4^01?38.53,1148.52,4^.&*115.62,1070.37,4^01?38.53,1148.52,4^.&*^d!h^U!h^2'u^*!.^Q+3^#)n^0*O^2)Q^<*04^4:>ás instruccion^%10.hs >> Usa tu Piedr^!"~hogar^"(3ir al C^&35 Taurajo^1</1926.95,-2380.44^.+'Jorn V^!96e^!9ECielo^(*f32^!1S^0*OJorn V^!96^(!`^&#~^!!,Skysee^'7Y882 >>^/#TIshamuhale^27'Lizard^&.Yorrotormentas. Despójalo^,.-un Cuerno^(&P821,3^27'Lakota1^1.n^+"?2443.75,-1975.07^(&z^""72038.42,-1711.58^(&z^%"767.48,-1934.53^(&z^%"737.08,-1887.24^!BzBusc^":C^!5eLakota'mani (Kodo gris) alrededor^'BU. Despójalo^+.,su^%;B. Si no lo encu^".D, omite est^&!6.
.collect 5099,1,883^('P3^2'D^#"YMani^,;gMUCHOS Jabaespine^9&Lsus Colmillos. Guard^";WEsquirl^!)i^"=&^!2gconsiga^'/P^##*866^"I!921.02^+I9^##p149.8^!#?88.58^+I9^%#*57.35,-2056.14^+I9^##*866^"I!921.02^+I9^##p149.8^!#?88.58^+I9^%#*57.35,-2056.14^+I9^##*866^"I!921.02^+I9^##p149.8^!#?88.58^+I9^%#*57.35,-2056.14^+I9^##*866^"I!92^u"6^'+w78^*=@87^+N*878,3^)+z9^&A`^&+b^*+F^(-%^*NcZancud^"B5llanur^*)"^0&pRiñ^!/~^++y^#=.^'9B^&,aRodea el lago^%)YTortugas^!.bAoE^(&~a^1&paparaz^!/~^+!;3001^")q265.66^)+z80^&9J^6:Wa una Zhebra^#ENzon^))"a^/,4adáver^-"V55^"0Q563.0^!&k^"-|1033^&Tl^#1N^*%vUs^!#I^%!) reci^#3e z^&!W^"/!bol muert^#.jinvoc^!;O^'%v. Mátalo y d^7.s^%,Q^-"V44^"4o441.4^*&}8^&8($""%j^,"U730.68,-840.02
>>Vuelve a Trinquete^&3TGazlowe^.4bGazlowe^(47888^34(Botín robad^25,376^""C900.8^/[<Petardol^+=84^3!e^0;{^%"?Sputtervalve^)<A5^23Q^6;{^,!700.28,-927.85^'Z9ebok Mizzyrix^/[;ebok Mizzyrix^)!t65^3!e^"7m^!#hrapto^)=769^3!eH^-N'm^#M,^2!>690^!-t981.9^'<WBrewmaster Drohn^*"0el^#[/^"QNcervecero Drohn^)!t2^49}El barril vací^!S|Chen^3&)71.22,-894.07
.fly Crossroads ^")Ma a El Cruc^#>_^,3W666^!)[481.94--??^.%FTonga^%YTde Ru^*bl880^3!FSeres alt^!Jf^'&yTonga Runetotem^'&a489^2&PHamuul^%YTde Runa^&&a3301^3&Pura^%YTde Run^#Z/^,3W646^"-V22.48^(b2nkrik^0c4nkrik^)!U9^4#=Consumido por el odi^#"i>>En lo alt^%S|torre^-3Y605^!9>475.180^."IDarsok Movedag^*&/75^4HyLas ten^!2as arpía^'%TDarsok Swiftdagg^)E*76^4T0erena S^!=tplum^(b)to i^"cvun^'!scon tiempo limitad^-1I258^!JT-427.8^+IH^#(pBoticario Helbrim^)"1^!hT^1(=spora^!)whong^(%UApothecary Helbri^'%;85^3?EBoticaria Zamah^2#%595^!B_434.64^#'Famp^%Fz^''6^EG)2747^#Hj07.51^%6}^(Du^-:/a^0D1^)Et75^1!51896.5^"La7.2^/'{Quebrantad^"'(^*'U^4#MTribus en guerr^)n8ngletooth^&"e505^3K(^%D0^!#0^#D#de Agamaggan^&#Z5052^5#L^"D.^!#0^#D#de Agamagga^2-{1916.82^ZL`^"K*^0#I^(91^:KG907^3KFos truenagartos iracun^!1Y^%1:130^30Oelor manda saludo^28&^."P.isOnQues^!KK^3!B^P"?3^3!f^(M1$"d"h^3KFos truenagartos iracun^!1Y^%1:130^30Oelor manda saludo^3jQOwatanka2^?V71856.02^!1;3.1^/Tw2362^!8t2616.91^/Kd403^!9b2441.25^(TPa Owatanka (L^""% Trueno Azul)^!D_st^%FCSi^-S=^8C~Pun^"vucola e^%1t^'!U^%SDpuedes encontrarlo^1S/^(-3102^!Qg4^(Qa4^2!bOwatank^263168^"Um2461.52,3^8Ke2691.23,3^0Ke^%Uo2515.57,3^(~ST^&")so^:BZ^(3B^#H5907^-f&^iby^")N^1+V^8)5^:)n1^35dEl chilli^!v/l halcón^")3^Cc+^i,J^4ET^&"z^*,[4^yc*^")N^1+V^8)5$".&=^%11657.45^3)Z39^#(y49.35^1)4^'13657.45^3)Z39^#(y49.35^1)4^'13657.45^3)Z39^#(y49.35^*(ka un H^#%O^",K^9c)s Ala^)NJ91^&o}^=31^f#y^"%~^3Ff^>':^@4(90.47,-2391.93^!Fl^"!5tu^2fE^*"|el buff de El espíritu^!!Svi^!@Ude ^->Z^!12acc^!!Zalm^!!Wvendiste alguna e^#<H^(0te pas^'m`^)=f^I>l^!IM^1EWEl espíritu^!!Svient^,&}56/1,182.67,-1315.51,60 >>Corre haci^!Y5ascensor y ús^&#"^!1|r en Cima^!!S^"#2^+"Q56/1,38^"j73^!P+
.home ^!D/ablece^1v\^B!j-125.64,-1413.06^0VUlor^%nT Pétre^)Kb^#:m^1YN^0:O^'Vnlor Stonehoof^):w^4Nfetaleador^'Lgt^%bQs Poz^"B8las Vis^#Y.^)!M202.5,-1058.7^,*k^!!F276.6,-996.12^'TP^(H%^"G?^)#mla^*I!^#GA^)#I^!Gd^1#8^:GI^!!F254.06,-995.78
.trainer^!JTprende^!&mhechiz^"\(clase
>>No cambies a talent^"\(daño en^"uq (AoE) todavía (si va^!IhFuego)^1!e20.24,-1042.7^'_hClarice Fost^0.cClarice Foster|^'3M26^3<*Hasta^!q|la^"fMe nos separ^,Y0^"!T6.07,-1196.75
.fp Thunder Bluff >>^!Svigu^!SGru^"=>vuel^"Z'^,'Z^EYQ^&04^/P5^7h<su Cabeza^--33^"0?788.24^*lL6^3/A954^![S272.4^+V!|c#fSeereth Petrajad^*,Q06^4H%Los invasores gobli^+c'^"[@kaba^',dla^*`4662^4[(^#"OGrundig Nube Neg^!OT^")1652^43~Protege a Kay^)OSkaba Flat^*+_64^4\TKaya está viv^'OSSeereth^"+ebreak^(f_6^5{I bruja ancia^-\+42^"E'5.9^!}Q0.0^'J;Xen'Zilla^.&8Xen'Zill^),Q646^4bEChupa^"8A^,Pk^!"4365.2,878.29^&!}Ziz Fizziks^.!iZiz Fizzik^)63^#lK^Cm7^/"A926.25,1015.02^'eOammra Windfield^/fPammra^!Z:^!*0V^!5S^*!K^!#b^0!9^-#G^/"A^!,O47,968.13^!*bSun Rock^<*Kl Refugio Roc^"*(Sol^79<hs >> Usa^13e^"s6r a^A3K213.96,-1065.01^/WIMagath^&j2sini^!nd^+-I^55!^.)S^'+)gatha Grim^,k<0^!1a^0f9La ayud^!""los Reneg^!kT^0!V303.93^!2Q8.7^+tg^#dhArchidruida^3jq^)'!^"k-^14{^4jp^%5mrch Druid^%jq^1k@90^3f<Nara Ferocrí^,[d^#!H72.93,-107^!vI^%%}Na^!%oldman^/u~Nara Ferocrí^)nL1490^44~^>"W^*<!^K;S^%&b^0!4^7&D^6;n^(&j^!m9^/"lViaje a Molino Tarr^-tl^\:D si es necesario
>>Cambi^!)-especializac^!!&a Escarcha AoE s^!Uilo ha^"9v^1(Y28.19^!6k7.92^"5yThe^Qt>^.mzSub^"<cescaler^;li^Ity^!sK^4z(^1s0^6o+7.35^""FOrgrimma^!%*^%"/Orgrimmar
]=])
