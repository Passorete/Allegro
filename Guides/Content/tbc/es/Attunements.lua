-- Tempo Suite · guía de subida de nivel. Licencia: Guides/Content/LICENSE.txt
local _, TS = ...
if TS.Guide.lang ~= "es" then return end
TS.Guide:Add([=[

#tbc
#version 7
#group TBC Guía de Requisitos de Acceso (Attunements)
#name 1. Karazhan
#guideKind attunement
#title Karazhan
]=], [=[
step
#optional
+|c#wDebes ser al menos nivel 68 para comenzar la cadena de misiones para poder acceder a Karazhan|r
.xp >68,1
step
#label Deadwind1
#completewith Kara1
.goto Deadwind Pass,42.88,34.52
.zone Deadwind Pass >> Viaja al Paso de la Muerte en los Reinos del Este
step
#requires Deadwind1
#completewith Kara1
.subzone 2562 >> Viaja a Karazhan
step
.goto Deadwind Pass,47.0,75.6
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con el |c#fArchimago Alturus|r
.accept 9824 >> Acepta la misión Alterac^"'!arcanas^)!K5^4!>ctividad incansable
.target Archmage^%!V^##i^*#JPondReading^5"l710,78.267^(#8837 >> Baja las escaleras al Sótano^!#sMaestro^##i^&'n^+#KReading2
>>Mata a^!%!|c#eFantasmas|rque rodean^&"|. Despójalo^#&{obtener sus |c#lEsencias fantasmale^!!N^%#J 9825,1
.mob Unliving Caretaker
.mob Damned Soul
.mob Restless Shade
.mob Wailing Spectr^%#j^"&CPondReading^5%}910,78.275
.use 2447^!(D|c#wUsa el|r |T134075:0|t[Cristal de v^#'Uvioleta] |c#wmientr^!%{tés de pi^!++el|r |c#pEstanque Subterráneo^-"y4,2^#)wisOnQues^"(I^3!M3.75,70.74,20,0^6!M9,73.44,20,0^3!M6.84,74.90,25,0^3!M5.84,78.04,15,0^3!M8.74,78.87,10,0^/*=|c#wRegresa por el camino por el que viniste^"#Fsalir^!%b^0%i. Pronto entrarás a otra entrad^!+@^0%i de nuevo|r^&&6skip^!,(^&2L^*+<next^5#E887^!#+8^)09^),&^#"Kotro tram^!!6^'+qhacia ^3",^*(d^&+/^1#D54.56,82.09^7#t53.200,90.211^j(&junto a^%&uPozo^<&d^&2Koo^3/m55.09,74.81^4#G53.20,90.21^7#G88^!#+8^8%c1^"(-^5"0^(":7^5+1^)!u7^6+1^(!M7^9+W^#!(,70,0$#H0z^87w$"&5Hturnin^&49Entreg^@4+^'![^!9q^1!J^29V^'9}6^39pContact^!,vDalaran^J9B^"-k^!-<^#!7 Mountain^)=S Montaña^!34^#!7^)<#^#!7 Mountains,15.6,54^p"`Cedric^+!a6^4!NContact^!,vDalaran^):!9^39pKhadgar^/9BCedric^7.#^!-<Shattrath City^)<8^&!;^)%J^+!;,54.751,44.322^[%"|c#f^#"!^+#'^!"9^0"o^&"!^&"C31^3"8L^(4`^'B&^%!v^%"!^/8F3^%)wTerokkar Forest,39.634,73.553^'3:378^!"9|c#wBusca un grupo^"+hla mazmorra Laberin^""Slas Somb^!96n Bosque de Terokkar. Una vez^!5Lhayas enco^!4[o un grupo,^"4_ en Laberin^""Slas Sombras|r^08G31
>>^"Ekspu^#9/que mates a^!2<Murmullo|r, abre^#*>pContenedor Arcano|r^"?# suel^##3hacer^!!-aparezc^%7#c#eGuardián^!8Jprimer trozo|r^&2I^!*<eGuardián^!8Jprimer trozo|r^)1u^+1g^"*=lPrimer troz^%I9llave^,1931^%1(First Fragment Guardi^%G{$#'(T^"%{^0&C^4%a^'&'^!Ap^/+oEl segundo y terc^%%Z^2+D << !Druid^1#j^!QgNOTA: P^!*,legar a^!'Mtraz, d^!Qahaber comp^!)+la habil^!3Ede montura voladora, así como una montura volado^"(uValle^#(\luna^!@.kill riding,2^"7&^%#!dowmoon Valley,37.6,56.0,0 << Alliance^'##dowmoon Valley,29.2,29.4,0 << Hord^'K7Brunn Flamebeard << Allianc^'K7Ilsa Blusterbrew << Allianc^'K7Dama Wildmane << Hord^'K7Olrokk << Hord^#6(>>Ahora d^!Qa^"'2La Cáma^!!8 Vapor y El^&&O. No importa cuál hagas^#,0o
>>^%/>den^#F5cualquier^&/~^?-d^!+oinvoca^!YQ^/,A^A,T^0,(^,=_^#+bS^#'Z^0+P y^%+cT^('N^9+K2,1^++=2,2^"+,Second^0*~^!++Third$#@*~^!.b^0/;^1.Gf^##Bo^).n^4?kEl to^"6:l m^#K&^28)^'W/.is^!5+Available 10284^"-T^))&^##+a^"(qiénaga Negra, sin embargo,^"&5^"ML^"4*la^%-1^##+^"az^%.OHuid^!(fDurnholde^!-#letan^",z^&6fAntiguas Lad^!KAde Trabalom^"6CCavern^!>8l Tiempo^3586^%7`anaris,57.270,62.872^(Kw300^G7* Ciénaga Negra^Q6+^,!h^%"~>>C^##q^/!k^#;4Asegúrat^!<Kestar ^#O<^!(NMedivh|r^!2[^+!Omatado a^#9qAeon^"GL^)+86^%Nf^`)1Medivh^+(B^5Bh^3'3^''U^!Q~^/'E^%U`^#O<^.AsMediv^#)_$#(*?^!#t^0%K^6#Z^'%!8^6-mOjo V^"Vl^6Da^!*4TurnedI^!!&7^",c¡Enhorabuena! Ya cumples^!QV^!l!sit^%2n^2n,]=])
TS.Guide:Add([=[

#tbc
#version 7
#group TBC Guía de Requisitos de Acceso (Attunements)
#name 2. Caverna Santuario Serpiente
#guideKind attunement
#title Serpentshrine Cavern
]=], [=[
step
#completewith next
.goto Zangarmarsh,50.37,40.90,20,0
.goto Zangarmarsh,49.018,35.631
.subzone 3717 >> |c#wBusca un grupo para la mazmorra heroica: Recinto de los Esclavos en Marisma de Zangar. Una vez que encuentres un grupo, entra en Recinto de los Esclavos|r
step
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |c#fSkar'this el Herético|r
.accept 10901 >> Acepta la misión La cayada de Kar'desh
.target Skar'this the Heretic
step
>>|c#wEncuentra un grupo de banda para Gruul el Asesino de Dragones y Karazhan|r
>>Mata a |c#e^!!Z|r. Despójal^#&nobtener el |c#lSello Terráneo^-!1Nocturno|r. Despójal^#&nobtener el |c#lSello llameante|r
.^%(3^"#&,1
.^%(3^"#&,2^"".^d'~^""(Regres^?#P^!%us^'%q^!%Sel ^!%*ior de^6&OH^!&W^!#1turnin^'#&Entreg^g"s.isQuestTurnedIn^"#&
+|c#w¡Enhorabuena! Ya cumples^!%Crequisitos^"&qacceder ^!"UCaverna Santuario Serpie^"&L]=])
TS.Guide:Add([=[

#tbc
#version 7
#group TBC Guía de Requisitos de Acceso (Attunements)
#name 3. El Castillo de la Tempestad
#guideKind attunement
#title El Castillo de la Tempestad
]=], [=[
step
#completewith next
.zone Shadowmoon Valley >> Viaja al Valle Sombraluna
step << Alliance
.goto Shadowmoon Valley,36.368,56.953
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con el |c#fEnsalmador de la tierra Sophurus|r
.accept 10680 >> Acepta la misión La Mano de Gul'dan
.target Earthmender Sophurus
step << Horde
.goto Shadowmoon Valley,28.489,26.573
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con el |c#fEnsalmador de la tierra Pezuña de Astilla|r
.accept 10681 >> Acepta la misió^G#mplinthoof^!#8^6#*42.190,45.060^~"_Torlok|r
.turnin^'%,Entreg^(!,^1#m^+&zturnin^'!;Entreg^(!,^1#m^(#3^&!A458^1!5n Espíritus de fuego y^%!ciracundos^2#VTorlok^!#8
.use 30094 >>|c#wUsa el|r |T135462:0|t[Tótem de espíritus] |c#wy mata|r |c#eEsp^."c^&"E|r y^%!)^("c^-"L|r
^"!kAsegúrate de^!!0rlos mientras estén al lado d^D!a
.^%-b^"#',1^7'65.8,47.6,70,0^6'651.6,53.8,70,0^7'67.0,41.6,70,0^7'65.8,47.6,70,0^6'651.6,53.8,70,0^7'67.0,41.6
.mob +Enraged^""4 Spirit
.^%-b^"#',2^7'65.8,47.6,70,0^6'6^p%.9.2,36.6^6!:^D!H^O"k^4!849.2,36^."9Fire^%""$"b-5^#)|^0*Z^E)a^'*(^50u^+!oagu^I/8#loo^8#p7.6,29.8^9&I0.2,23.8^9&!4.7,34.1^<&%4.6,28^>'@7.6,29^>&'6.8,23^>&N0.2,2^>&(52.4,27.4^#&%^~.fagu^'!P$"4-(80,1^"+{^%+sWat^!:#$"h+c^68+^;(g^().^4:c^,"Tire^O(Qli^1@%,59^!%I.2,62.4,63.6,65.0,61.8,64^",s6,58.8,54.8,62.4,62.8^7#w8.8,54^=%!62.4,62^=%!^'"Z^:!>^'"N^:!>^'"f^:!>^'"p$"(*T^*#e$"5)<1^-("Ai$"m'j^5CK^;+!^&+D513^3+8Oronok Corazón Roto^?B%^5'"3.91^!1\529^[":|c#fOronok Corazón Roto^*!0513^4,!Oronok Corazón Roto^(+F514^3+8Yo era muchas cosas...^&*aOronok Torn-hear^#"j^;4351.8,18.4^;9A1,15.4^9''5.0,14.2^9!=3.8,17.7^9!=^&!m6^<?:^#!C6^:,}5.0,14.2,6^:,}3.8,17.7,6^(,P462^#,BPonte encim^!M(las plantas pequeñas del suelo y u^),:2161^!*JSilbat^!I%jabalíe^!'O^""H^"+lpara que un Jabalí vil domesticado cerc^"I'sen^!(5e l^!FA|c#lTubérculo^!'O^'Q\^&+9Es muy importante que NO mates a ningún Jabalí vil domestica^#5?Despoja los |c#^9"A^!!haparecen e^!.E^"#qdespués^*0&514,1$"U,6^!)z^0*Q^5)a^(*(5^3)yUna lecc^!)faprendida^`)G6.5,14.6^9&#7.6,18.6^9&#7.2,21.3^9&#6.5,14^>2v^&"9^;!?^&!p^;!?8^"!G^#9{>>Haz clic en^%(7eHuev^"(%despellej^!4Dvoraz|r^(+)^!*9destruirlos^#)3Ten cuid^!)u^"4Uélite^#7dMatriarc^!+Cdespellej^!4Dvoraz^")Vwque patrulla el áre^!Z~^*'F5$"W'8^!#w^0%Q^5#_^(%&9^6ZkClav^!='Condena^!!Y: historia y verdad^,#l9,1
.skipgossip^=*A$"N#P^!!;^3_>Clav^!='Condena^!!Y: historia y verdad^)!H2^4C1Grom'tor, hij^!0T^""B^)!H27^3!:Ar'tor, hij^!0T^""B^)!H46^3!:Borak, hij^!0T^""B^=*A^8P\576^!OG14^a&:^5"{^+%=^"#6^0%)^B"{2^M(0La carg^!+=^%"{^&!A^'"{Son of^%!H^!!&^<Q~5.98,28.7^9:446.1,3^?Z'7.6,31.9^AOm6.0^>_15,26^%-h>>Mata ^&:"eNagas Cicatriz Espiral|r. Despójalos^"1|obtener su^"9|Llav^"<6cofr^"%8icatriz Espiral^!:.Ab^";F |c#pCofr^"<6Cicatriz Espiral|r hast^";~d^!:(es^#F=lPrimer troz^!%sl^4%>^-0[22^%GjCoilskar Def^!D;^"GhCoilskar Muckwatcher^"GhCoilskar Myrmidon^"GhCoilskar Siren^"GhCoilskar Sorceress^"GhCoilskar^"Q_keeper$"Z'}^!+[^J1%^3+(^(+h^4J~^5+B - ^*%~recuperad^'JN^:*f^5"W29.617,50.397^a"1^%/5H^9!=^!/L^0,:^?/52^4pLCárcel^#'2ristal demoníaca^'UH^%/5^0*Z^5"W28.005,47.568^(.)a^#=Cest^!=yl dolor Gabrissa^*-Za^+-Ila^'-8^%"'i^!G!^++J^!sFmob Painmistress Gabrissa$"W%k^5if^f"3isQuestTurnedI^"#4^7[!29.539,50.5^gT"^%QF de^#"s|^*-'3^4;@Lohn'goron, arc^!\@ c^%=9r^)WD^"[I of^#"s^A6?30.2,56^:l|32.0,50^:S%27.2,52^:Fp30.2,56^=aZ32.0,50^&j=^5":7.2,52^64'Illidari^:3O^!'%ohn'goron, arc^!\@ c^%=9r^#=0^)&h37^%&WIllidari Dreadbring^%0ZIllidari^!&Olas^&0[^&!:^"#>stalk^%!)^&!:Shocktroo^>5K$"-(w^'*\^"'Z^13c^@'?^(@d^4ua^52Q.^*33^#&f^;&z^9)3,57.5^#IUDirígete al sureste^(dO^8(( te sigue, camina por esta zona^(8(invo^!QC^#I4Veneratu^!"!Múltiple^!>S^#)s|c#eVeneratu^!"!Múltiple^+)Y^+)H^#=kSegundo^O=\4^&tWVeneratus the Many^Z#.$"3&~^"#w^H9_^3#B^(%%^4Gu^7#\Segundo^78,^K%c47.557,57.178^a7O^2L0^,#%^!LG^0"l^4L0^("'^43ISobre cabezacardos y h^!W(^)i#^#L0^OH63.7,53.3,55^9F32.4,58.3,55^9F33^!e3.7,55^=GQ59.2,55^!/m^,aep^'W)arakkoa podri^!pg^'_Z^0_=porque te pueden hacer daño ^!;i^!!K^!)z^*,07^%[|#^%,0with next
.zo^"}Ittrath City >> Viaja a Shattrath^,'cttrath City,63.944,70.02^b'5Tobi^".kComeporquerí^!>J^(&2^51Ns^<%,^'%O5^40bEl far^!w! ^##~de sangre^&#jTobia^"+mFilth Gorg^%32#^%,0with next
.zo^1}I >> Regresa al^"!j^(m4$"U-[^""f^1{,^:"I^'"p7^4"ePerd^"Da^"#/...^!41unos^#"?^A*d^0!b^5(t8.959,57.495
.cast 370^&poU^)p/365^"o}F^5"F^"oTal fin^!'8l puente^!#`^!Is78,Perd^"Da^"#/...^!41unos^%"?RP^%pz616^<'m^+"p^"!'616 ^%9B^!6+eEnviado Icarius|r cuando sea atacable^78z^#JWMisiv^!4~Tempestir^.J@7^&7uEnvoy Icarius$"U'm^"%H^0&,^B%0^(%S^4b4Rev^!kHen^)'z^b0_9.6,60^:I"^!bY66^:IG44.4,67^:IG^!bY70^:I"49.6,60^Bb}66^=H/44.4,67^=H/^!bY70^,Gc^!'8clipsianos^<a*^!&JArmadu^0&36^&%|clipsion Archmage^#%zclipsion Blood Knight^#%zclipsion Bloodwar^&\NEclipsion Centurion$"V%e^5>}^4)}^(*B^6S9^!Fy^"L>n quiere, l^!z%^!G=^D=f^01C^%0e96^20Y564^!0?Disfraz de elf^!!;^#0'^&.M39^<"[6.458,71.944^&.M39 >>^.C9Gran Comandante Ruusk^!FH|c#wAsegúrat^!AEllevar puesto^(0M564^!0?Disfraz de elf^!!;^*0'ctiv^.MS7^!M@^0tTGrand Commander Ruus^<Z{$"7)A^7PM^B'+^('O^4c~^Ch4^!&W^b/l^#AZ.8,6^9,C65.8,59.8,6^*Ud|c#eRuul el Ensombrecedor^@L(Terc^DlH^!#(eRuul el Ensombreced^!MK|c#wgolpea muy fuerte. Se recomiend^"Sw^%(vs ^!)\con un grupo ^#(v^"&=incluya tanque y sana^!!'^,(y^&g/^!!9the Darken^>p*$"6't^5e/^J%L^(%s9^M%f^*!n^0M!^7#t^6#O3.918,23.529^a%d^"!S C^%_lR^#cL^(k4^!tB^H#N^:sn^'IN^!T_^JUP^8T*^'#a^!"\^J#N^6")^'"i8^L+a^&!m^"!S Torn-heart^>2423^%1lCanaliz^!ZbT134423^!/B^5"C^"5%dur^!6(20 s^"%:^#=>invocar^&bdCyrukh el seño^"SoFueg^!'&^#6P57^<,53.249,44.83^'6T57^&F;^!/KCyrukh el seño^"SoFuego^&.=Cyrukh el seño^"SoFuego^#-|tiene 369k^"5/lud^w-b. Los PNJs también te ayudará^.a'8^&,OCyrukh^#Msrelord^<,52.190,45.0^g_jnsalmad^!%T la tierra Torl^-0a^")k^H*d^&)7Earthme^!:4Torl^9>/^dYF54.751,44.322^a-vKhadg^"Y|^&)v88^!,i^2)el^%(-la t^"K*ad^&)7Khadga^-2.^)Wj53.991,44.743^bz0'dal^*,z88^8,i^4#/^(#U4^4W=rueb^!5qlos naaru: piedad^*#W5^4W=rueb^!5qlos naaru:^!9dz^)E@88^4N+Prueb^!5qlos naaru: t^!''d^("y^!!P^""e^#Aqhor^!'qnes las 3^!!-on^"~aPrueb^!5qlos naaru. Toda^!*oas^!!-ones re^">%n^%*Zars^(o`haces las mazmor^!oVn dificultad HEROICA^&AuLas mazmorras^!*Odebes^%*Zar son: Salas Arrasadas, Cámar^!5qVapor, Arcatraz y el Laberint^#:Vs^#EJs^!+qC^"&Ta^-!} en men^"[y55 minut^![yspué^!#tmatar^%Z*Brujo supremo Malbisal^"A'bes matar^%Z*Verdugo Mano Destrozada|r ^([e^!%|^#"A dentr^"yjlími^"G\tiempo^>A%Hacha^!1Overdugo sin us^!*V^+Z0S^%1U la gu^!-hKalithresh|r e^"-4^,!h^?A%riden^"G\Kalithresh^-u7Murmullo|r e^!.)^5!E^7A%|c#lEsenci^!!cMurmull^"1m^#!(a El^&!U. ^+Gfque^!.PMolino Torment^!!Ymaná|r siga vivo ^!*&derro^#&ojefe^"&D,^!"SPresagista Cieloriss^,5h884,1^*5f885,1^*5f885,2^*5f886^%md$"</W^!-Q^1\m^9-9^(.B^!,m^1\m^9,Q^(.B^5Qk^=+n^(,5^4;h^2!gMagtherido^'8n^*1;^))Pagtherido^-;a8^!;L$"A%v^59B^2!gMagtherido^'8n^(1;.isQuestTurnedI^""*8
+|c#w¡Enhorabuena! H^!'Asbloqueado el acceso ^!(6Ojo: El Castill^%LH^#f~ad|r
]=])
TS.Guide:Add([=[

#tbc
#version 7
#group TBC Guía de Requisitos de Acceso (Attunements)
#name 4. Monte Hyjal
#guideKind attunement
#title Monte Hyjal
]=], [=[
step
#completewith next
.goto Tanaris,65.669,49.940,50 >> Viaja a las Cavernas del Tiempo
.subzoneskip 1941
step
#loop
.goto Tanaris,58.86,54.22,20,0
.goto Tanaris,58.21,54.79,20,0
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |c#fSoridormi|r
>>|c#fSoridormi|r |c#wpatrulla un poco por la zona|r
.accept 10445 >> Acepta la misión Los viales de la eternidad
.target Soridormi
step
>>Mata a |c#eLady Vashj|r. Despójala para obtener |c#lRestos del vial de Vashj|r
>>Mata a |c#eKael'thas Caminante del Sol^*"-o^B!|Kael|r
.^%'p^"#;,1
.^%'p^"#;,2^#&b^Q'pRegres$#k'4turnin^'#;Entreg^`#,.isQuestTurnedIn^"#;
+|c#w¡Enhorabuena! Ya cumples los requisitos^"'eacceder a Monte Hyjal|r
]=])
TS.Guide:Add([=[

#tbc
#version 7
#group TBC Guía de Requisitos de Acceso (Attunements)
#name 5. Templo Oscuro
#guideKind attunement
#title Templo Oscuro
]=], [=[
step
#aldor
#completewith SeerUdalo
.zone Shadowmoon Valley >> Viaja al Valle Sombraluna
step
#aldor
.goto Shadowmoon Valley,62.648,28.445
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |c#fAnacoreta Ceyla|r
.accept 10568 >> Acepta la misión Las tablillas de Baa'ri
.target Anchorite Ceyla
step
#scryer
#completewith SeerUdalo
.zone Shadowmoon Valley >> Viaja al Valle Sombraluna
step
#scryer
.goto Shadowmoon Valley,56.258,59.586
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con el |c#fArcanista Thelis^*%Q683^U%A^#!0^#!(^*'##loop^9"C0,37.1,0^7"C9.0,34.9,70,0^9"C0,37.1,70,0^7"C9.1,39.3,70,0
>>Despoja los |c#pTrozo^!#|^%%'^##w|r del suelo
.^%#D^"%G,1^,#Tloop^7"C7.6,39.2,0^7"C7.6,39.2,70,0^7&t0.8,34.6,70,0^7"C5.8,39.4,70,0^7&t0.6,38^%"9^e%+683^&#;$"D-"turnin^'+MEntreg^C'i^'+T71^3'sOronu el Anciano^C*v$"B)Hturnin^''zEntr^N%,684^M#O^8--^8)N191,32.877
>>Mata a |c#e^!#9|r e^!!Sbalcón^+*A71,1
.mob^##:the Elder^D"l7.191,32.877
>>Mata a |c#e^!#9|r e^!!Sbalcón^,')4,1
.mob^##:the Elder$"V&s^"#Q^0'w^/'#^(*Q^4';Los corruptores Lengua de Ceniza$"y)|^!';^0'w^/'#^('F5^43\os corruptores Lengua de Ceniza^\&o49.887,23.012^"-Ytruye^!-Mtótems que protegen^##KLakaan|r. Mátalo y despójalo para obtener su |c#l^!3f de medallón|r^,+y4,3^"*;^"!U^C"\8.289,39.564^D"(Uylaru. ^(*qUylaru|r^#!Coja^#%Yl^!3f de medallón|r^,+y4,4^"*;Uylaru^C,v1.164,52.84^#3|^>"!Eykenen. ^(*qEykenen|r^#!Coja^%!)^!3f de medallón|r^,+y^&*>Eykenen^E,v083,73.687^H"(Haalum^C(F^6%q Haalum^0"H2^""4Haalum^F1D^S!WHaalum^C(F^6%q Haalum^,"H685,2^""4Haalum^D,j$"I#i685^3"6^<,c$"H-'685^2+P^<!@$"S/;685^P-\$"15b^516Los C^:65^(9u^56Qa Jaul^!6%la Guardian$"z9/^!6Q^5!9^:65^(6`6^5K} Jaul^!6%la Guardian^_5w57.328,49.5^!<v^\"BSanoru^,(E^6#v^6"o^'#722^3#+Prueb^""iealtad^&"USano^E,/^n!sSanoru^,%)^!#,^2F0^5"n^'#722^3#+Prueb^""iealtad^&"USano^&,/^=N+02,48.7^:PN6.35,49.98,5^:Lj7.02,48.71^<!J8.09,49.7^#!K^*HcZandras|r
>>|c#eZandras|r |c#wpatrulla por la azote^!"garrib^!.?^)0-22^%4@Zandra^#)6$"?&1^"#)^0#d^0"l^(#3^4_BAkam^')N^+"Nabel^)\8^8&07,47.80,2^<!H7^!!(50,1^:!H8.110,48.184^b56kama^%'5f^!"p^#'%está más adentr^!6?^2*J^,#v^5V9^#"p^&#770^43AEl vidente ^#"G^%/K^!"o^""Y^*dDnext
.isOnQuest 10705
.sub^!d,384^!*i|c#wEncuentra un grup^#6[El^!/Etraz. Debes hablar^&%)^!"G^!Y9ntr^!6?la mazmorr^!&Wsubzoneskip 3848^""Z^`%c^!"G^*#v70^5-`^/%V^(%}^46)Un misterioso portent^'%F^"%J^6%6^7j0Regres^8im^B,2^<(P$"p),^)!E^50mUn misterioso portent^)NU707^6%obancal de Ata'mal^1+D^5#S71.597,35.508^"-4w^#3J^!CAre^!g_eLadrone^!ahalmas^(&2|r^"*<que^#==eSeñor^")as^#&2s Aullamorte|r aterrice^#\N^!g5^!-6^"3J^!=;eSeñor^")as^#&2s Aullamorte|r. D^;IBCorazón de furi^&-7wSe recomienda^!C6^%&ts esto^!"M^&*D^#&to^!C6incluy^!*Ftanque y un sanador^,2Z707^%2F^"#Llord Deathwail$#o&'^!*?^30&^0*%^%*J105^4={La promes^!4Q^+7f^<3.^%.Ottrath Cit^)yh Shattrath^,#tttrath City,53.98,44.73^b!{'dal^)!0105^58ZLa promes^!4Q^+7fA'da^##u^1.g^&2V6^"*@^"2Etra en la banda Caverna Santuario Serpiente^%1{derrotar al jefe^0'Tprofundidades Karathress|r, luego^"7v^)K7V^#5mO^!W_^!+pse e^&8Cdetrá^!.nél|^#kk^cKqV^#5mO^#W_^&0M94^4iOEl secreto en peligr$%f4q^#&<^3./^0%}^)&F^4;dArtimañ^"@ho^)PMc^,ku^(5zuse 319^!>b^(GPA'lar^"sWEl Castill^%=hTempestad mi^!'`s llevas la |T133132:0|t[Capuch^!*B^'PKc^!P@]^*1Y946^&}&$%\%b^#(;^1G<^?'~^((D^4=OUn artefacto del pasad^2FH^*'9Ira Fríoinvierno^"''Monte Hyjal^7:<l^!'2lFilacteri^!&,fase tempor^"1v^*%{7$%g%k^#("^3D|^3'b^((,^4S"El^!Bh rehén$#6:q094^5N2El^!Bh rehén^*(.9^6;?^!-Kda ^!L,Templo Oscur^('K^;7y^u%K65.233,43.95^\iw|c#fXi'ri^'FYi ^!Uvs e^'F+, asegúrate de^!;_los otros miembros^!'Y^"F&hayan^!"degado^)"sant^#Hs^!"y^!,Ksigu^#<{La a^!"yc^!"kautomática ha sido desactivada^",Yeste pas^+PA^###^3>Q^9"c^'#-85,1^5.%a distracc^!"k^!,W^+>0Xi'ri^;!?65.233,43.95^!iwc#w^+#}Xi'ri^%HZcomenza^!Fv"Roleplay". Puede se^"AWnecesi^"L0perar junto a él durante 1-2 minutos ^"L<aparezc^!2B^%.3.^!"Mvez^!&J^)_#haya ll^!%{, sígue^!uacontinú^!wY"Roleplay"^-1~^"z8skipgossip^,"1^HOn^w'w^(#`^6ne^:"L^'"u5^4-9Búsqued^?:e^)"(is^!ZfTurnedI^#"o
+|c#w¡Enhorabuena! Ya cumples^!![requisitos^""=acceder^0**|r
]=])
