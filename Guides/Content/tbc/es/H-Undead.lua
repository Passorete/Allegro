-- Tempo Suite · guía de subida de nivel. Licencia: Guides/Content/LICENSE.txt
local _, TS = ...
if TS.Guide.lang ~= "es" then return end
TS.Guide:Add([=[

#tbc
#group Guía TBC (H)
<< Horde
#name 1-6 Claros de Tirisfal
#version 7
#subgroup Horda 1-30
#defaultfor Scourge
#next 6-10 Bosque Canción Eterna
]=], [=[
step << !Undead
#completewith next
+|c#wHas seleccionado una guía destinada para No-muertos. Se recomienda elegir la misma zona inicial en la que empiezas|r
step
#completewith Zombies
.destroy 6948 >> Destruye la |T134414:0|t[Piedra de hogar] en tu inventario, ya que ya no es necesaria
step
#completewith next
.goto Tirisfal Glades,30.04,72.78,8,0
.goto Tirisfal Glades,30.27,72.78,8,0
.goto Tirisfal Glades,30.22,71.65,10 >> Sube de la cripta hacia |c#fMordo|r
step
.goto Tirisfal Glades,30.22,71.65
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con^*"8.accept 363 >> Acepta^#'-ión Desvelo brutal
.target Undertaker ^!"3^!", << Warrior/Warlock/Priest/Mage^,%)Vendor^7"'70,69.28,0 << Warrior/Warlock^4"'29.92,70.30,40^9#"70,69.28,40^6#"29.18,68.94,40,0 << Priest/Mage^4"'29.10,67.66,40,0 << Priest/Mage^7"'19,65.32,40,0 << Priest/Mage^"(&Mat^!"9eCarroñeros jóvenes|r y |c#eMurciumbríos|r. Despójalos hast^"+>tengas 60 monedas de cobre en objetos^"-Kvender (incluyendo tu armadura)|r << ^s!w^"+>tengas 50 monedas de cobre en objetos^"-Kvender (incluyendo tu armadura)|r^'"&^n!s^"+>tengas 10 monedas de cobre en objetos^"-Kvender (incluyendo tu armadura)|r^2%pmob Young Scavenger
.mob Duskbat
.money >0.01^.&w^7&[Training1^5)S2.22,65.64,^!2.Entra en el edifici^',~^*!;label^<,E2.2^!)744^a.[Joshua|r
>>|c#bCompra|r^!1{279^"1qAgu^!1fmanantial refrescante] |c#ba este^""[dor|r
.v^!,C >>^!,E^!/FBasura
.collect 159,10,383,1^&-9Joshua Kien^)!L^!,g^"!4sticky
#label Piercing^a.[Venya^%#`fSarvis^&"9^!"(^`.Z^)!z^"0*^#4;1470 >>^24-cubrir el misterio^)!p^60%98,66.41,^#/[^&)Wturnin^%45Entreg^:4(^&4;4^341Los autómatas^70&84,66.20,^!1>^##T^!"+ Marthand^&#VShadow^#'W ^"!z^3#A^4';1.35,66.21,10,0^a!eElreth^)4?76^341Los Malditos^70&86,66.05^;#`^%#_Novice ^"!v
.xp <2,^'.~^"*0requires P^#)v^6!:9^!%'06^a"\Isabella|r
.train 1459^!!apr^!+!|T135932^!+lIntelecto Arcano]^&#`Isabell^"=Y^)&Y^B-I0.81^"&e^a"\Kayla^*+1^.+"^##\Kayla Smithe^(/-^*.~^<'*^!#'3^b2oMaximillion^'%S3^!DT^*%@817^#%0molar^'#wMaximillio^'0;!^#!C !^I*'^>+:^i.\$"),E^A*T!^#!C !^!'#$#K)S^#<`^1K?^D;74^";q^b.9Archibald^<8|^#!GArchibald Kava^5*Mri^9;,68,65.5^b.9Dannal^'(w6673^,(i2333^!(SGrito de batalla^'(FDannal Ster^"(2
#optional^%,E^'<:^%!)^&,L^'.n^%7d#loo^6I>1.82,61.4^8P11.11,60.71,3^8-D2.07,60.17,3^8-D2.26,59.21,3^8-D3.28,59.53,3^8-D3.66,60.76,3^8-D3^!481.81,3^8-D4.21,63.05,3^8-D3.01,63.01,3^8-D^&!*8,3^"7B^&E2Esquel^!Cw^!CSóse^/DZ^!Cqobtener sus |c#lCalaveras^"CTóse^!Sn.^%'j^!;E,1^"B|Rattlecage Skelet^(.*^&!f^4UD^&"~^!Z_s descerebrado^'J|^!Z_s espantos^@Je25^dJ<^"!gMindless^#Z`^"!gWretched^#Z`^)Hw025^E6A2.23^!+'9^9W;$"oFm^)DY5^8DI.isOnQues^"AO^E%F^F9O^%FG^hIO^&8-^#GC^37z^/G'^5DY^@(?.cast 688 ^!"TwLanz^%"H6218^#:Hvocar diablillo]^#/3^"/!^%bQ^/.[^/I}^;.E72,63.9^:-}72,63.9^:Y%30.69,63.8^:Y%30.90,62.2^>aS3,61^%`'^4!831.1^!1J41^9!=31.80^!1I3^9!=32.85^!0S^"_F^4!832.90,63.5^"`_^4!833.4^"0T^"`%^4!833.75,62.8^"`%^4!833.5^!0T8^"_F^4!833.55,64.57^9!=33^!*U4.9^"`%^)/}^M-o^(.u364^%.e+^.,(^&.s364,2^#!B^-1g^)Lq^,h{^2he2$"#3y33$"@2n33^*Ls^,h{$#b15^'`n^?DY^44i364^%%6<0.0050
.itemcoun^"!'<1^'4K^2('^)F#2$#b#f^&4{^?DY^44i364^*%650
.itemcoun^"!'<^"7u^j\s^"e`^%N_^/OW !^#'&^h!m,^*Nd^#ea^*Tv^ueN,^*Nd e^,ZH^&[l^h!m,^*Nd^#eaDuesten^*nA^'Q*^!PF^08z^-P/^%NQ095^3NGUn pergamino simple^*JB^%NQ09^4NH^*!fco^!pNad^!iwRogu^'jS3097^3!7^+!facralizad^!iw^%"i^'!B^!pd^/!3^*!fglífic^!iw^*jV309^"b5^.!2^*!fcorrupt^+iw^%!B901^3!7Sacudir e^&Hm^&)g+^3TZ^iZn^LU[^#)e+^,T;^@U*^#"`09^!b5^0"O^?%g^=e/^+oE^#"#^(,W^+oE^#"#^%+8^'&7^'!C^&wi^,!0^<&L^=iZ^'&7^'!C^!'Q^0!4^A':^%"%Dark Cleric ^#)}^)'!^9T%6.02^('!$%,7b^?7N^#K#^7JB2^![Q66.6^7#I2^![Q66.6^:I*29.4^!ak7^:H\29.60,64.0^:FE29.67,63.39^<H[09,61.5^;Gg0.97,59^?H561,58^=D[^!\'57.7^;FE^!F{58.35^:DW4.32,56.79^.D/Carroñeros jóvene^'ATC^(!>pulg^1G2^2`'Garr^#F`^&!>^!)+^&!HMurciumbrí^(GJMurciumbríos sarn^1G2^2`'Al^"F`Murciumbrío^%)+wIntenta evitar^!!'Murciumbríos sarn^"G2 si puedes debido ^"Fvson mucho más difícile^!F_matar^!Fulo^!_teMurciumbríos|^#(2^%Hl76^&I-Young Scavenge^#E}+Ragged Scavenge^*I<76^&HbDuskbat^%I+angy Duskba^"+($&se/^)'S901^=iI
#xprate <1.5^*oy$&H&t.xp 3+940 ^#!Denemig^&Q'alcanzar 940+/1400x^)z,/^#E?^"!T8^?!L8^%!)^!;!!^#F- !^#E?^?VyGhoul^+'G>1.49$&_'5710 >>Grind to 71^''d(NOT TRANSLATED IN :esMX YET)^5(F7^!m1Grind to 77^''d(NOT TRANSLATED IN :esMX YET)^b'Y^OAG5$#5@o^"62NO dejes^"a>u dinero baje de 1^#a0 de plat^(O4^.%M^L\%^&[>1^*D!901^.[12^"aD^zZv^'I/^#O4^0H{$"ANw^%I-^"MF^4TO^'M*^#MN63^5T"El último deseo^!<=arl^'[h^NLu^%+\^EM}^a&b^&[y
.train 58^"V|pr^!'atus hechizo^"C[lase^&!_^0N7^)gj21^&+_^EM}^a&b^&[y
.train 2052^!"3pr^!'a|T135929^!)ESanac^!"!infe^!,8Rango 2]
.train 58^"V|pr^!'a^"yZ07^!)EPalabr^!(6las Sombras: dolor]^&!_^0N7^)gj2^&+_^EM}^s%A1243^/#C8^."Hpoder: entereza$"1"k1$"I%y$"("b^'%y^FY|^a#[^*lt^&'17^.*F6118^!"HC^!b,^!*(^'"&^(a:^*7~^8!C^#_`^a#[^'kQ^&'11^"cg^)&}846^!"HDescarg^!"=Escarch^!&J^""!^%`v^0F,^D1&^Z#Zel^!"{Guardi^#"= Muerte Saltain^!25el^"21jecutor Arr^")i^'kU^"&w^.5EHurgar en Camposanto^:Zs65.62^(dZeathguard^%!A^'il^!F=^05GHoya Nocturácnida^67!2.1^!"M0^'`O+Ex^'!+e^,L'^"Dz^6=/1^!"M01$"0"l^)!-^")i^%ij^!F=^05GHoya Nocturácnida^(7@Ex^'!+e^'&9^!>I/^&ng^5=.42^!'+^b+oArchibald|r^A@4Archibald Kava^6?`095^*uv^(?N09^!k\^"DT^(.W^;!?6^!dw5^b+oDannal^)>*^#vF^>k@^!u|^&*}0^""<^(*k233^"/MCarga^!/+^!*z7^/-&2155^%*Zgarra^*/+nnal Ster^44j^%!B#label Training2$"t%I^h""^'4P^#JK^5%G5^!o'65^c%'vi^!&}^'#4^5B&^4|;^&5g^.9!2090^"5Duñalada]^)!?4^(!Uvid Trias^,#y^G't$"T#K^.!2^1a|^9W`2.37,64.37^9O+37,64.37,12^:mw1,64.39,12^:mw9,64.60,12^=T*5.38,12^9T*79,64.57,12^9T*13^!Sg8,12^9O+79,63.11^:!@1^!LH1.4^;#/1.75,61.96^:!@1.70,6^!'N^9!?1.34,62.44^"!@>>Abr^"A:|c#pCaj^"paequipamiento|^!9Sel suelo^(q+a^,p|la^"piMercancías extraviada^.h[2,^"+*^=z,94,57.33^9w=94,57.33^<w@8^!t;03^<w@25,55.7^:uT28.40,56^<vL27.68,57.1^;~m8.29^!{f^:!>28^!!q9.4^:!>28.80^#dc^8!<29.29,59.4^>~m7^!|[^#"5^(o"^+:z^(zu^)#j80,1,6^"`6^"uYNight Web Spider^@#V8^!!q8.2^7+#27.86,58.98^9!=28^!!q8.2^>!i2,59.0^;!i7^!'T0^<|W27.17,59.1^;"`7.30,57.9^:!>26^!)f6.42^9!=27.51^!)8^#&'^A%P cerc^%FUentra^"bTla cueva^-%,^@#v^%%*with nex^5O#26^#&W40,15^6!:26.31,59.60,30 >>Entra en la cuev^%H)^9#N6.31,59.6^7!;26.31,59.60^9hm25.61^!&T5,2^7!;25^#q|33^9!=24.18^!p.7^9!=23.23,59.91^9!=23.8^"-C6^9!=24^!-p9.54^"!=^(&AArañas n^*&5|r dentr^!c!^4%`2^"%D^4%8softcore^,%"^!%8WebH
.deathskip >> Die and respawn at the^!8YÁngel^#%dResurrec^!PO|r or run back to ^!Jiknell^&7kÁngel^#%dResurrec^!PO^#"bhardcore^,%"^!%8WebH^4!8^(K",^!G0Regresa a^)Q=^1=J^!?gScavenging^?!I^cln^#S3^)kn^!Cb^0>2^3QF^%=a^/P`^#)V^!?g^>!S^'Nc,^`N1^"J|^#M7^%>A^!!&^1>3^2Lk^&M0^!kb^/M!La Cruzada^"U3lat^'JM$#4LJ^'Qb639^'p*^%w(^!w-^>{L$"kz`.collec^"uy15,383,1^(d8/^!w-^Uv}^'Qb6395^.v&1^"p*
#requires^(&|^:E36^!B38.74^7@96^!B38.74,2^72636.46,69.49,2^72636.85,70.02^9!=37^!)U9.58^9!=38.05,69.7^:!>37^!iq9.22^9!=38.0^"!o7^9!=38.49,68.28^9!=38.72,67.07^9!=38.59^!`65^9!=38.65,65.07^9!=37.6^!)S36^9!=36.9^!M738^9!=3^!B,65.42^9!=36.8^!,T5^:!>37.45,67.9^;#a^""H8.1^#"j^(9mIniciados^'0H^!j&|c#eConversos^'0H|r^(K1o^,K%su^"JoBandas^'0H^%,:wNo mates ^"9hMeven Korgal|r todaví^&,;wIntenta evitar a lo^!JoeIniciados^'0H|r si puedes ya que tienen^#,+5843^"+}rmadu^"q%^&l* |c#w(reduce tu velocidad de ataque)|r^([t/^#Wb^(911^%?6Scarlet Initiate^"9"Scarlet Convert^")q^6!l69,61.67^%9n^"9hSamuel|r^"K1oja a Samuel^+&O|c#lResto^!QG^"!'^*176333,1,6395^&"F^!!& Fipp^%Y;^4>U^"DS^*>2Muere y reaparece^#Q4^==i^b=+^8DS31.17^!*28^=;q^6;.17^!*28
>>Haz clic^#CQ|c#pTumb^!#BMarla^!??^#Q/^("U6395^%P4^`2|Elreth^""k!^#0i^`2|^&!z^!-Nf^#~y^"!s^%7<^#=|63^6h\El último dese^!Ei^!#-^'pvNovice ^"!z^7#s^+sZ^4#q0^!NT6.05^&=B565^4=7Al servici^%EiOscur^!*M<< ^%7<^&v+ark Cl^)~~ << ^;9|1^!H46.02 << ^#!k^#'Yticky^(AtrletC$">?7^!=7^0=l^3Bz^&C=^4}}El mensajero roj^'Ej^1{_$"iB2^,<7^="f6.50,68.82^+.z^!2<^+32^,aF^"1elDocumen^#.7l^0By^,Y82^%-m^)2<^:*u^({!^s"3^5Lf^0'n^&(3^"qM^.(#Informa^!2M decisiv^:I2^Hn1^![462.99^7,[4.0^"Sm^:cP35.3^![Z55^9[Q36.83,5^!;D^8[P37.76,59.3^:\I3^![462.99^9[Q$)=Aa^E)Yxp 5+2350 ^#0fenemigos hasta alcanzar 2350+/2800xp^+,S>1.49$,<,@^K-[125 >>Farmea^#,t2125^+,_^6%-2^!++77^a:NCalv^"hM^#9(8 >>^/8vUn trat^!C:pícar^'?5Calvin Montague^ZKZsuci^!-"^AJn o corre a Rémo^ck\^"I`subzone 159 >>Via^!L\Rémo^::|60.59,51^d&\Zygan^!CZ^&?Z3^#z,^,?F^D>_Zygand^+jH^5!@1.15,52.59^O&Y|c#bTalk to|^!S?fMrs. W^!&Ss|r|c#b. Buy ^%fL41^"fBWeighted Throwing Ax^#e}from her|r (NOT TRANSLATED IN :esMX YET)^'S'29007,1,847^!Qm^#"OMrs. W^!&Ss^"dJStat 18,QUALITY,<7^"dJStat 18,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<2.9^+jH^7!@12,53.45^a(-Olive^!kv^0Ifb^!IN.^#I[tu arma si te da suficiente diner^#H/un^"_9641^!#_Estilete] (4 platas 01 cobre). Volverás más adelante si aún no^"_Bs suficiente^&"SOliver Dwor^)"%6^4"06^@!t3.3^E!I12,53.45^T%o^&'S^#%.Oliver^%#w^"le u^&_<641^!#_Estile^@s&2494^/)Q^*#pmoney <0.0401^}#e#optional^,/#Claws
+|c#wEquipa el^-*`Hacha arrojadiza pesada]
.use^")Y^)pO^#)W^})3#optional^,/#Claws
+|c#wEquipa^!04^/!3te]|r
.use 2494^)pO2494,1^v#e^;~f$"p.>32^""KGladius] (5^%,236^",(s^/,!tard^!+d^1+W^#,_$"#+B7^&!*^;~f$"6)p^.%p^>.K88^F.(536$"!#V^P,P^.%q^%)D88^+):88^m)*^'"fMag^88_97,52.4^d?4in|r^#<isegundo piso
.train 14^"YNpr^!,A^"yT12^!%*Bol^!pZFuego]^%!32136 >>Apr^!,A^"yT07^"/Kxplo^"?;de Fuego]^(Cbin Firesong^E)Z1.8^">63^bbzusti^!uU^"!13127 >>Apr^!,A^!1t269^!%*Parar]^'ehusti^!AqMon^)&{^"p2^@>\7^!>60^bibMari^!(@^8!E757^#!(^!,A|T136189^"%*olpe siniestro]^';qarion Call^3#UWarlock^7#956,52.6^bhzGina Lang^3"(>>|c#b^#.(^&+63738^"!Jrimorio Pac^"Insangr^):Da^&-T^#il^&|L21,1,40^!4~^&2`^5kwGina Lang^%!n63^!7/^(&clock^7#959,52.3^PD/^+"<Rupert^'%?6^"tu^+!\9^"'9Descarg^!'flas Sombras^&'Z1454^/!b26^!!JTransfu^&-#vi^!=B^##T^"!v Boch^)'s2$#(#5^"#S^"!v Boch^:Lh1.71^!)n^\sm^"~ZfTabernera Renee^(KN8^3K@^2Ojhome^!mqstablec^!83Piedr^!!>hoga^!&<^"Ln^'wH/^&2D^##qInnkeeper^""?
.bindlocation 2119^'!+/^%2D^%&|^"!'^85C^!&L19,6^6Z661^!dH2.31,6^6Z661.5^!5(1^b&FBeryl|r arriba^&"7565^5|NAl servici^!!kla Oscuridad^&W%56^!g<^0t-Las ^!%Da^%vqOscuridad^&3D05^"{s^)3492^".8San^#Pwinferior Rango 2^'(%2^03q98^"%6Palab^"!@poder: enterez^(-DDark Cleric ^!%%^)"H^!>~^&!`^(0/$%c'+^T!Y^(-DDark Cleric ^!%%^)!c^(0/$&C'+^C,)$%f&O^5&{^,&O^1gB^;@272,8^:%N8,5^!u*8 >>Sa^%gkPosada^C'I59.18,46.49,^!#9^"lqhaci^"9SKe^!G1isOnQues^"#=^."Csticky
#label Kel1^4!S59.18,46.49
.cast^&(T|c#wLanza^%M%^;(=k 2^!ABwe^%P/Ke^!G1isOnQues^"#=^."Csticky
#requires Kel1^G"459.18,46.49
.cast^&-P|c#wLanza^%M%^@-: |c#we^%P/Kel|^D7859.18,46.49
>>Sana y luego fortific^*'-^%#E^!#w^(U}Deathguard Ke^B)@hs >> Usa^+>HH^!>9^![`ir^(tu^.=W,1^&t!^!ud15^'b%$#=-<^!*4^0*s^_)z^%Bs^+#FUCHome^)Bw^+#FPorttoSilvermoon << !^>Hv80,65.06,20,0
.^!z}Undercity^%"V^!|LEntrañas
.^&&4Eversong Woods^B!d^#%#Undercity,66.11,26.81,20^&%&Undercity,66.07,37.02,20^&%&Undercity,67.74,37.96,20 >>Take the elevator down into the Undercity^<u;^.!c^",T^"!A^#%#Undercity,67.74,37.9^\F8|c#fNorma^!~+^ED`En^&&g^.Ik^"!V^,,D149^*cZ^@(*^P%U^*%g^2#oback up^@#?^%"l^-'s^/"\5.87,1.48,15,0^0'b^("T5.82,5.44,15,0^0'b^("T2.76,11.02,12,0^0'b^'"T54.67,11.25^#'+^('lC^#&{Tom^!m=Orbe de traslado^#3+la Ciudad de Lunargenta^;&`^76>^,"1,62.89,31.20^)&O^,"1,75.63,58.34^)&O^,"1,73.22,59.9^*+Z^+!4,56.43,49.91^#"8^+!4^'9~^(!I^)%G^'"1FP^#"U^+!4,54.37,50.7^ccnnochec^"pFfp^)"2^(@@la rut^!(/vuel^%!b^3!T^#'qSkymistress Gloaming
.is^!6sAvailable 846^"qj^#"U^+!4,50.34,50.7^bfuJael^!cM^#Bf847^"[s^0BS Cicatriz Muer^("jRanger Jael^#&+^2"*46.68,49.10,4^'?ca Falconwing Square^5"G]=])
