-- Tempo Suite · guía de subida de nivel. Licencia: Guides/Content/LICENSE.txt
local _, TS = ...
if TS.Guide.lang ~= "es" then return end
TS.Guide:Add([=[

#tbc
#group TBC Guía de Supervivencia (H)
<< Horde
#name 1-6 Claros de Tirisfal
#version 7
#subgroup TBC Survival Guide 1-30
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
.train 1459^!!apr^!+!|T135932^!+lIntelecto Arcano]^&#`Isabell^"=Y^)&Y^B-I0.81^"&e^a"\Kayla^*+1^.+"^##\Kayla Smithe^(/-^*.~^<'*^!#'3^b2oMaximillion^'%S3^!DT^*%@817^#%0molar^'#wMaximillio^'0;!^#!C !^I*'^>+:^i.\$"),E^A*T!^#!C !^!'#$#K)S^#<`^1K?^D;74^";q^b.9Archibald^<8|^#!GArchibald Kava^5*Mrior^%,E^@<:68,65.5^b.9Dannal^'(w6673^,(i2333^!(SGrito de batalla^'(FDannal Ster^.80^).p^%7d#loo^6I>1.82,61.4^8J:1.11,60.71,3^8-P2.07,60.17,3^8-P2.26,59.21,3^8-P3.28,59.53,3^8-P3.66,60.76,3^8-P3^!4D1.81,3^8-P4.21,63.05,3^8-P3.01,63.01,3^8-P^(!E3^"7N^&E>Esquel^!D'^!Cbóse^/Dh^!D!obtener sus |c#lCalaveras^"Ccóse^!S|.^%'w^!;Q,1^"C+Rattlecage Skelet^(.6^&"&^4UP^&E>^!ZVs descerebrado^'Ju^!ZVs espantos^@J_25^dJ6^"!pMindless^#ZW^"!pWretched^#ZW^)Hp025^E6;2.23^!*k9^9W5$"oFg^)DQ5^8DC.isOnQues^"AI^E6;^F9l^%Fd^hIl^&8F^#G`^386^/G@^5Du^@(k.cast 688 ^!##wLanz^%"u6218^#:evocar diablillo]^#aT^"1P^%bn^//*^/J9^;.q72,63.9^:.H72,63.9^:Y>30.69,63.8^:Y>30.90,62.2^>Yi3,61^%`C^84N^!1{41^:!A1.80^!1z3^:!A2.85^!1&^"_f^7+A90,63.5^"`}^71B4^"1'^"`A^71B75,62.8^"`A^71B5^!1'8^"_f^71B55,64.57^:!A3^!+(4.9^"`A^)0K^M.?^(/D364^%/5+^.,T^&/B364,2^",D+^-,>^)G9^,i7^2i"2$"#4D33$"@3;33^*!.^,i7$#b1a^'`_^?DH^44i364^%%6<0.0050
.itemcoun^"!'<1^'4K^2('^)Ep2$#b#f^&4{^?DH^44i364^*%650
.itemcoun^"!'<^"7u^j\c^"eM^%NL^/OG !^#'&^h!m,^*NQ^#eN^*Tf^ue?,^*NQ e^,Z9^&[[^h!m,^*NQ^#eNDuesten^*n2^'Pw^!P7^08z^-O}^%NB095^3N8Un pergamino simple^)J3^&NC09^4N9^*!fco^!p?ad^!igRogu^'jC3097^3!7^+!facralizad^!ig^%"i^'!B^!pQ^/!3^*!fglífic^!ig^*jF309^"b&^.!2^*!fcorrupt^+ig^%!B901^3!7Sacudir e^&Hm^&)g+^3TI^iZ_^LUJ^#)e+^,T,^@Tw^#"`09^!b&^0"O^?%g^=d}^+o6^#"#^(,W^+o6^#"#^%+8^'&7^'!C^&wW^,!0^<&L^=iI^'&7^'!C^!'Q^0!4^A':^%"%Dark Cleric ^#)}^)'!^9T%6.02^('!$%,7b^?7N^#K#^7JB2^![Q66.6^7#I2^![Q66.6^:I*29.4^!aG7^:H\29.60,64.0^:FE29.67,63.39^<H[09,61.5^;Gg0.97,59^?H561,58^=D[^!\'57.7^;FE^!F{58.35^:DW4.32,56.79^.D/Carroñeros jóvene^'ATC^(!>pulg^1G2^2`'Garr^#F`^&!>^!)+^&!HMurciumbrí^(GJMurciumbríos sarn^1G2^2`'Al^"F`Murciumbrío^%)+wIntenta evitar^!!'Murciumbríos sarn^"G2 si puedes debido ^"Fvson mucho más difícile^!F_matar^!Fulo^!_teMurciumbríos|^#(2^%Hl76^&I-Young Scavenge^#E}+Ragged Scavenge^*I<76^&HbDuskbat^%I+angy Duskba^"+($&se/^)'S901^=iI
#optional$&K&w.xp 3+940 ^#!Denemig^&Q'alcanzar 940+/1400x^)s#/^#E>^"!c8^?!Z8^*!5!^#!( !^#E>^FVw^T;#5$#5:D^"/fNO dejes^"Wsu dinero baje de 1^#Wd de plat^(Hh^.:t^LMa^(z*^)=P901^.Sd2^"Wy^zSI^'Bb^#Hg^0BM$"AHJ^%B`^"F{^4M'^'F[^#G&63^5LSEl último dese^!}mMarl^'!C^NFH^%&M^EAN^a%A^&Tu
.train 58^"Oypr^!(|tus hechizo^"=Wlase^&"z^0H4^)ag21$"7";^&Tu
.train 2052^!#Lpr^!(||T135929^!*bSanac^!#;infe^!-SRango 2]
.train 58^"Oypr^!(|^"qV07^!*bPalabr^!)Olas Sombras: dolor]^&"z^0H4^)ag2$"7";^&Tu
.^"#Z1243^/%78^.#<poder: entereza$"1#_1$"I&k$"(#S^'&k^FQN^a!p^*f<^&'v7^.+/6118^!#1C^!YP^!*l^'"j^(Wb^*8e^?VD^a!e^'d{^&'v1^"[0^)'d846^!#1Descarg^!#&Escarch^!'3^""f^%W>^"3m^D1j^Z!del^!!&Guardi^##& Muerte Saltain^!2{el^!!&Ejecutor Arr^"#U^'_'^"+/^.04Hurgar en Camposanto^:LA65.62^(\0eathguard^%"B^'!{^!@!^1!ioya Nocturácnida^67q2.1^!#N0^'W'+Ex^)",^&',^!?>/^&h;^5>!42,65.6^b&VArchibald|r^A:{Archibald Kava^6:F095^*h?^(:809^!_(^"?>^()@^"h8^5>!6^!U@5^b&VDannal^)8o^#nn^>dh^!nC^&+d0^"'K^(+P233^"06Carga^!/o^!+a7^/-j2155^%+Agarra^*/onnal Ster^45O^%"E^#zpTraining^8zc^}"#^#nn^>dh^!nC^%+d7^/-j2155^%+Agarra^*/onnal Ster^4/N^#E=^5"<5^!bT65^c!yvi^!+7^'#n^5C9^4u2^&6|^.:52090^"6Yuñalada]^)"I4^("bvid Trias^,"<^G&8^k!ovi^!+7^'#n^5C9^4u2^("bvid Trias^@YH2.37,64.37^9JG37,64.37,12^:aw1,64.39,12^:aw9,64.60^:!H^"Tn5.38^:!H3.7^!!(5^;!u3.13^!Tj8^<!H79,63.11^:!H1^!GQ1.4^;!I1.75,61.96^:!H1.70,6^!%_^9!G1.34,62.44^"!H>>Abr^"<C|c#pCaj^"dJequipamiento|^!4lel suelo^(dta^,dgla^"dSMercancías extraviada^.ZF2,^")7^=ku94,57.33^9j*^&!E^;p(8^!m#03^<p)25,55.7^:n<28.40,56^<o527.68,57.1^;pQ8.29^!mJ^:o328.25,59.4^:o328.80^#_P^;p(29,59.4^>pQ7^!nA3^.lz^+9G^(lZ^)"#80,1,6^"Y;^"h?Night Web Spider^@!n8.2^!mK2^7)927.86,58.9^;wy^(!D^<&y2,59.0^;&{7^!+g0^<u927.1^!uh1^;wy7.30,57.9^;&{6^!'z6.42^<&M51^!'J^##9^A"f cerc^%Afentra^"[Ula cueva^-">^@",^%"<with nex^5J%26^##l40,15^6!:26.31^!ug0,30 >>Entra en^'"s^?(a^(!9^C!S^7!T5^!|69.55,2^8%&5^#lg33,2^8%&4.18^!jw7,2^8%&3.23,59.91,2^8%&3.8^"+U6,2^8%&4^!,&9.54,2^,#WArañas n^*#F|r dentr^!\!^4"q^#tT^A"I^#toing^70V^%F-,^!EWRegresa a^)FS^#'i^!=j^I!l^cgm^#M?^)fm^!Ae^0<5^3LS^%;d^/Kl^#'i^!=j^!"5WebH^78:^%Jc,^`NE^"I!^#M"^%<D^"KM^0<5^2K5^&KV^!fa^/KGLa Cruzada^"O2lat^'HP$#4JM^'O?639^'jb^%p`^!pe^>u)$"kt9.collec^"oP15,383,1^(\p/^!pe^UpU^'O?6395^.o\1^"jb
#requires^(&|^:B~6^!?~8.74^7>'6^!?~8.74,2^70#36.46,69.49,2^70#36.85,70.02^9!=37^!)U9.58^9!=38.05,69.7^:!>37^!dJ9.22^9!=38.0^"!o7^9!=38.49,68.28^9!=38.72,67.07^9!=38.59^!`(5^9!=38.6^!{e07^9!=37.6^!)S36^9!=36.9^!Jt38^9!=3^!?v65.42^9!=36.8^!,T5^:!>37.45,67.9^;#a^""H8.1^#"j^(7YIniciados^'0H^%|PeConversos^'0H|r^(H|o^,Hnsu^"H[Bandas^'0H^%,:wNo mates ^"7SMeven Korgal|r todaví^&,;wIntenta evitar a lo^!H[eIniciados^'0H|r si puedes ya que tienen^#,+5843^"+}rmadu^"k[^&fb |c#w(reduce tu velocidad de ataque)^"~h^#/t/^#U?^(6|1^%=#Scarlet Initiate^"6lScarlet Convert^:fD6.69,61.67^%7Z^"7SSamuel|r^"H|oja a Samuel^+&O|c#lRest^"|h^"!'^*176333,1,6395^&"F^!!& Fipp^%Uy^EBM31.17^!*28^=;d^6;.17^!*28
>>Haz clic^#A?|c#pTumb^!#BMarla^!=-^#Nz^("U6395^%N!^`2|E^!~~^""k!^#0i^`2|E^!~~^%'"^'s,^)t@^#7H63^6_hEl último dese^!=%Marl^'6;+Novice ^""(^7%{^+qm^4%z0^!Kd6.05^&<e565^4<WAl servici^%BwOscur^!)p^)!j^%o3^/y"^I{6^(!k^"&|sticky^(A7rletC$">>W^!<W^0!L^3<?^&<c^4p,El mensajero roj^'?1^0<!$"jAY^,;_^=#s6.50,68.82^+.A^!1d^+2W^,\Z^"1.lDocumen^#-_l^0",^,UJ2^%-6^)1d^!!&^?#j^t#@^5Eb^0!N^&!s^"n"^.(ZInformac^!!Bdecisiv^:H'^;A<^!Vs62.99^7-64.0^"OL^:`335.3^!W;55^9W436.83,5^!:9^8W337.76,59.3^:Y,3^!Vs62.99^9W4$)=@S^E)Yxp 5+2350 ^#0Venemigos hasta alcanzar 2350+/2800xp^:/08.2^!++77^a.dCalv^"W}^#-:8 >>^/-,Un trat^!7Lpícar^'3GCalvin Montague^7>+subzone 159 >>Via^!?-Rémo^:/160.59,51.77^a.dZygan^*ws^!-2^0-d^D,v^"!w^+Zu^5#&1.15,52.59^O"_|c#bTalk ^!v~|c#fMrs. W^!"Ws|r|c#b. Buy ^%Uz41^"UnWeighted Throwing Ax^#UHfrom her|r (NOT TRANSLATED IN :esMX YET)^'DO29007,1,847^!D:^#!1Mrs. W^!"Ws^"SwStat 18,QUALITY,<7^"SwStat 18,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<2.9^+Zu^7#&12,53.45^a"_Olive^!U3^07gb^!7O.^#7\tu arma si te da suficiente diner^#<?un^"Me641^!&AEstilete] (4 platas 01 cobre). Volverás más adelante si aún no^"Mns^(!2^&%8^"!q Dwor^)#f6^4#q6^@#V3.3$"(#/|c#b^&"#^#&o^%!q^"&W^"_2 u^&Mh641^!&AEstile^@\Z2494^/%A^"!q Dwor
.money <0.0401^)#f6^4#q6^@#V^/%a#optional^,0lClaws
+|c#wEquipa el^-,IHacha arrojadiza pesada]
.use^"+D^)c'^#+C^}*}#optional^,0lClaws
+|c#wEquipa el^4#!|r
.use^!"C^)c'^""B^i!m^)%a^;hq$"p)b32^"%eGladius] (5^%.H36^".>s^/.8tard^!-|^1-p^#!6$"#-Z7$"*#@^P+E32^"%eGladius^@*[88^F*4536^k%47^.#@^P.b^.#0^%+S88^++H88^m+8^'!3Mag^8:m97,52.4^d?Jin|^!{Hel segundo piso
.train 14^"L/pr^!(Z^"dV12^!#,Bol^!_BFuego]
.train 2136 >>Apr^!(Z^"dV07^"+fxplo^";Sde Fuego]^(>&in Firesong^.!2^6:k8^":M3^bMbusti^!gw^"#23127^,#(2269^!"pParar^'"UAustil^!bNon^))Q^"e8^@A67^!!m0^b\hMari^!*y^8#~757^-#_6189^"'aolpe siniestr^("VMarion Call^))Q^"e8^(y:^7"-56,52.6^bU#Gina Lang^3%#^)zI^''o3738^"'arimorio Pac^"DOsangr^)6~a^&0.^#\q^&mm21,1,40^!7T^&57^5`}^&"+^%%E63^!9e^G#E9,52.3^PFe^+"9Rupert^''v6^"h{^+%59^")oDescarg^!*=las Sombras^&*31454^/%926^!!ITransfu^&)dvi^!:'^##iRupert Boch^)#T2^H#F9,52.3^PFe^+"9Rupert^''v6^"h{^+%5^?%-^/#(^9OD1.71^!,K^\gz^"qgfTabernera Renee^(N/8^3M~^2POhome^!b~stable^"w?Pied^"wZhoga^!(z^"OK^0lOInnkeeper Renee
.bindlocation 2119^,kT^>l(61.9^!"619,6^6T861^!_J2.31,6^6T861.5^!1m1^b"0Beryl|r arriba^&&#^%t0^0%s^8sq^)t90^3hGLas ^!(1a^%k-^&s_^&6105^"o.^)5~92^"1%San^#Tcinferior Rango 2^'*m2^06\98^"("Palab^"%-poder: enterez^(*0^)s>Beryl^&6105^!j`^#*j243^(,w$#"#'Be$"Y'p^}%I$#4#8$#;'p^C,)$%f&O^5&{^,&O^1g2^;@!72,8^:%N8,5^!s28 >>Sa^!@Gla Posada^C'O59.18,46.49,^!#?^"lghaci^"9HKe^!G'isOnQues^"#C^."Isticky
#label Kel1^4!Z59.18,46.49
.cast^&([|c#wLanza^%Lw^;(Ck 2^!A8we^%P%Ke^!G'isOnQues^"#C^."Isticky
#requires Kel1^G":59.18,46.49
.cast^&-W|c#wLanza^%Lw^@-@ |c#we^%P%Kel|r^C'O59.18,46.49
>>Sana y luego fortific^*'-^%#E^!#w^(UkDeathguard Ke^B)@hs >> Usa^+>8H^!>)^![Lir^'sU^/=O,1^&smskip 15^'ap$#=-<^!*4^0*s^Y)z$";)0^7"?Undercity,65.87,1.48,1^!~W^!!_Undercity,65.82,5.44,1^!~W^!!_Undercity,62.76,11.02,12^&!cUndercity,54.67,11.25
.^!{KSilvermoon City >> Tom^!gwOrbe de traslado^#-ula Ciudad de Lunargent^"!'^7"?Silvermoon City,62.89,31.20,20^&!cSilvermoon City,75.63,58.34,20^&!cSilvermoon City,73.22,59.91,20^&!cEversong Woods,56.43,49.91
.^!{KEversong Woods^'!9Lunargent^"!'^%-9SilvermoonFP^#!aEversong Woods,54.37,50.7^bUJGloaming|r
.fp^)#Z^(;Yla rut^!-zvuel^%&5^2&*^%*-Skymistress Gloaming
.is^!2.Available 846^"lq^4"+0.34^!!k^ba}Jael^!U'^#7L847^"NH^07< Cicatriz Muert^'TKRanger Jael^#"E^2"*46.68,49.10,4^'4Ia Falcon^!}NSquare
.is^!2.Available 8463
]=])
