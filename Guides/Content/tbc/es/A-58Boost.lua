-- Tempo Suite · guía de subida de nivel. Licencia: Guides/Content/LICENSE.txt
local _, TS = ...
if TS.Guide.lang ~= "es" then return end
TS.Guide:Add([=[

#tbc
#wotlk
#version 7
#group Guía TBC (A)
<< Alliance
#name Personaje Mejorado 58-60
#subgroup Alianza Mejorado 58-60
#subweight -1
#title Boosted Character 58-60 (NOT TRANSLATED IN :esMX YET)
#next 59-61 Península del Fuego Infernal
]=], [=[
step
+As soon as you log in for the first time, finish the little tutorial section in front of your class trainer to get access to all of the boosted gear (NOT TRANSLATED IN :esMX YET)
.use 185964
.use 186051
.use 186052
.use 186053
.use 186054
.use 186055
.use 186056
.use 186057
.isQuestAvailable 64035 << Alliance
.isQuestAvailable 64052 << Horde !Druid
.isQuestAvailable 64053 << Horde Druid
step
.isOnQuest 64038
.goto Stormwind City,66.277,62.137
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |c#fDungar Tragolargo|r
.complet^"#n8,1
.fly Morgan's Vigil >> Vuela a la Vigilia de Morgan
.target ^#!=Longdrink^#"c^!"GBurning Steppes,85.820,68.948^a"&Helendis Rivacuern^!!-accept 4182 >> Acepta la misión La amenaza de los dragonantes
.target Helendis Riverhorn^""c#loop^#"IBurning Steppes,81.8,27.8,0^#"IBurning Steppes,91.4,32.6,0^#"IBurning Steppes,89.8,54.6,0^#"IBurning Steppes,90.6,43.6,0^#"IBurning Steppes,81.8,27.8,70,0^#"IBurning Steppes,91^%"V^8!>^'"5^9!>^&!m^!!>>>Mata |c#eEstirpes negras|r, |c#eDragauros negros|r, |c#eVermintes negros|r y a u^!%geDraco negr^+("4182,1
.mob +Black Broodling^('}4182,2
.mob +Black D^!#mspawn^('}4182,4
.mob +Black Wyrmkin^('}4182,3
.mob +Black Drak^!*N^%)L4182$"F&tt^!!2^&%@Entreg^I%2^'+e3^4+Wos verdaderos maestro^?+#^%0?TurnedI^"!a
#^%#iwith next^5#/4.333,68.32^b"gBorgus Brazorreci^!!kfly Redridge^)-pMontañas Crestagrana^&+"Borgus Stoutarm^&/u^!#>TurnedI^"!a^##/Redridge Mountains,29.98,44.45^["fel^!"'Magistrado Solomon^+!j3^5!Yos v^1'H^''s4^T'g^%!bte^%!U^!#3 << Mag^-*;4
.cast 3561 >>|c#wLanza|r |T135763:0|t[Teletransporte a: Ventormenta]^!77spell 3561
.zoneskip^,5J^!#3 << !Mag^'6c^D#%30.590,59.410^a%}Ariena Tempespluma^%%%^'5I^(#oVentorment^'#LAriena^"5Jfeather
.zoneskip^1"m1^S&w^,;i47.87,31.31,^'6G^,;i47.87,31.31,6 >>Viaja hacia^%)+Agente Real Bathrilor|r e^!),piso de arriba^?*O^,;i78.213,17.98^\#b^#)*Alto señor Bolvar Fordragó^,(m^!'|^T(V5^U.(ighlord Bolvar For^".@^?*O^,;i78.102,17.75^b#bLady Katrana Prestor^-8u5,1
.skipgossip^&"nLady Katrana Prestor$"w'"^!#A^T#}6^w#@^E(l^!B-^!B'2^a!e^2G-^T7e^.F!^9/A$"m6y^!#<^Q#w22^U:M^43g^7">$"@1J^,?U^((-Las Estepas Ardie^*J4^;6,^,?U^?'.^0?U744,69.01^g&Friscal Maxwell^)%G^##Y^I%4^&#%rshal Maxwell^<"g$"=?USouthshore >>^%(*Costasur^<=f^!#+Hillsbrad Foothills,51.170,58.92^\U[^#%\Tabernero Anders^"+ahom^!.CEstablece tu Piedr^!GZhoga^!9v^.!HInnkeeper Anderson
.bindloca^!Zw27^#;j^0#?^a/Karla Harris|r^##-Hillsbrad Foothills,49.338,52.272^"!gChill^"/eamp^'!Tl Campamento del Orvallo^'-~arla Harris^('AWestern Plagueland^%'(^!#+Western Plaguelands,42.909,84.494^b/.nacoreta Truuen|r
^"EdOmite este paso si él no está aquí^(Y%947^5G#a marca^!"6Iluminad^'"+Anchorite Truue^%;}^9!G702,84.031^d'HComandante Ashlam Puñova^!?o^&0o509^4WsDespejar el camin^'"+Commander Ashlam Valorfist^A!N67,83.546^d'HOficial Argenta Purocoraz^#>0^%#9401^3#.Co^%"}de El Alba Arg^#He^"1S5401^41HCo^%"}de El Alba Arg^,Hegent Officer Purehear^#";^++ZADC^#L317670 >> |c#wEquipa l^%Kz3440^!KlCo^%"}de El Alba Arg^!KJ |c#wpara empezar a recolectar^#Ky3447^!Kl^",Os^!Toa^!"'^#KG 12846^>":3.41^!(G83^b(@Nathaniel Dumah^)#=90^47&Una P^!-:en la Cruzad^'&6^,!V^<6`^5)124,85.06^\+I^!5;ibilfaz Plumasilb^&:VEa^."a^)@[Tier^(#/^!-:del^!:/^'4Yibilfaz F^"9bwhistle^(/6Ea^:/)Ea^/"a79.405,63.983^e+Hustodio Al^!-K^&!C28^4'QEspíritus inquiet^(=7602^4!VZaeldar^!/gMarg^+24Caretaker^!!l^&WtHunter
#sticky
.tame 860^!0*|c#wI^#uwpet has no abilities other than^#*;227^"+%Growl]|c#w, ditch^"uvpet and tame a level 58^!guMurciélago|r on^"uvway to^#"|wood^&3ACompr^%+04526^!*0Dried King Bolete^(*\ali^!Uar a tu nueva mascot^!%acollect 8948,2^%T!^4#&5,64.0^#'Asticky
.abandon 5211 >>Abandona^!=-defensore^!%/Villa Darrow, si tienes est^&!H^/l8^1#&41.2,25.2^&[+^1!542.1,38.2^&[+^1!532.0,35^(qs^1!533.8,25^(qs^1!529.9,23.1^&[+^1!526.5,37.5^&[+^1!520.4,20^(qs^1!531.4,29^(pc^1!541.2,25.2^)oH^1!542.1,38.2^)oH^1!532.0,35^+p=^1!533.8,25^+p=^1!529.9,23.1^)oH^1!526.^#%_^=!C^&%7^=">^&#l^#utAbr^"of|c#pMontículos grand^"(ktermitas|r por todo el Bosque^)6!.^!;mójalos ^!*Dobtener las |c#lTermit^%1.s^114^*ZS5903^%cz#label E^!}&^6!=14.448,33.74^bMFEga^)Om^%.W^08\^3.<^#-EEga^%=ph^!1@Us^!*5^-DH^!*Dir^)FZ^!0sb^"0l comida/agua si ^!{}cesario|r^!lcWarrior !Rogue^"0tb^"0l comida si ^!{}cesario|r << Warrior/Rogue
.cooldown item,6948,>^!{E^:F~^.Ic^%#u$'lI58.91,80.84^)/K^1!650.01,76.90
>>Mata^!9Q^!Inllejad^!6oesqueléticos|r y^!9QNecrófagos esclavizante^!'!^'-109^!(Pmob +Skeletal Flaye^*-4092,2
.mob +Slavering Ghou^#WV^8!<9.2,78.^\Hd^#Yjlene Ru^#d7^%"qfMarlene Ru^#d7|r también pued^!"dar^%ov^&<d14^4J*La pequeña Pamel^'A\Marlene Redpat^#AB^8!<$"5KL^%2M^#Q*^02>^1Pl^&Ca1^5u/as calde^,K%^)Q47^3#CTodas^!4Katalaya^'1t^_PM7^!"550^\".l^!(;fSuma sacerdotisa MacDonn^+bT521^6ntas calde^,K%^(Cc1^4n4Objetivo:^!--^!wy^"1Mmácu^("zHigh Priestess MacDonn^&aV^<J_8^}PK^%#7^#O@^0#(^6O'^'OH^40?^SO'^8!@0.116,71.561,-1^9!A0.038,71.713,-1^&Q%^"#.|c#wUs^(SA5432^!EuAntorch^!7Zaviso^"E\junto ^!">entrad^!7Zla Torr^,:D097^%5+^7!@37.015,57.1^!o~^!.Na^!(YeS^"vM^""c^#"l Garravil|r^)A*^-@z^!@gLlav^%A7^#!(^!5t^3(|^%19^2!6 Garravil|r^"KQ^!0maparecer cuando te acerques^!"F|r^!AtC^"!'^))Z^+"-216,1
.unitscan Cauldron L^!{Yilemaw^@!v194,56.860
>>Haz clic^#%b|c#pC^"!'^))Z^+*3^5uf^?))^')J^4,`Regres^999^?+j326,66.105^<*c2.422,66.222$"9*42^>!N4.217,63.319^<*c4.247,63.13^"*d$"4*/3^*F%^!bS^7!G6.681,71.135^<*c6.55^!*<156$"9*44^7e#subzone 31^"9:Viaj^_)I$"=;y^!)j^0*N^19!^%)u53^4enScholomanc^'bU^=8b^%Y!#optional^/~o5097
.d^!|Vy^'"5Destruy^!!=^<!{^@).665,83.77^\4F^#=_Alquimista Arbingt^!~v^"I|No aceptes la siguiente^&%'todaví^*14^#%7^0%j^*#{^'%?7 >>^0?aroz^!Fo^(G1^'Hklchemist Arbingto^Aw"$"<>J^5%o^?/~^(0C9^=<ELla^"'j Dal^!~"^a;h53.733,64.662^bKOulgris Río Hondo^!'yL^"_6^*M4congelad^!M>|c#wlanz^&j`5848^#vFngelac^!"+apresurada^!jE. Esta h^!jsdad aturde dur^!,N5 segundos. Evita atraer múltiples enemigo^"9D vez^(Oe498^7OTnaturaleza^'J9sufr^'+*Mulgris Deepriver^/fe^1!5^!KZ58.4^;N61.6,47^(c/^1!543.0,4^)ej^1!543.4,57^(iN^1!5^'"<^=U1^&!p^<U1^'!G^<U143.4,57^+el^1!546.6,40.^#U3^(TaLobos malsanos^*&mLobos malsan^&&Hcomparten punt^!m8^!?Zi^"&!^!*Z^#&gRond^#TIcarroñeros|r. Posiblem^!-P^!_Fites matar^&d5forzar qu^&e2eLobos malsan^!&H^!?Yzc^"au^&4k4984^*>gDiseased Wolf^>+j7.796,50.67^!12c#wEntra e^!8NGraner^"/G^-.h^!%,^)Cd^"8LpDiari^!.cla s^!E~a^#._|r e^!8Nsue^)/<058^4zkl diari^!.cla s^!E~ita^'._^%8#58^5gYl diari^!.cla s^!E~ita^%._^?!L86,49.88,2^'oo^4\I48,51.56,2^'oo^4!A39,51.77,2^'oo^5%l4^!'K1,2^'oo^4!A86,49.88^+GQlE^!2/e^!.dambulante^LG%letrin^!;a^('j^!(5^:!o patrul^!hcreded^!L6^'('y^!Q)as^"Lc^0'u^&|M12738,1,5060^*)(W^!=%ing ^"bd^%%H^1@f^9#o109,49.654^3J#Letri^!`F^"lnnvocar^%MfGranjero^''k^(&2^!5F^1&!ncierr^??}8.115^!""14^,MmGranjero^&'4^F!Nl arm^%%e^&'j^&|M12739,1,5060^%bmFarmer^G+J353^!%=26^3-_A^#!Qcerrado|^%f+^#-(piso supe^!s!^%S0sa^(#H60^a#;6^!H/52.427^ATjMolevolu^!06^UT6^2-q^6S;Molevolu^%1'^QQn^-Q*9^8PuMalviniou^#mi^#I1^"!G^%!L^<%k7^!%G009^UVv^5*5^9A%^&AF2^!&5^vUH8.348,31.99^4'8Cajón^!#3As^!&tero Crestanor^#-:^!y`l^!*b^#*}Barri^!q5^)~ty luego h^/++Barri^!q5^)~tdespués
.skipgossip^)b2^!<b^Pa~638^4A<^5!_^=FF1.923,28.0^cEyKirsta Sombraprofund^!''^%!B0^5gJNegocios inconclus^(J:Kirsta^!B!shado^>`O50.85,40.68,6^>?U97,44.47,6^<>01.23^!6J4,6^>w=85,40.6^&4w|c#eMédicos Escarlata|r,^!+<Caz^#<GEscarlata|r,^!+<M^!DfEscarlata^&vBCaballeros Esca^#!>^#/u^1"&^!/I^%!6^0!e ^;Bp^&/w^/!H|c#w^2!6^%!>^;Bp^*.k600^!@y^"|1carlet Medic^(.i6004^'|5carlet Hunt^*|F6004,3^%|3carl^!y5ge^(.i6004,4^%|3carlet Knigh^>t)$",'7^#(y^%%~^0(h^3%b^&,.2^4_M^3!7^W+N6.38,34.11,5^<)e7.83,36.1^&IZ^!!D^!&tontero Radley^,%v23^%%dHuntsman Radley^6=w^+7AHidalgo Durge^-%w23,2
*|c#wHay un^%O* élit^!6Enivel 63^!G[^,5J^"-ntorre, si es^"|zso, simp^%H(^!&2aciencia y espera a^!G[^"0keHidalgo Durgen|r baj^!b{^(4Zvalier Durge^%9lisOn^!\D 9474^9&G5.192,23.511
>>Abr^%!upArca sagrada^"Jzlo al^"8<^%"[^(<ea^2<VMar^!5@l Ilumin^!>j^(#Q9474^%w1^JCg54.520,23.81^,Fi^/#f^"EUP^!"n^!!wsté^&E0ndo subiendo y baj^!;0po^!6(^!"W^1#T^=!O$"N)~^"-`^P.7^!il^g-W^KI[5.7,18.8^'n619^!=v^#n# Veg^"&DAmpa^@Cb5.7,18.8
>>Asciende^%#<^!nj de Veg^"&DAmparo^)#vs correr directo hasta^%DYy saltar abajo o abrirte paso limpi^!#@la^!#O^!!0^#KJ^"_-^#C&umo Protector Lorik|^"TGes un É^!)|fuert^"#jmerodea^!#<Veg^"&DAmpar^+&66025^*FA^#hA^*!{$"W)Q^!'7^F'n^#p+C^%!)6025^Q&g^tu,$"3k1^=hG^'J_^"In^`oh22^=o"El Tor^!#4^&4#^+%A^<3n42.909,84.49^\u_^!twnacoreta Truu^"6C^#&#947^5:4La m^/2?^'qunchorite Truu^?/T43.418,84.83^\u_|c#fNathaniel Dumah^)&(^#Ew^IFO^##E^,!t^1+*CountingTime^)G2Verdug^-z>^&F9Acólit^-z>^+Uj^#id^%8hsu^!iLl^1zB^+Sk537^%=K^"_zal Executioner^"=I^"_zal Acolyte^=#.39.456,66.760^a"ZCromi^&Wj^(pk71^7L-cuest^!!?de tiemp^'#HChromie^@1Q172,62.559^@cj858,62.040^@jh324,62.610^@jh10,63.92,2^<N.8.0^!#g^'=G|c#eParás^!&ltemporale^!%{use 12627 ^"5LUsa el^#z;4229^!z0Despl^"KI temporal]^!JT^!?4s si^&&Jhace^"5#^&o4. Si^!lvilo no emite un pulso azul, no podrán^'Al^!oM^!JUeParás^!&ltemporale^"q7|c#wM^'y,|c#eParás^!&ltemporales|r^"Asn^'Alal mismo^#"1, y un^!wq^!4funo muere, otro^-Asinstantáne^!-\e. T^&~,egui^!#3lanzan^!fc|T136091^!%KRalentizar^"%2sobre ti, redu^!<vo sever^"!* tu velocidad de movimi^!3Py^!Outaque^&"`¡^%y)^'"D|r^!#:^""+nadar! Si te ves^"fIa^#BBsu número, intenta^%<>haci^(%\5861^!%K|c#lAgua|r^"%2^!#|evadirl^,+s4971^%+_T^#"8 Parasi^%++^#b!^*-E^%2[TurnedIn^!)U$"5+#^&.V497^!34^0.DContar el^:/%#loo^:0~7.8,70.6^;,b2.6,73.8^;,b9.6,69.4^;,b9.6,63.6^;,b3.^!,l4^:,b39.8,67.4^:,b37.8,70.6,7^<,c2.6,73.8,7^<,c9.6,69.4,7^<,c9.6,63.6,7^<,c3.^!,l4,7^;,c39.8,67.4^"!J$#L9*53.020,65.7^!2.^Pm+^"?'^:lI^)>`^(?1^4YQ^bkP53.733,64.6^cE&Mulgris Río Ho^!3N
>>^%20Necróf^!fHcongelad^!'N|c#w^"3T^&1'48^!0yCongela^!eU apresurada]|c#w. Esta habil^!2[aturde durante 5^!3bndos. ^#M+traer m^'5?^#[v^"uc vez^*.88^8B[naturaleza t^&3iufre^(;I8^4Q0La naturaleza t^&3iufre^&-[Mulgris^!Huriver^C-I58.8,58^<+Z53.6^!83^;`08.8,52^<+Z67.2,46^<+Z66.0,55^<!@60.8^!o4^:!>^'"f^<.W^'"<^<.W^'!q^<.W^'!G^<.W66.0,55^?/+60.8^!o4^...Os^"-1dos malsan^!,b^''{Os^"-1dos malsan^&'Y^;l(^"L~^#'wRond^#m>de peste|r. Posib^%c5necesites matar^&-2forza^"<p^!<#c#eOs^"-1dos malsan^!'Y^&B`^,<Z8^+Y|Diseased Grizzl^#j~$%P/9^5Vw^E+E6^4/|am^!0zroble^!"=inscripciones <<^#pB^<*?^d\u.zoneskip Hillsbrad Foothills$"W\.^&6p^5h"^JYd^41'^'6KGangren^!!jGahrron^@ZO^<'J62.573,58.573^U7C^5"m^<#.^'#O^5)/^C;t^6lUEa^/"827.850,86.245,1^&!9a^#!icript^!!ULa Subgranja^)"FEa^/"827.467^![_53^'y}|c#eZaeldar^!F%Marg^#sC^)?B^-?5^!?#Cabez^!!H^)h;^&HZZaeldarr the Outcas^%~(^'u.5142^#"AEa^0@O6.489,90^#=M^\,~Pamela Rutagran^*!H14^5BlLa pequeña ^"!=^''\14^!bM^2='muñe^!dS ^"!=^&)k^%!=edpat^#ab^.N"5601,$"F"S^%'Z14^!bM^2='muñe^!dS ^"!=^&)k^%!=edpat^#ab^8"M8.038,92.549,1^'Y;^2"G9.643,92.522,1^'Y;^2"G9.622,90.079
>>Despoja^"VZ164^&O3^"*:^#.M^.#>|r],^#_T30^&!*Parte izquierd^%.N^.#>|r] y^#_T30^&!*Parte derech^%.N^.#>|r]^"wnos edificios^#WKTodas^%Z>n aleatori^#Y"en cualqui^%.Pos 3 edifi^!qden Villa Darrow^"*4llect 12886,^!&69,1
.collect 12887,^!&69,1
.collect 12888,^!&69,1^""q^'_ela^%_V^)!-^"*:^#.M^.#>|r^!7",^&_V30^&!*Parte izquierd^%.N^.#>^%U~^%Yb4230^&!*Parte derech^%.N^6!g^!0Gcombinarla^!%/^""wc#lM^/!f^)PT^##H^"eh886^%ej887^%ej888^>)j$"0/&^5nA^3*:^&*_5^4t,Tía Marlen^';/524^4iHTío Carli^'5`^2)zhs >> Usa tu Pied^"%Chogar^"0Hir a Costasu^#`EbCompra comida/agua si es^"@kario|r << !Warrior !Rogue^1!F^)!-ario|r << Warrior/Rogue
.cooldown item,6948,>2,1^(?&^0;#
.bindlocation 2^!dC^%)~^[%vDarla Harri^!WM^!&D^0>w,49.33^!I{272
.fly Chillwind^!8t >>Vuel^:<W^#":Darla Harris^(?&^0;#$"c>c^!?G^TC&^DAb^#8GC^%-19474^<"b09,84.49^b}MAnacoreta^#~)$"<~}2.70^!">031^'gmommander Ashlam Valorfist^["6el^"hSomand^!HZAshlam Puñovalor^)6h23^!KN^//a¡M^##jcumplida!^(("3^!KN^0#w¡M^##jcumplida!^@#0665,83.77^\&(^#(GAlquimista Arbingto^)%/553^!KN^0#w^1fh^'#Ilchemist Arbingto^?#19.2,78.6^bPm^"/z^*13^!-ff^#/{^)13^'M8^"u7esta^'}Y^&1%^"0;^0#w^36*15^4j%Una extraña his^!=_dor^'B)^&!z^/As^5oA96,76.754^,Li^"([pMonu^%-M Joseph^)!q^7HW^"%glAlian^";\Joseph^,9353^%2A^.,o$"9vc^-!L4971 >>^0!4Una Cuest^!!&de T^#to^&T.^!u8^/("^0t|^&(?3^7",^4'B^''k4^2!ILas Crónica^!c)^)C)^3{g^3}q^>{M8.71,68.2^'Fd^2#Q8.51,69.7^<z00.63,68.4^<u|1.0^"u,^'Fd^2&d0.69,66.1^<ye1.4^!vP8^'Fd^4,j17,68.8^<zW2.67,70.31^;uL^(%`2^<|H^(%42^<#\^(#g2^G#\2^<#\^("n2^>#\^&"@^(L`^="/2^?~>^%!F2^"jLAbr^&h?pArc^!bA^#QI^<{3^#h=lReloj^"i%Andorhal^%.{wSe encuentran dentr^!+ylas casas quemada^+zP4972^%*u^6WV^4|k822,69.250,10,0^*_|el Ayuntami^%2&las Ruin^",o^%"N^>2s3.50,69.46
^"-t^!_sel Ayuntami^%2&las Ruin^",o^%"N^-#HLibr^!O1moheci^!kU^9#%a^""c^6,w^&"FE^"21Libro enmohecido|r correcto tendrá sus págin^",oun tono ^#!P^#OWoscuro, o tendrá una manch^!<hrón. S^!ETsolo mitad blanco y mitad negro, es una tramp^&5&wP^!4Vhaber ocas^"hI^!KO^!!z todos^&#ALibr^!O1moheci^"qJsean^#!ts y debas abri^2uO^%tw u^!#%^"#I^-7'4^&6q$"36N^)512^33j^94,4^33j^<2p^&@'10^34A^!MA, el herman^(7u^42O^:DI24,85.06^\G)|c#fBibilfaz Plumasilb^!V,fly^1WF^!tO^"NV Tierr^"#Sla Pes^!Z/l Est^'u9^&!3Featherwhistle^(N!^0WE^=WQ81.518,59.76^bAy^""{^3V5^"Tj^3@/^(TJ^%EM^!#5^1%L^:"z^&9;81^390os villan^"}M^38e^!"z^Eco79.405,63.983^eG9ustodio Al^*O`602^!\7^0#l^2q;^)"Setaker Al^+Nb^1"/51.41,49.7^!7Exp 60-875^!49Sube de nivel hasta^".ye falten 8750 punt^""hexperiencia^"..el nivel 60^=";51.106,49.937^(ha^"!)lCráne^!#DHorgus|r bajo el agua^*-a8^&Wk^7"553.913,65.755^(ha^#CtEspa^!c<stroza^"c<Marduk|r^!'ksuelo^*-a81,2$"O&}^"+&^12:^U*h << Mage
.cast 3561 ^"65Lanz^%k85763^!i`Teletransporte a: Ventormenta]^!h&spell 356^)b7Storm^"`,ity^!"T^!cBMage^;"N637,59.28^b3sKhaelyn Alacerad^&/BStorm^!`,^(/%Ventorment^'LMKhaelyn Steelwing^(.5Storm^"`,ity^(.5Hellfire Peninsula
]=])
