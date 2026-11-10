-- Tempo Suite · guía de subida de nivel. Licencia: Guides/Content/LICENSE.txt
local _, TS = ...
if TS.Guide.lang ~= "es" then return end
local faction = UnitFactionGroup("player")
if faction == "Horde" then return end
TS.Guide:Add([=[

#hardcore
#classic
#tbc
<< Alliance
#name 1-6 Cañada Umbría
#version 1
#group Guía de Supervivencia (A)
#subgroup Guía de Supervivencia 1-20
#defaultfor NightElf
#next 6-11 Teldrassil
]=], [=[
step << !NightElf
#sticky
#completewith next
+Has seleccionado una guía diseñada para Elfos de la Noche. Deberías elegir la misma zona de inicio en la que comienzas
step
.goto Teldrassil,58.695,44.266
.target Conservator Ilthalaine
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con el |c#fConservador Ilthalaine|r
.accept 456 >> Acepta la misión El equilibrio de la naturaleza
step
#sticky
#label balance1
>>Mata a los |c#eSables de la noche joven|r y a los |c#eJabalíes cardo joven|r
.goto Teldrassil,62.0,42.6
.^%'f 456,1
.mob +Young ^!'zsaber
.^%'f 456,2
.mob +Young Thistle Boar^#&-xp 2^""U^Z%@|c#fDirania Brillargente^!!h|c#fMelithar Corzocelada^)#?495^3#1Un buen amigo^&%d+Dirania Silvershine^0!>0.899,41.961^(#=8^3#1La protector^!&Llos bosques^0&(9.924,42.474^&%d+Melithar Staghelm^!"U << Hunter
#era^0&(9.8,34.1
.xp 4-610 >> ^!"4enemigos hast^",6te falten 610xp^"-%el nivel 4 (790/1400)^.!usom--xpgat^0#\^-!J75^!%C^/!3^",6te falten 755xp^"-%el nivel 4 (645/1400)^-!u^/!_4.593,32.992^a&oIverro^!(;turnin^&%GEntreg^@%9Iverron^&#:3519^6%B^!%# en apuro^",(^)!o^/-`.hs >> Usa tu Pied^""hHogar^"-%ir ^!#%Ca^"-*Umbrí^"/E^:%d7.9,45.1^a%7Tarindrell^!+H^%#C^"*&^0#4^;)i^#"mTarindrella^(*0^4"O^:)i^"/Crequires^'/0^<1s$"!10^%#C56,1^4#8^;/f^)%d^%#C^"0"^0#4^?!p!^&!J^:7N^'%_7^S6!^&)_11^76"Sigilo Simple << Warrio^'1G3117^66!Sigilo^!"bGrabados^)!N^%)\1^5)QSigilo Sacralizado << Priest^')`12^!./^25{Sigilo Verdeante << Druid^&'~Warrio^1'n9.306,41.09^b'OKein^!&_vendor >> |c#wVen^"&abasur^",e^"'S^!!;^B"T637,38.442^&'VAlyissia^a"#Alyissi^),e^%&D^3(:^*&'
.traine^!!-Aprende tus hechiz^">uclase^&"T^&'`^73'^A;-sarnosos^6:_Cardo|^+9K7^&9gMangy^59V7^&9<^.9-^*'d$#U1_^%#e^y7!^7#e$#\5e^;#i8.6,44.3$"BE`^&%S^!3\^N6:^4L#^+DD^wFk^'.)^#(P^3)3A^%(3A^"(*^%"E^2Dm^&(Z2^!73^/#HAntídot^!4c^%(e^:=,h^!-Jing$";1CbCompra 3 stacks de|r |T132382:0|t[Flechas férreas]^05w^2,q807,41.65^')OGilshalan Windwalker^a"UGilshalan Caminavient^!1g^##~9^5:JVenen^!#Otejemader^.B0^"Hi^!Fo40^;GM^!Fo50^AB/80,40.97,25,0^3)m59,40.449
>>Sube al Árbol A^%"n^b5#yanna Semprergui^"KZ^'4/^8'}^0?D^#9P 1978 >>^%9CPicadu^"0/Serpiente^';1^"!`Everstrid^"9'^32m5,38.20,10^2#+7.76,37.27,10^4#+21,36.40,10^4#+81,37.83,10^2#+7.95,38.20
>>Despoj^&7}lLirios alunad^!8'del suelo^(753521,^#Sw^/#(6.8,31.7^(8Sa^"7yArañas T^&%N|r. Despójalas^"3?obtener su |c#lIcor^!8%su^!7ylGlándulas v^!%Zsas^*7b3521,3^(7591^&TlWebwood Spide^%Z~^.#/5.0,43^*"t^#=tGrell^,=}Grellín^*"Io^.";^"!vChampiñone^"=~|c#lMusgovil^/!Y1^*=09^%!6Grell^"!4Grellki^"0;^3*F^"8N^16n^z8H^51d^?K?$"E32^"6s^3.:a^16V^D7=2^P6p!^#JH^1?w$"KIH^*;y^44eo 4 monton^!D?^>4A^*N_^ZGs^mG!^EK_^.M>^%"E^K&M45^"%z50^a!sJ^!3<^"(Eluna|r escaleras arriba^GNFJ^!3<Brightmo^(&[^%PT^0"4174^"5|^'M@Shand^b+9Shanda|r escaleras arriba^)4W^5*7^/Pm^LKb^=?|^|?9^#"-^#>0^0!{^2=s^:?W^'>8^4YyHuev^!,n^'5q^!!&^'V{^U<c26,40.287^9;|^%#?Mardant Strongoak^a#1Mardant Fuerterrobl^*.A^#WJ^3.-s^"(Zv^%_z^%?v89^!4*^%(:Fuego lun^&v3^;Ug^-T!^sUE^%3,^3!7^23i^"g3^A--6.73,31.17,2^&THa^#|HGruta Narácnid^8Ey0,26.4^(=/u^!!hl^0%0^)<h al fond^%K_cueva^*:V7,1^%y_oftcore^2-/deathskip^!nouere y reaparece e^&LUÁngel^#"3Resurrección|^'\vskip
#hard^5!g+|c#wHaz un Logout Skip^#!,sal^!EE detrá^"`B^#B{^!"_^!.!^+AcMueve ^!Y\personaje^(uVparezc^"uPflota, l^!'Kdesconecta y vuelve a entrar|^!K-c#wSi te caes, s^!a`mente sal^)"3^#u;^"%dr^(%\|^6'B$"5-Y^5FC^1++^C+m^5lBLas invocaci^#</ Tena^&+A^Q0k9.062,39.448^~MtTenaron Tormentagarr^).M9^6.?Las invocaci^#</ Tena^)?WTenaron Stormgrip^'!+^5V!La coron^"Ana Tier^#0~
#sticky
#label vial^1s|9.9,33.0
.use 518^!*b|c#wUsa la^#<(4776^!;zAmpoll^!Ancristal]^!7?^"*TPoz^"Ana L^!=Z^)/&^!J:^>Uc$"nld^({)^""<$"(.a^%V%^&{'^5"<$"UcZ,^87d^=g[^)E.^>#!9.2,40.5^zB,^&*-56^5J|Los camin^"2DElun^#?n^?#"$"v,}^5K{^4)f^A0=^!qE^K/o^/T>1.159,47.644^&&VPorthannius^a"_Porthanniu^!ZV^#%T21^5pJPaque^!8V Dolanaar
]=])
TS.Guide:Add([=[

#hardcore
#classic
#tbc
<< Alliance
#name 6-11 Teldrassil
#version 1
#group Guía de Supervivencia (A)
#subgroup Guía de Supervivencia 1-20
#defaultfor NightElf
#next 11-13 Costa Oscura (Elfo de la noche)
]=], [=[
step
.goto Teldrassil,60.5,56.3
.target Zenn Foulhoof
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |c#fZenn Nauseapezuña|r
.accept 488 >> Acepta la misión Las apuestas de Zenn
step
#sticky
#completewith zenn
>>Mata |c#eSables de la noche|r. Despójalos para obtener sus |c#lColmillos|r
>>Mata |c#eLechuzas estrígidas|r. Despójalas para obtener sus |c#lPlumas|r
>>Mata |c#eRondadores Tejemadera|r. Despójalos para obtener su |c#lSeda|r
.complete 488,1
.mob +Nightsaber
.complete 488,2
.mob +Strigid Owl^,!C3^#!3Webwood Lurker^9%ispiderLegs^%"Za lo^!"j^5"M y a lo^!"jeVen^%#Z^E"Bla^#"ja^#%uaraña pequeñ^#"`|c#wLas necesit^%"~un^'&,posterior^"!jllect 5465,7,4161^%!WWebwood Lurker^"!3Webwood Venomfang^"%i^.'v56.08,57.72^&'YSyral Bladelea^b'BSyral Filohoj^)&G997^7&8tierr^"%tDenala^#+e^/#(5.954,57.2^("iAthridas Bearmantle^a"KAthridas Manto de Oso^),A75^3!FUna brisa problemática^!#. << Priest^0#)5.564,56.746^a"KLaurna Luzdelalb^!!Vturnin 5622 >> Entreg^+!=os camino^!!&Elune^&"gLaurna Morninglight^&!S5621^3!FPrend^"!'la luna
.trainer^!!Fprende tus hechiz^""Eclase^&%ERogue^3%6^")e145^b''ldia|r escaleras arriba
.vendo^!!8|c#bCompra y equipa un|r |T135426:0|t[Cuchillo arrojadizo^%+Lo]^''Cldi^"%F
#era^3%67^!#|948^&":Tallonkai Swiftroot^a#sTallonkai Cruzarraíz|r en la cima del Árbol^'(H3^!"j^/!hOdio enraizado^&!{243^42*El atrapasueños esmerald^%%;som$#G%0 << !Hunte^',)^P!U^'+GHunter^2%0890,59.20^b'BJeena ^!5Srco^%1C^9&199^!%nArco corv^!,2^"20^!'}uerno]^!&5si puedes permitírtelo (2 pl^!7h85 cobres), si no, omite este pa^!25^)"3^#!w2382^!!kFlechas férreas^"!Dhasta que tu Carcaj esté llen^!24^%6s2506,1^&'Y^""DFeatherbow^&#_Warrio^1#M6.221,59.198^a#-Kyra Espad^"&1Vient^!24^F.H^%'WKyra Windblad^?-~6.381,60.139^b#-annok Brisón^!0'^E.G^&&M^%!_eezeso^#<<^=&0308,59.48^b%bShalomon^@)B321^!'CGladiu^#'/^6(J5^%(036^@(&^'&a^#@d^%;qhalomo^":'^<"q08,59.48^b%bShalomon^@)B641^!'CEstilete^<(P4^%(01^"%0^D%)94^9#YDruid$"H#6^%-E5145^"7{achava^E%\4^"%0^D%)95^5#Y^20N619,59.78^'3\Innkeeper Keldamy^!"%^V"nel^#2[bernero Keldamy^!B{^#<%2159,^5;wPaquete^!F.olanaar^)6c^(!E^4!8Paquete^!F.olanaar^*7Vhome^!!8stablec^!2zPied^"4[hoga^!8EDolanaa^"KZ^:6c6.676^"&s^b/CDazala^"!Jrain 3044^(.?Disparo Arcano^&"fDazala^"KZ^9'85.945,61.56^bC+Kal^T0_al^7H7142,61.714^a"mCorithras Furia Lun^##~^"'Y92^!==^1Gya coron^!&Tla T^!L3^&!QCorithras Moonrage^'>-2^!'N^1LJ coron^!&Tla T^!L3^>#?7.72^!5I641^a"mMalorne^*Li^"#w2366^)!w|T13606^"+OHerboristería]^!"m13606^"+OHerboristerí^"+Cwe^#OIaria^"O>recolectar 5^#+[4187^!+NRaíz de^#L5^!+Bw^.O=de nivel 15 más adelante. P^"1<olvidarla después^!"~^"&@^%#1^'Td^+%F^+YLend^#VWSube^#!Y^:";al nivel 15^!,Wabilidad^&VZRecoge 5 ^,!G^!<msuelo^/VBde nivel 15 más adelante^+0V49,5^?O_7.242,63.511
>>Selecciona como objetivo ^!%n^!'@entinela Shaya^(VZnz^&1b92^"@zSanac^!!&inf^!V, (Rango 2)^"!8y^%1a9^#!NPalab^",Zpoder: enterez^%"%n l^!1bc#fCe^-"W^'az562^!\b^%67^#"Y^""O^4.?60.900,68^f1h^"Z!^),z^"ZJ^2,f^2Z0^&0H^#Z!^&+z1^4I7Semill^"S[Brezo^"FW^'+{1^4+nBrot^"e2Brezo^"FW^4.?61.63,68.89,55,0^3gt2,70.47,55,0^0#E9.04,72.52,55,0^2#E69,69.92,55,0^20+33,67.2^8!i89,64.84^5"Q1.21,66.28^)iQ^(#'^+j(^5jn^%#n^!)EDespoj^&fQl^2#1|r^'+@^('i91^!BU^&'g919^%d[Timberli^6d.$"&'&^"%+^0%s^6#n^5%C^"[t^/#CRellian Verdeguja^'&'^"#I^0%s^8#1^+2unex^00P68.02,59.66,120 >> Viaj^!m.a Aldea^!LWaeste^%<F^0%?8.02,59.^!;tAbre^#@jpVestidor de^'Y_^+')^+&v^"@ilA^3V&^*-{2438,1^"!'^/%>6.26,58.52^a#}Gaerolas Talvethren^2`l^#!a^#f4^0!O^5ew^%"JGaerolas Talvethre^'"<47^"5o^."*Corrup^"/1en Tuercepinos^#'{label^"yH^/%03.38,58.10^#5HUsa^#4.T1347^#OmAmpol^!9F jad^"LL^"41 Poz^%=LLu^&=M^/'-^*%I929^%%8$#VyB>>Guarda cualquier|c#w^"YC83^"Y;Huev^(ec |ry|c#w^":L^%OnPat^!4J^,qc] |r^!%zsubir|c#w^!4b397^"!VCocin^#:0^)?<^>|[^0+(10,52.43,60^43P9^!Gi07,50^45*14^!0{^)1V^6|/^0+(10,52.43,60^23P3.3^!3\22,50^45*14^!0{^)1V^#{h^03L06,54.66,50^45L17^!,O2,50^23w8^!3~6.3^%|+^2{Z^2k860.7,54.4
.xp 7+350^!-6^!#3enemigos ^"`te^%=|7 +3500xp^'m|--xpgat^0\+^-!c29^C!M2900xp^77.5^!"?^&.pZenn Foulhoo^b}BZenn Nauseapezuñ^)v{48^7J_s apuest^"5FZen^6Tz6.07^#}d3^|}A48^4<@¡Búsque^!dV reden^!.(!^6}[$"b{j^&6u^!5l^0&M^<5Q^:Ij5.56^!u~746^:~a^`"!^#~ULuzdelalb^)&d^%~8^1Z\^a}z^=v8$"4uT^%Zm^#sP^0&M^8s7^9|q^'zY^"bb^/*NFerocitas el Come^#!3$%*yw^Ntl$"<ym.vendor ^*%W^"4U800^>|b^Z"f$"!g/^Id1^-e\$/y{<^;%/$"2uK^5Zu^Zs{33^ns8$"Tw>^+Z=jewel^)`qa^#`dellotas viles^*`E^"QsGeneralmente se encuentran junt^!p(os tronc^"".árbo^!"P^(O!^&WM^0b3^(UYMísticos^)DN^&oiSi no hay much^"fYeMísticos^)DN|r, es posible que tengas que matar ^&f\eGuerreros^)DN|r^"U(que aparezc^"dD^(_d5^&emGnarlpine Mystic^5K>9.37,53.^!y.^!Kh^"US^5>A^=`GT133288^!)<^#Valar^)DN|r]
.use 8049^"8y^!Ycel^"SH288^!)<^#Valar^)DN|r]^""?d^"(Ir^&uAlJoy^!*s^(fH^-#i^#T\^'"ithe Dream Eat^&TF^"b-^"(S^1g(38,52.06,3^3UD^/#&$#T&a59.0^!-L^5U#6.5,65.5^5U#3.^!?z5^5UF3.6,62.3^7[w7,55.7$"J.D^1Y'^!Lz4$";Wh^52*^8T2^Fn'54.6^!&C84,2^3!c4.42,51.19,1^!i_^%mBRoca Mácul^'0Z^#Cc^3[551.2,50.6^+/jLord Melen^-{(^2inCabez^"iS^!k1ord Melena^!*.ued^!:5ar ubicado en^%+:lugares diferentes en^+!a^(lD32,1
.unitscan Lord Melena^'Op!^6I_^%!)^+/jLord Melen^-{(^2inCabez^"iS^!k1ord Melena^!*.ued^!:5ar ubicado en^%+:lugares diferentes en^+!a^(lD32,1
.unitscan Lord Melena^%n(softcore^2"jdeathskip^!aTuere y re^!)~ce en^#qsfÁngel^#<ZResurrec^!)m|^'M\!^B?M^8=F$"W?(^&i./som^=?H^8=F^{?(^Z=*^B)b42.61,76.18,5^){;l suro^!F*de^(!F^=%6^(!:
>>Haz clic^#ac|c#pPlant^""jextra^!`ufrut^!7E^'"D^!!-^/"5El fruto resplandecient^#c-^D!b41,67^"sY^(!,^!2LEstanqu^"ysArlithrie^#ji^&%0^#8ZspiderLegs^2!L41,67.07^":I^#d,^0{D6^"F|^({*turmal^&tu^7zpos Estanqu^"ysArlithrie^+5k933^&>m^6%/44.69,70.52,4^24~44.88,73.83^'1&^%<7^4~# y^(<:Venolmillo^F}w^%96P^!L<^/|D^#{W^"Kl5465,7,4161^%;K^,v2^!;H^%v2Venomfa^#V"^C5T^)*f,9^*%5Dolana^#[P^F+'$"&,h^")1^nIi738^Q/C^7#M7.121,61.29^bN'Zarri^'`# 25^!+I^%M+Cocina^&!*416^!p2^2/>recet^&)<kaldorei^'<Q16^5p2La recet^&)<kaldorei^'=harri^6ws5.29,56.82^a#'Byancie^&M: 327^"/C^#M*^!T/966^!)tPrim^!B=auxilio^(f(Byanci^%,)^3'6^*uq^9sg$";ud932^4#oOdio enraizado^*=Z^&tI^"s=^0#k^:s%^5@:^*uq^9sg$";ud932^4#oOdio enr^"%F^c%5^2tp3,58.31^44%50.22,5^!3b^2tp3,58.31,0^["f^"8{fSacerdotis^#.| Amar^&B=fSacerdotis^#.| Ama^!35|c#wpatrull^!!6carreter^!9y^&9o^%0K^(8T487^68Ecamino a Darnassus^&#'Moon Priestess Ama^%-9^/3|6.6^!L6^)O`Embosc^%3D^*OE^)J+7^/MMAmbush^#W\^;d?$#k&{^&N@^!#!^0'g^V"f^A7638.32,34.36^-@)Claro^!([Or^!GCo^=3938.32,34.36^'gdentinel Arynia Cloudsbreak^d&TCentinela Arynia Quiebranube^+DN^8)v^!!kencantad^A!Y43,34.03^"B"18152^3Au9^"ay^(ATamatist^*A@p^.A2^1!n ^*(;738^/@M^+"Pxp10^%BSharpies^(?U^">AeArpías Sangreplum^+>da^#>Qconseguir su^">@Cinturone^&_6eMatriarcas Sangreplum^%+'lanza^%y~6052^!#{O^"#osana^!QP^"#ay^#%)604^"#|Descarg^#[\lámpago^"|uwque hace^"TV daño. Inten^!<3rrotarlas rápida^!`O^,FS^&.!Bloodfeather Harpy^"-|Bloodfeather^%{Qmob Bloodfeather Sorceress^"-|Bloodfeather Fury^"-|Bloodfeather Wind Witch^"-|Bloodfeather ^%!6h^>%p4.61,28.79^EJzas hoj^"Cu^&&G^4=7Fronda fulgura^%Ie^,Z*^<"hmist1^0#(1.54,31.6^bAGNiebl^&1FwEsto iniciará un^'!t^![kcolt^!d2^&".8^3"#Niebl^'F#Mist^2b.#sticky^%!)^!!-.xp 10-267^!.o^!):enemigos hast^"i`te falten 2670 xp^"(del nivel 10 (3830/6500)^#f`Una vez^!i_llegues a^#{m^!f9de ruptu^!mF experiencia^%{u^(!ude^!)Eías/escolta y ve direct^"&<^)/z. Tendrás otra oportunidad^%(d^!!8ar esas^!!sones más tarde^(aD^"%J ski^'*,--xpgate^9%?33^"W0^?#w333^5#M17$#/#3ones más tarde^(aD^A(Erequire^!!'^2't$"Z4#^&Fy^!,j^0<y^#,O^S#S^%6'^:"s$")"-^&Fy^9<~^,8`^A"Q^&,u4^4`t^,b4^)Im^-_2$#E._^.#e$#y'l^N(}^)#e^1.~750^(G9^#.n110^(o#^%!)^&#e^*/4phase 1-2^1.~930^(G9^#.n880^(o#^&TD^'/1phase 3-6^2'e6,58^!N0Termi^"bjrecolectar 7 ^,gds^'gQ^5gE^+M6^4!8^1!z64^0Lc38.^!D~4
>>Si aún estás atras^#y4^*30haz^,2{las ^#2i al nor^(<0^#!D^4!8^34v00^'"E^"?*^'-y^"-~^5H{^&2A,82.01,36.70,10^+e~^&IJ^&"D^"?*^'-y^"!p^!'c^&2A,38.18,21.6^be7Rellian Verdeguj^!/)^&{T^5\/Rellian Verdeguj^'.WRellian Greenspyr^'ic92^4iSTumore^("E^#;g^%";^+.6^(!|4.96,9.01^[!e^#}nArchidruida Fandral Corzocelada^?\S^"+S^0*}^)+:isOnQues^!+V^&,)Arch^"'. Fandral Staghelm^2T`^(!|5.38,8.4^\SH|c#fMathrengyl Garroso^"#P^&@F^!!Zmedio^&&l59^!ye^0&[^%P6^%PC^#jNer^)jBtus hechizo^!-bclase^'4Pathrengyl Bearwalk^([[^#&.^.!}9.72,92.68,1^'[*^(!v6.65,85.93^&"T^(VU'moora^[!a^0YaA'moo^!YA^%&k251^44qLas lágrim^"-c^#PB^--1^0*.cast 1896^!#-Lanza Teletransporte a:^&P7^%PC^'5O^!;:en tu lib^"!8^%&P|r
.zoneskip^!_Wglad^'13^))!Moonglade,56.21,30^d._Dendrita Rafagaestelar|r arriba^&*4^%'<^0*#^0'!^"%)Dendrite Starblaz^',i592^!iK^0Z.spíritu^!*?gran os^"Yf^-)&Moonglade,45.12,26.78,15^&%JMoonglade,39.17,27.4^\<=^#*wEspíritu^!*?gran ^!'e^(S*5929,1
.skipgossip^&%3Great^!,( Spiri^'@<^}(}o t^!K)á regresar^"It^"Z4o^(Ih$"S'9^5oG^4#L^B%2^5UtEl regres^+ek^":V^*5& <<^#YC^/(v^)+ths >> Usa tu Pied^"QGhogar^"P.ir a^&l?^-L[^2nQ90,59.205^a%WJeena Plumarc^!(:vendo^!2W|c#bCompra 4 mont^!Opde^#c-238^"cJFlechas afiladas]|c#b. Equíp^!dOen cuanto^'Qi^'S6^!9T^""lJeena F^"`1bow^(}O^9@<57.121,61.296^%~?25^!jY^%2QCoci^(+.Zarrin^a%WZarrin^)qb16^4"DLa rece^!b< los kaldorei^'s+^#!F^0*4^)!- los kaldorei^E#J1.9,56^!CvBusc^"ju ^4s{, ella ^&sYe^'qb^0s@^;qJ$"!u)^Ws*maxlevel 9^.SP^*(FL^!che^"#o^%BNbea^2NH56.676,59.489^')fazala^!M8^\+I^"!l^()#606^4DsDomesticar la besti^%?( 13165^9>{^%+?^J"y^&/0^#"@^)"G2^0":9.9,58.8^#tK^#7}^.t=2164^",#us^"'mdom^'slu^!o{c#eRondador Tejemade^"#h^&4V6063^%n1Webwood Lur^)>9^A"n^&/0^!"@2^=":^a!e^"!l^(#f^%'d^0*I^4'F^+(l^&'l10^4.j^2'F^<s956.142,61.71^b7uCorithras Furi^#*l^(!,738^!'a^3.%coro^"S(la Tierr^'/yCorithras^!+yrag^(Jy3^"'&^1.dcoro^"S(la Tierr^"A<^8Z=60.900,68^+(tenala^b/h^#!l^*`c^54#^/wg^'_.^5N1El fruto resplandecie^%wV$">"B^#!l^*Qj^90Horazón musg^!<*^(Mh27^@"G78,68.5^3yelMa^%3b^#!l^)Qj4^54#^"yJr^!2=orazón
.is^!MdTurnedIn 927^6hp^/"82.6,72.2^'1G2^[1<Acech^!0Tsabl^!8.la noche^&iZDeb^!n<cer^""gderech^"_{l Marc^!D}tu masco^!t(retirar tu mascota ant^!>* poder d^',ma^!sV^+0D101,1^)#L610^#02Nightsaber St^'P1^%1uL^&\g^&!L^"7n^2?e564,56.74^\gp|c#fLaurna Luzdelalb^"6[^MPvLaurna Morningligh^'EsWarrio^1E_6.221,59.198^a"wKyra Espad^"\DVient^!DE^N!zKyra Windb^*QN^)Vw^+2:381,60.13^b4nJannok Brisó^")<^M!yJannok Breezesong^?Em$"m:q^A#{^>#7$"c>&$#\;i^9#3$#d.P^83w$"B'v^#%_^d&E^!pQ^i%U4.7,66.7^'#_3^[#PEstri^"(Westríg^"[9$"D"M2^%(.Strigid Screech$"K'q^5w\^M&'^I1"^?745.83,58.31,4^'nU^)'V0.22,53.83^3\c3,58.31,^\qg^>Qz^!"H^7Qs^!"v^&TFla carretera^2[2^(7/1684^5fVanar^(%a^2Zo^J:t^78|^s:B^%sq2^"D2^0w;uando ca^!/emanza^(s6^8'T308^"'58
.money <0.050^bM&Shalomon^%!Q^%c6un^%*75145^!*+Cachava]^#)GLo equiparás^"iJtarde. Omite ^!'epaso si encuentras un bastón diferente^".)llect 2495,1^&&1^%!s^'}!^)o,$#{*N^VaJ^G'!^1pU^,|G82.01,36.70,10^!U*Viaja^.s0^-,\^'!938.18,21^dujRellian Verdeguj^)gP^"<V^1"PRellian Verdeguj^'-&Rellian Greenspyr^(Y"^!6@^0*jTumore^"s%^-,\^'!934.96,9.01^dzHArchidruida Fandral Corzocelada|r^#PVcim^"GgÁrbol^(U5^!Ws^IYj^%P4^5U*^'+|^&%cArch^"}.^&"SStaghelm^'%D5^4=GEl Páram^"}sos Anciano^>#y1.21,17.72,8^&,E^(#a6.99,21.9^\#J^!*Wyurn^)&?^%0q^0!4^30T^&--yurna^)0|^4=GLa llam^%Midestino^=#w9.72,92.68,1^',F^(#a6.65,85.93^&%c^((u'moo^snU^#!}^)7H518^5#Ts lágrima^!@ql^"0t^._nsticky^/2M41.2,44.4^12p44.2,39.^'&e^(2F45.6,31.4^12p37.6,28.8^"20c#wLanz^.B[^(=J^"=<^(B;^!B.Caz^.B" para^(@gl^'U( 298^!%E|c#wAta^!w5enemigos^#*9^!vmra a^"Ner^&BZ40^!4uZarpa (Rango 2)]
.unitscan^&@9^#6`^!Z-^.2L43.2,42.8,55^12p43.2,32.8,55^12p43.6,26.0^9!e42.8
>>Mat^!~2os^!#zPisoteadores Brezo^%Sy, a^!-@|c#eLodo^"%.s Brezo^%Sy y a^!-@|c#eBrezo^"Sys a^#-:|r. Despójalos^""vobtener sus^!fz^#1G^*FO92^&SaElder Timberling^"F<Timberling Trampler^"F<Timberling Mire Beas^"_U^%b'Spinnerets^0!<7.3^!!&^4%z9,25.1^2!>7.3^!!&,3^28o37.9,25.1,3^28o40.7,25^!~;Mata ^!(1eLady Sathrah|r. Despója^%"yconseguir s^#%oHileras^%<|^,!M^"<Uuede aparece^!5Z3 ubicaciones^'?i^+%b2518^%%M^)!L^=E"38.0,25.2^0+K364^"+5Robar] e^"*oSethi^!l)Ancestr^-Mdes^!l+^!N%T13232^")OSigilo^"*{^!!1usa^%)\364^"+5Robar^#@ZeSethi^!l)Ancestro^#<W^!;Ua po^!I5ra^%5N�rbol grand^'TsEvita luchar contr^"!SSethi^!l)Ancestro^"!@ja qu^!@-^#U"rgo, luego ^!?| e^!N%T13232^")OSigilo^"*{y us^%+@364^"+5^#%d^!#)^"6testés det^!F?de él^+&y24^'S-^""6the^!9*en^%*Qsom^!E+^%2sphase 3-6^!E+^5HH38.3,34.^'4}Sentinel Arynia Cloudsbreak^d4`Centinela Arynia Quiebranub^"&{^&{3^!Ak^29Mclaro encantad^"5o
#som^!E+^%2sphase 3-6^!E+^,2s^#*Jharpies2^0&@3.619,29.819^(-Fa^",EArpías Sangrepluma^+(8^#+y^/(#Cinturon^!#[^"*:Matriarc^-!W^!'ll^!<Y^#('6052^!'yOl^!@_sanación^#(2^#('6048^"7!escarg^!@_relámpagos^"'mque^![? mucho daño. Inten^!\'rrotarlas rápidam^'KM^%1E37^%'6Bloodfeather Harpy^"'4Bloodfeather^%,<mob Bloodfeather Sorceress^"'4Bloodfeather Fury^"'4Bloodfeather^!o' Witch^"'4Bloodfeather Matriarc^",E^W&s1.54,31.62^'G0ist^a>#Niebl^&NbwEsto iniciará un^'*6de escolt^)?M93^4?>Niebl^">k^a,k4$"N,&^&G&^!?>^0BwNiebl^">k^E)prequir^!c:^6)4^#,.^\K;^E*z^&#Y^9T`^,0.^A&0^&'G^"LB^0O<^'L(^"#/^*S[NessaShadow^!`#^WSG
#ah^.G056.245,54.039,-1^.G056.374,51.820,-^eNSSubast^!BOde^'G*^!'~^"Zjr^!>=sigui^!8q objet^%=me^"#H^!3Nmis^"8~instantáneas en Costa Oscura pronto^2Z%no quieres c^#"Gninguno^!#P13397^"30Carn^!:\zancudo^!<4T13391^"30Mer^!P}^)!V]^'a?5469,5,217^!>Q^%a=12238,6,114^!u)^%Qquctioneer Tolon^'Qtuctioneer Golotha^%%E^"5;^=&170.679,45.37^'f4Mydrannul^a.dMydrannu^!9@^%kE34^4gE^!&1 Cantosombrí^#5v.abandon 92^"6Bbandon^.'aorazón musgos^'M[^+jb^(#n7.305,34.606^a.d^%mU^(.D^%ms^2.2^,mS^'mU^'m{^4_dVorlus Pezuñav^#,q^)"3^&;n^5b~^)G"8.7,62.2,^"Qh^",#haci^"AQVorlus Pezuñavil|^'u(^6q-47.2,63.7^+FjVorlus Pezuñavil^+J>^-J/^":Duern^!NL^&8)168^&I\Vorlus Vilehoof^."8^qc!^C"/^.'D^w(g^!'(^0'd^7&l^)m=^([K5.38,8.4^\l2^!*jathrengyl Garroso^"clel nivel ^!(cmedio^&'v593^5_HEl regres^4ibathrengyl Bearwalke^(*Z00^6q=erpo y^&)L^)T/^*e0814,9.255$"*dy$",j#^)y7$"-hn^*?H^'"D40.377,8.545^'{0ocaste^bzqocas^"Da^#%,610^5'=^(_mla^#_c^lgg^,eE^uft^5tc^8kD^3v+4^!up3^'8f^0t-$""ui^5#L^3sP^@0D6^!jc65.58,3^(/n^&2cfTurian^(2D^3"s6^!jc65.58^uuj^#+{segundo pis^!;A^2~8641^"L5aga arrojadiza equilibrad^)@[2946^(@*^"#F^4'P^Ipo^|p%^%(1^#nw^2(!^4nY^7p?^'o#2^4FBEl Sacrifici^!,F^)a|^2q&,85.8
.use 8155 ^"MJUsa el^&!K^#ShSacrifici^!,F^#a|^&l7la fu^.Q>2520,1^*?Jen^03=$"ipo^&'>^"&6^39(^7%w^7:v47.95,68.0^\(B|c#fFirodren Llamal^!*"^&t+366^!&4^"sN^#[u65^!#yHerboristería^%HS6065^!#yHerboristerí^%ths necesari^#j~recolectar 5^#%'4187^"dyaíz de t^!5O^)gd^+Ud^"9I15 más adelante. Puedes olvidar^!\1spué^"O'^"";Firodren Mooncall^#qk^'3`/^#=&/^""5^1<|56,46.7^\(B|c#fIlyenia Fuegolunar|r
.skipgossip 1186^"/d^"&6^!Jm^%&)el us^!'pBastones
>>Si tienes un Bastón en tus bolsas,^!0"palo^0;?Ilyenia^!"Kfire^.~8^*3*FlyDS
+^!_?quipa l^&0C14^"%SCachava]^"+d2495
.itemcount 2495,1
.itemStat 16,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<4.19^=:,58.76^!}f8
.money <0.175^\S#^"<yiyell Ciel^"K+^&_E^%0My^!0"pa u^%di5489^!#jArco corvo l^!t6^#Uu^&!S^&qh8^"19Flechas afiladas^)5l50^!hy^&A-^"!mSkys^!T(^?IK^2"q302^!v8$"%"P^'!?15^"q9^%&ide^!Edndente]|c#b. ^"%Qlo a^%Ek11^"0g^"5g854^)Tw^#!nSkys^!T(^?IK^2"q202^b(Z^T!o346^"(Dlfanje^!0bb^"_j^!~ns permitirte^(!,^;%0^)#M^*\.^2#4^A?830.00,41.43,1^*Oytrav^"y0l portal morado^#>Ula Aldea Rut'ther^+;`^(S456.25,92.4^\fb^!k\^/Y@^)Dg^#Y\^1g~^0Y@^%#=^"YA^)[;^'Yf^4J\Las pres^"9?^-d.^.S:58.399,94.01^b_{Vespryst^!g1^("o^5Qb^6!P^%"4Vesprystus^)!y^4LpVuelo a Auberdin^"29^%<d^"1v^.!258.399,94.01^b_{Vespryst^!g1.fly Darkshore^!%zuela a^*do^&"5Vesprystus
]=])
