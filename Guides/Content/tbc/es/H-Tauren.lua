-- Tempo Suite · guía de subida de nivel. Licencia: Guides/Content/LICENSE.txt
local _, TS = ...
if TS.Guide.lang ~= "es" then return end
TS.Guide:Add([=[

#tbc
#version 7
#group Guía TBC (H)
<< Horde
#name 1-6 Mulgore
#version 7
#subgroup Horda 1-30
#defaultfor Tauren
#next 6-10 Mulgore
]=], [=[
step << !Tauren
#completewith next
.goto Mulgore,44.92,77.12
+|c#wHas seleccionado una guía diseñada para Tauren. Esta zona NO te funcionará bien porque te faltará una de las cadenas de misiones principales que está restringida solo para Tauren. Se recomienda que elijas la misma zona de inicio en la que empiezas|r
step
.goto Mulgore,44.92,77.12
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |c#fGrull|r
.accept 747 >>Acepta la misión Empieza la caza
.target Grull Hawkwind
step
.goto Mulgore,44.18,76.07^["}el^!"<Jefe Viento de Halcón^)"252^2"#Una humilde contribución^&!YChief^+!I << Warrior/Shama^A'p6.05,75.32,30,0^"'>Mata |c#eZancudo^!%tllanura|r. Despójalos hast^"#Otengas 10 cobres en valor de objetos^"%;vender (incluyendo tu armadura)|r << Warrior/Shaman
.mob Plainstrider
.money >0.01^!!@ << Warrior/Shaman^-!;5.30,76.5^b"~Kawnie|r
.vendor >> Ven^!,9 Basur^'(pKawnie Softbreeze^:"H^/(O02,76.14^a!eHarutt|r
.train 6673 >>Aprende |T132333:0|t[Gri^"'@batalla]^&&NHarutt Thunderhorn^&";^5"*01,75.95^a!eMeela|r
.train 801^!)9prende |T136086:0|t[Arma Muerdepiedras]^&&NMeela Daw^&"P^!(T^0%|>>^I%?^!*Eobtener su |c#lCarne|r y |c#lPlum^!0e.^%!e 747,1
.^%!e 747,2^0)h^0.a50.03,81.16^[#Sl^!!JfAbuela^3-Oturnin^#-3Entreg^E-'^&-9^!%m^P-+Greatmother^:.k50.22,81.37
>>Despoj^!-'|c#lJarr^!1&agua|r sobre el pozo detrá^!!=|c#f^2-N^%!e 753,^"'9
#loo^..\7.36,83.05,0^0"e3,79.38,50,0^-"e1^!,n8.68,50,0^/"e8^!1Y68,50,0^-!18.43^!6@8,50,0^-!17.1^".s4,50,0^-!15.77,80.39,50,0^-!15.56,82.39,50,0^-!17.36,83.05,50,0$"i(L^v6E^%%H47,1^3+7^,;! << Druid^)!/^3+7^,;!^!@2Druid^&*c3091^2*TLa nota simple^*3(^#*a309^39%La not^"!@grabados << Hunte^'91309^3*ULa not^"!@runas grabadas^)0o^#*a3094^2*TLa nota verdeante << Druid^(*c0^2*TL^":u sigue^I:n^u4n>>|c#bCompra|r^#7`84^!5APerdig^!D+ligeros] |c#ba es^!#5ndedora^";|^%%Qcollect 2516,1000,750,1^)%V^S9|isQuestAvailable 750$"B@`^&1J3^Y1@5^3"oos rit^#*ma Madre Tier^(9c^4>M^36u4.07,77.4^P@>|c#b^&%/|r^"<-arjak|r|c#b. ^"(3 un^#(-5139^!(!Bastón corto^('fe^&'W^"0<^#'<132,1^"'-^%?_<0.0102
.itemStat 16,QUALITY,<7
.itemStat 16,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<1.9^';Aarjak Keenblade^-"%#optional^,;!RitesoftheEarth^"68^"CiEquipa el^#(-5139^!(!Bastón corto]
.use 2132
.itemcount 2132,1
.itemStat 16,QUALITY,<7
.itemStat 16,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<1.9^A;'Puma monteses^<0zs^"6Felambre^,6<^%&ab Mountain Couga^%A'label^4#q^,(o2.58,92.18^d+dVidente Lenguagris^%.;^"Icenemigos por el camino^**b5^3*P^;)Y^&)|^3MZR^#Cgla fuer^(M5Seer Graytongu^"%>^3:P4.60,90.86^/7`3.21,89.26^27c4.64,91.5^38j5.82,90.52^27c6.35,91.4^#=@^,!08.05,91.83^2!69.25,90.6^2=c50.98,90.37^2!69.10,89.50^2!67.06,88.6^5>F06,89.8^3=c^("C^-=>$"/(Lxprate <1.5^3"[^"=l7.9^/@0^#=m7.95,6^0!46.92,87.84,6^0!48.67,86.83,6^2?I65,85.87^2!@1.01,83.71^2!@2^!%f1.5^3!A1.87,79.58^2!@1.6^!4O39^2!@1.9^!E*16^4!@3^!P}3^2!A48^#E,82^2!c7.4^!Nh30^4"'80,78.21^2!c5.84,80.41^2!c5^!Jl2.1^3"(4.09,83.89^2!c3.90,86.08^#!@xp 3+11^!<" ^++L^"V(alcanzar 1150+/1400xp^5Aj^%"t>1.49$"c"g$&e)N025^?#b025^<#9^)\~^"Cc^+67^!H}T^!8W^#o;^\g'2 plata^>f9|^!e1^7e>2^&!F!^#!=^%LW^+!/^!<&^dg, pl^"")^:f5|^!e1^=e>^%:a^!H}T^!8W2^/"}^|Nk^!*a^18J^+I5^%7u8^4OCos jabaguerreros$"EN}^hL23376^4K?67,76.6^\?{^!?5alient^!iS^%P1376^7OBbez^!\eCornapunt^'=8Brave Windfea^!@;$":hg^"(u^#ZW^3(h^(Z:^%kP10^!(9^+mS7^!IqCargar]^%kP77^!Yt^)mS155^!IqDesgarrar^:m.^(L1^',H$"2"6^"(u^#ZW^3(h^(Z:^%kP77^!Yt^)mS155^!IqDesgarrar^Bm.^%SS^-"-26,75.70^a!pLank^"qJ^&#S^4m(^1aP^&'A978^-"u20^#[Iic^!yg de serp^!*9^'"OLanka Farshot^&"3^#_g^.6D9^!s=3^a!eGar^,#Z4^;#H^&_u^&qG921 >> ^+q89^"q)Fuego lun^)"QGart Mistrunn^()8^5UB73^!%L^b+&^!el^!)buerv^!Jg^#*01519^5/wllamad^!!;la t^+\a^!O4Raven^-/3$"0zM^&#z^4_s^7fa^'y=4^-)k602^"##Choque de t^!Oz^?wb^0A_55.99,85.4^/NZ52.70^!o7^2MV54.19,79^4Lu55.73,80.2^3nn6.48,8^!>Y^1LM5.63^!;d^2N<56^!B45.5^5"<80,87.71^1!556.72^!UJ^3!V7^!Fo9.2^3!V7.69,86.7^3!V7.31,85^4t1^)#*^-PmJ^)9o^BPLCostilla^!O~^#qsHocico^,O|80,2^)Oy8^&OjBattlebo^&OP^*>"BristlebackBelts^,!059^!FL3.33,3^!36travies^"nlueva^1\@DirtyMap^)PiJabaespines Erizapúa^CPMCinturon^.W#^!yW^!#:^'"s Quil^&#0^)ff^>"&C^!-5^O!TUngüent^,#d1519^&#>^'"s^%-7^0=F60.54,81.04,3^/MK62.35,81.27,3^/MK62.49,78.78,3^/MK64.71,77.67^%!la^!aJe^!lG^';a Mantospina|r dentr^%_Zcabaña grande^)!D^4z7bez^!,)^&#J3376^%#>^"j`Sharptusk Thornmantl^%_3^/D'^,#G3.24,8^!/n4^%Fh^!I&la C^()3^"H4^&'&^,#G3.24,82^":mDespoja^!gNT13426^"kn|c#lMapa manchado|r] del suelo. Ús^&"5come^!L{^'1k^'nD4851,1,781^(F@^3|OAtaque al Campam^!sBNarache^"kW485^"H<^6'?^!!&$"D&z^#H5^.)v^10D63.93,78.34^/#J3.81^!I(5,4^/2%62^!Md6.91,4^/2%61.3^!*-22,4^/2%6^!j'78.89,4^/2%62.53^!Y!2,4^/2%64.2^!5c01,4^/2%6^!VS78.13,4^/2%^)!B4^01a$"D.S^3!V86,80.1^2!87^!+318,4^/2%6^!4779.97,4^/2%65.0^!Us60,4^/2%66.05,77.8^3%i5^!%N7.1^3!@3.5^!O'2^3'v^("L^-%D$":*1^=kC62.27,82.03^2%e8,80.0^3"'4^!';8.2^3&o3^#O)^4"(2^#O)1^3!@1.34^!T_^3%i1.7^!%o9^3"'2.29^#a?^1!>0.82,80.8^3,%^!#O81.9^5"'^"d'3^3,D^(#v^"!>xp 5+87^?jW880+/2800x^"`-^%E&xp ^6c)subir al nivel 5^()h^64'hs >> Usa tu Pied^"J\hogar^"&6ir^90}6948^"%B^g[L,^,U4^"<`fVi^!0qde Halcón|r^!`,^#%H^g[L^-"F^#"Fid^A"<^%&)^%bT^!ay^1IV^6a_+^,aB^+'+^)cP^&Ih^"[n^5bF^8[M+^/[2^+'+^)\w^%Ih^#Kv^3IV^1KV^)K!^&K~2^4aw^3KY^)K!^#HH+^.K8^AMA^)K!^%bT^!75^0IV^;<z^&hS7^3!7Ri^"'Mla fuerza^'=>63^6gurit^#k?a Madre T^+QE+^"@:^7&H18,76.07$"gg3^:<MCallofEarth^%:`Rock^-GF^"4|0.15^"G, Viaja haci^!!.roc^"?.^;<I#requires Rock
.cast 8202 >>|c#wU^!Ly|r^"DE743^!D<Sapt^!)J^&UM^!0?635^;Y"^("3^[%Fl^!8SfManifestaci^!-@^(*f^!)n^G*S^)){^3C0^=YUMinor Manifestation of ^""T$"A[A^&*d^!\*^G*S$"TY=^!`D33^/`<52^!)4Ol^"guan^"'O^'_nShikrik^)m01^<_m$"4j8^"hA1^"UK^*h412^!)4Marca^!KFcazado^'n"3044^.h818^"jkisparo Arcano^5gf^2m/^#j4#optional^/%N^tiy^!`D3044^.h818^"jk^M#C^'Ol$".m;^!!C467^-'m1^#m}E^!Ucs^&#m5177^.'m0^#f!óle^)ei^-jq^2"{^"m;^6"[^um&^!!C5177^.'m0^#f!óle^)ei^-jq^*'/$":sw^");12^-#.2^%ZTPa^#yM^!#6634^!;/^+&u^"y[Atro^*qw^M|3^8*Q^u!z^");12^-#.2^%ZTPa^H|@^""@^,"/38.51^!HM^b!qAntur^)p5656^23HUna tarea por terminar^&"hAntur Fallow
]=])
TS.Guide:Add([=[

#tbc
#version 7
#group Guía TBC (H)
<< Horde
#name 6-10 Mulgore
#version 7
#subgroup Horda 1-30
#defaultfor Tauren
#next 10-12 Bosque de Canción Eterna << !Shaman
#next 10-13 Mulgore << Shaman
]=], [=[
step
#softcore
#completewith BloodhoofHome
.deathskip >> Muere y reaparece en el |c#fÁngel de la Resurrección|r
step
#hardcore
#completewith BloodhoofHome
.subzone 222 >> Corre al Poblado Pezuña de Sangre
step
#softcore
.goto Mulgore,48.2,53.4
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |c#fAhab|r
.accept 11129 >>Acepta la misión ¡Kyle ha desaparecido!
.target Ahab Wheathoof
step
#softcore
.goto Mulgore,46.97,57.07
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |c#fMaur|r
.ac^!#3766^2#)Mazzranache^&"UMaur Raincalle^%&Vxprate <1.5 << !Shaman^(&O^,"-7.35,62.01^a!oRuul^"!'^!#3743^2#)Las Viento Furioso son un peligro^&"URuul Eagletalon^#"=xprate <1.5^-".7.51,60.16^a!oBaine|r
.turnin 763 >>Entreg^*"~Los ritos^#&nMadre Tierra^&#7745^2#)Compartir la t^,!V67^2!DRito^#!gV^"!6^(!P^3'lUna excava^!,S^!!gos enanos^&#o^!">^',.^+#T>1.49$"t#A67^2!DRito^#!gV^"!6^(!P^3'lUna excava^!,S^!!gos enanos << ^#&t^%#n^!">^',.^##Tlabel^-,.^-)"63,61.09^[%l^#2oTabernero Kauth^(%"1656^3#pUna tarea por terminar
.home >>Establece tu Piedr^!1Lhogar^#2t^71\^%!pInnkeeper Kauth
.isQuestAvailable 771
.bindlocation 222^!!V^'!}/Druid^-!;5.66,58.60^c.chnott|r
.vendor >> Ven^""obasura. Vende tu arma si te da suficiente dinero para una |T135145:0|t [Cachava] (5 platas 04 cobres). Volverás más tarde si aún no tienes^("9^(3j^!"y Roughwound
.itemStat 16,QUALITY,<7
.itemStat 16,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<4.$"(%7|c#b^&#,|r^+#"|c#b.^!.O^""#|r^*!{^'!k|c#ba este vendedo^!4>collect 2495,1,761,1^(3j^!"y Roughwound
.money <0.0504
.itemStat 16,QUALITY,<7
.itemStat 16,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<4.^'%7Warrior$#%#~3053^!&9Mar^"-kmadera] (7^%)~1^")s$"c)k9$"!#9^Q&v3053^!&9Mar^"-kmader^B&.3^L%c701^k%-^'%jHunte^0%W50,58.4^bBLKenna^!4n^l(|^",F611^!#(Trabuco ornamentado] (4^&'d^f/yKennah Hawkseye^)!T8^4!b8^@!F3.0^&%iHunte^0%W50,58.4^PBL^1#dKennah^.*<^%2?^:%Z^=)d509^.)=^"!'^(#<^'(t41^*1)$#"#'|r
>>|c#b^"*4^#**2384^!%VPerdigones ligeros^4)f^)":^&)I516,1000,750,1^)":^4#I^23{#optional^,KyWell
+|c#wEquipa l^689
.use^!7Z^"&(coun^%7[$"!6~^5!9Well
+|c#wEquipa l^>0#
.use^!/;^"&(coun^%/<^~._^5!9Well
+|c#wEquipa el^A'd
.use^!&z^"&(coun^%&{^q&@^7SZ$"dU_^.Ky76,57.53^a3UZarlman^*Jp7^3Fd^9If71^FI}^#)#Zarlman Two-Moons^!!&^7SZ$"oWo^.#'71,59.32^a"kHarke^!%h^&'a^3%!La caz^!,Ulos aguilone^'TCHarken Windtotem^&+8Tauren^/#(53,60.4^cBoul^+ZB8^2!nPoz^!Opvenenad^(TDMull Thunderhor^0Y=^*[a^5_q$"}[8sticky^11n^!8/wObtén^!'7objetos^"?g^(.2 conforme ^%1ls^!!n^!7hen tod^!!szona^";,^"1j 766,1
.^%1l 766,2
.^%1l 766,3
.^%1l 766,4^-&k^+1mAmbercorns
>>Mata a^!'7|c#eLob^"Z/pr^!3B|r. Despójalos^"?gobtener sus |c#lGarras^!82Mata a^!'7|c#eZancud^#Z/lanura adultos|r. Despójalos^"?gobtener su^!1F4028^!1=|c#lCarne de zancud^!>_rna|r] y sus |c#lGarfas^";,^"1j 748,1
.mob +Prairie Wolf^'77330^!:{^!)g,1
.^%1l 748,2
^"!aAdult Plainstrid^#3b^!*?^N%f$",#9^8!Kmob Adult Plainstrid^&j_^"`#^(%M#loo^-.h50.36,66.49,0^2.g64.44,15,0^,**50.36,66.49,15,0^,**51.92,63.85,15,0^,**51.13,71.06,15,0
>>Recolec^!(i^!"%pBellotas ámbar^%>(wSe pueden encontr^&[Lsuelo bajo^!#Bárbole^,!v71,^"@9^,'Qnext^%'8|c#eA^%3(|r^"d&od^&"P^@*}Péñol^-(y^"Fjmob Wiry Sw^!%"mob Swoop^.+p^3%#82,66.66^1#>82,66.66,60^1"Y06,63^!eZ0^/"Y2.79^!/s6,60^/"Y3.98,61.68,60^/"Y5.67,62.77,60^/"Y6.46,64.93,60^/"Y6.02,67.78,60^/"Y5.02,69.65,60^/"Y2.33,70.07,60^1#>40,70.24,^0!@48.60,69.4^2"H45^!#79.70^1!A48.58,67.3^#!B^s19Loot^),~^/,o|r. Loot them for thei^"C4^*,4Tender S^"+9 Meat|r] and$"J.w$%n%s$"9*Y$"f5S^6:<^!05^!KF^!&e>> Encuentra ^!0+fKyle|r. Us^!;5^I8+^!(wali^!KOrlo^#1<Corre^%1!enti^#(Da^!AYjas del reloj alre^!Qo d^9qy^*'9^&&[unitscan ^!Iithe Frenzied$"7G.^%Lv^!Eg^0Lh^1ELimer 8,^.EL RP^'CI54^5Gzpurific^'}2^%!HInvernal^;E;^;#m^"7`g^"!{|c#p^"z*^"/2ozo|r^.!czo^,6U1^/4[^!9`^!B*^.*B68,66.28^#":Us^)Qn139^"Q_ótem^!!}impieza^.#m^!auw^")'P^!"W^)">54^#"0^%!|St^"ME^-!l35,65.78^10?35,65.78,1^20@70,65.59,1^60@5.94,1^0.44^!0E6.40,1^",j^i"v^*Js^,#0Gnolls$"gG}^*Js^%!|Gnoll^4E@3.5,73.^23&3,72.^2&*5,73.0,9^23&3,72.0,9^"%CV^!/Tun ^!.?a otro entr^"THdos camp^!a=os. ^&AwPeleteros Crines Pálidas|r,^!2NDesolladores Crines Pálidas|r y^!2NFurtivos Crines Pálid^#:F|c#wTen cuidado^'hTeJalalanz^!cqc#w(Nivel 9 raro). Es demasiado difícil^"cYtar.|r^(-pSnagglespea^+9%^!eH^"8malemane Tann^"gI^&8;5^&81Palemane Skinn^"gI^&8;5,3^%8oalemane Poach^&EZ^**4KyleFed$#k65^/W;63,61.49^a2{Jhaw^!)#^1n681^"kjLeche fría como el hiel^)qIa^&mTa^"mJ^*lQ^0n6396^"5ZPan recién horne^+qK^.""^%p=^7~V^'=/117^!2!749^"t%^*!m^&=.4541,10,749^"t%^%p=^%6D^""p Oatwind^)wZ25
.isQuestAvailable 756^.4w^)..^f8w^"++fBain^!%N^%8+^!7)^07{^C6m^&71^3jMEl t^&3|Tronacuern^'\F+^.6<^795^'8,5^37~Compartir la^!,mra^'",^!#_ Blood^!k!^.*p51,60.1^6%s>^!*Y$"/?3$"D#J^6<:^&IY^)%`^.*p51,60.16^a%Q^.#_^A!E^!,m^('m^-'a^-~9^,"a6.80,60.8^b+HVir^!:ptrain 327^!jupr^!-G^!?~966^".9rim^!7[auxilios]^),01^&#=Vira Young^&pt^/-!^-K)66,58.6^c&Vahnott|^9-V.^#-Itu arma si te da suficiente dinero^"2Vun^"3+514^!/A [Cachava] (5 platas 04 cobres). Volverás más tarde si aún n^!2dnes s^&"9^(}q^!"{ Roughwound
.itemStat 16,QUALITY,<7
.itemStat 16,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<4.^"cq$"!%3|c#b^&#.^"<%^'"~|c#b.^!()^""&^&Ev^"!u^'!m^&3oe^&3e^"77^"2_2495,1^"2N^(}q^!"{ Roughwou^+2(504
.itemStat 16,QUALITY,<7
.itemStat 16,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<4.^"cq^8'O$"p#n3053^!&9Marr^!>am^!cs] (7^%)~1^")s$"c)k9$"!#9^Q&v3053^!&9Marr^!>am^!cs^A&-3^L%c701^k%-^'%jHunte^0%W50,58.47^a)nKennah^p)"^",F611^"T.rabuco orn^!K.^!A8(4^&'d^f/yKennah Hawkseye^)!T8^4!b8^@!F3.0^&%iHunte^0%W50,58.47^g%;Kennah^.*<^%2?^:%Z^=)d5^!f!^#):^'(t414$"2#K^*3q#optional^,L~Clawsx
+|c#wEquipa l^62@^"Lf2495^""wcoun^%1d$"!1(#optional^,L~Clawsx
+|c#wEquipa l^>*+^"Lf2493^""w^&#83^m#.^.-l^<"'|c#w+^!!\ the^-'dOrnate Bl^!C2buss^%!2509^"!'^##8^!&w^"!'^k&:^*Bu^!C#^"%C^%ZyV^!\0^/Bg76,57.53^a->Zarlman^&V`No sigas al lobo que aparec^*A`71^3AMRit^#Q0 V^"A>^'I|72^2In^/!3^&,T^#", Two-Moons^'I#^%#C^*L"$#8#<^&,T^#", Two-Moons^</37.81^!wH^bVJYaw^'EG5116 >> ^%E6tus hechiz^"t,clas^'0@Yaw Sharpmane
.xp <8^(oi^2EY8.48,59.64^a"[Genni^(KE518^!Ol^B!\Gennia Runetotem^#!(^(oi^4=D9.52,60.5^!o/^\92rang^'!q284^G!cKrang^"ms^"SO^!!&^(oi^#&{^/g`8,59.1^bL2Narm^'!q8044^G!cNarm Skychaser^+"~^)3"^",~^%hy^#u;^/ny47.3,56.9^/m~7.3,56.9,3^0n!9.4,63.9,3^0n?0.^!%`2,3^0n!6.^"'s,3^!n!$#{hn8.2,53.^b'lAhab^(1Q^!"J^31C¡^!"8ha des^"1Zido!^&(>Ahab Wheat^&Wu^3v35.14,60.65^/&Q1^!A=9.23,5^2uT0^!Zi24,5^0&S5.14,60.65,5^0&S7.47,61.26,5^0&S9.65,62.40,5^!%tline^'&I1^!A=9.23,53.0^!Zi24,55.14,60.65,57.47,61.26^!%|5,62^eb*ori^'1}Patrulla a lo largo^!"{camino orienta^!a;^%4I49^24?La Caravana Devastada^()J^!"7 Cloudstalk^3vM^#?%^""/Obtén^!{Yobjetos^"*wMazz$"B~~^1?2>>^&{AAguilones|r por tod^&%-. Despójalos^"*wobtener sus |c#lPéñol^!z3^)}m1^%w\Wiry Sw^!&|mob Swoop^.hi^*?2next
>>^&{AAcech^"zl^&zSPumas|r. Despójalos^"*wobtener sus |c#lGarr^!z3^(vv5^!~6^"vdrairie Sta^!'V^+!B^%~)Flatland Couga^#'S^.,-74,48.17
>>Haz clic^#0K|c#pCaj^#lasuministros sellado^*j&^4-f^4(,^&lD1^H(A^-"c^"3e^#%9^2,s8.1,48.6^/+*8.1,48.6,6^0++4.5,40.1,6^2224,50.7,60,0$":">^!'V^+!B^9'e^9EI^0#s^!=p23.3^0#U^!=p23.3^3#:^!pv19.08^2#95.21,18.6^#"Y^,#32.99,17.34^2#91.00,18.40^2"y9.84,20.74^2"y9.82,23.69^2"y^!=p26.10^2"y9.72,28^"03^18J79,29.3^#"Y^,#32.24,30.0^#"Y^.#321,30.43^2#96.15,30.35^2#97.77,30.4^3&98^!"N8^"Ch^.!<60.56,25.8^#&9^31'^}0Y^!'tTaloned^,/_^H'Q5.06,32.48^1&506,32.4^3&93.84,40^"u[^18%19,45.1^5&Z45,48.8^3&Z9.04,52.7^2#L59.12,58.0^3#L^!%z44.8^#"i^"3+Termin^!;Uconseguir^:2|^18;^*.KWolf Alpha^5.M^*.KWolf Alpha^/8)^2.%^.7t^!.%Elder Plainstrider^#.'Adult Plainstrid^+.9^!7U^".&^+&"^".&^(&.+^(&>^<%p^(Es^;-G$'@,h.xp 9+3485 >> Grind to 3485+/6500xp (NOT TRANSLATED IN :esMX YET)^<b@softcore^,>kTh^!c\horn
.deathskip >> Muere y re^#Zo^'<:fÁngel^#Z<Resurrección|^%Bl^5b9hardcore^,>kTh^!c\horn
.subzone 222 >> Regresa a^8K.^.d[^(b9^-#p$"jYL^+#0^#@BMazz^"Aj^/?297,57.0^bw~Mau^!pf^%Aj66^3A`^(1@^(zkur Raincaller
.isQuestC^(.{^!!&^/o)^8#.^[|s^,JS^%{z^nw/^"SV^%n; ^&n3 (5^%uo0^fuf^##2 Roughwound^vtt$"+%N^1y}^&#2^,y_^6uM^>y(^!tz,74^!q_^#!(^##2 Roughwound^)wT504$""tt$#0%@^6{[ (7^%*;1^"*1$"c**^'z1$"&#=^Q''^6{[^@&93^L%p70$""{%^:%w50,58.4^b59Kennah^p)B^",w611^!#:Trabuco orna^!itdo] (4^&((^f0VKennah Hawkseye^+~q^c~}^)!-^:%w50,58.4^P59^1#w^%&g^,*N^%2q^:%c^=)z509^.)Q^.#I^'),41^*1Y$"3#.86,57.6^h!lMoora^!/<^&)a516,1000^")O^)}[^%)Goorat Long^"Hv^"#!count 2512,<800^("A^?4[^(Ge^5?'Cleanse
+|c#wEquipa l^68~^"y%2495^*"D^!8>$"/7d^V![^>0I^"y%2493^*"D^!/b$"./)^U![el^A'o^"y%2509^+"D0^!uW^o&I^7L8^7Ko^-+y9^!/_73^a49Haran^;<)^!Lupara^&*AHarant Ironbrac^"J|^6L8^.Zn71,59.32^a49Harken^*G11^6l;caz^!%{lo^!~-^"a&^&*AHarken Windtotem^1FA^"Ha^)k,^4L6^.Zn53,60^evjul^!||^%#_5^4MUEl tótem de Tronacuerno
.timer 8,El tótem de Tronacuerno RP^(s@8^5s4purifica^!Sz de Tronacuerno^'0vull^*(+^"&-^(_&^!N}^)(*^+07^:2_8.38^!cV5^a!fNarm^'P,8044^GO{Narm Skychaser^+O>^'03^,_6^."#38^!cV5^a!f^%#=^#''2984^5&zllamada del fuego^##7er >>^Y#'10^("C^?N%8.4^!!l64^a!eGennia^)WA86 >>^C#'Gennia Rune^#*#^-"H^AEO^!bI60.58^a!eKrang^'#928^H#,^!!a Stonehoof^/#/$#?aU^8/?6.63,61.0^\"G^#cHTaber^!EFKauth|r^"o4b^"A?^#6B281^";8Leche fría como el hiel^5@o^.<B^!o3b^"A?^%8v968^!67Pan recién horne^7@q^)*&^19'B^"8m<< !^%C4^%CO1179,10,746^"C:^*!{^&CP4541,10,746^"C:^%*!^%%nInnkeeper^""}^)F*25^&5{Available 74^"bv^D:iBurial^mv9^-tT^-t-^,sB^H:mBurial^4|! por tod^&%*^}{f^D;o^/8!^%Bm^,+:4.4^!~|36^#%JUs^)BY139^"BH^&9Klimpieza^)8Y^!(Dw^"o`Pozo^+!O5^L+_31.27^!u{7
>>Kil^!*;eCavador de Bael'd^!MIand^!"ETasador de Bael'dun|r. Loot them for thei^"(k4707^!(a^!!`rospector's Picks|r^#B0470^!n@|c#wSmash the^#(l4707^!(a^!!`rospector's Picks|r^!(Dwat the^"IppForja^%*&wTen cuidado ya qu^"<S|c#eTasadore^!,*Bael'duns|r lanza^&TD92^"&\San^#>`inferio^#"%(Lanzamiento a distancia: Sanan a sí mismos o ^"d)criatura cercana^!)1debajo de 50% de salud^!)1aproximad^!H4e 75 de salud)^)O_4702,5^!,s7^+*54^!*Wmob^&!3 Digger^"()^%!2 Apprais^#NW^8'j^!(,^+%L4.08,43.71^.yt34.08,43.71,4^/yu32.98,42.96,4^/yu31.72,43.08,4^/yu31.08,42.09,4^/yu31.12,40.87,4^/yu31.74,40.31,4^/yu32.44,41.1^3!V3.57,41.30^1!533.8^!!_2^3"_4.48,41.2^2!634.50,42.2^#!z^(/FVentobrujas V^"'GFurioso|r y^"/@rpías V^"'GFurioso|r^(.|a^4.nGarf^-.L^"ZM^".6ndfury^!H/ Witc^!2Eb^!H/fury Harpy^I0!next^,!033.37,36.52,50 >> Entra en la cueva justo al norte^"}Gs Arpías V^"'GFurioso^=%#^!-J^#/M^+!/32.72,36.0^\?1^#<1Vid^!,/Corredor Sabi^!1}^%L/72^3L%Rit^!,Pla V^"EY^'K)73^2EiRit^!,Pla Sabidurí^'PaSeer Wiserunn^>*}^4V)Sacred^%!6destroy 4823^%/WElimi^&kw4712^!-iAgu^&NJVidentes^"-N^#>-bolsas,^%.Hya no la necesit^!%&^H#;Sacred$"w7E^,#%Mant^!(?at^#4Z^!-*ullido Fantasma^*,k^#ne^',S^"%L35^"Ao|c#lCap^"(Omarc^!"gdemonio|r]. Úsala^""Iiniciar^('8^75w^!-*ullido Fantasma|r es difícil porque es nivel 12^*36854,1,770^('M0^5M&cap^"Lcdemonio marcado^#6~854
.unitscan Ghost Howl^I!M^!+($"G<Z^!!,Taloned^#!(^A0#^+,)^*/O59.85,25.6^ba.^'?sLluv^"PH^#%'83^3-KCe^!9Qrio sagr^!#G^#,{Lore^#EoRain^"O_^Z##Intrusos Erizapú^,!Q83^&26Bristleback Interlop^?8A^!/`RiteofWisdom^,/Q61.45,21.01^d/7Espíritu Ancestra^*cV^!3L^;4#^)3*^&+'5^2%oViaje a Cim^"*[True^(agAncestral Spirit^O>?^('&^.:(^('&,35^.:(61.14,22.93,35^.:(61.77,22.49,35^.:(62.18,22.05,35^.:(62.32,20.89,35^.:(61.62,19.50,35^.:(60.44,19.50,35^.:(60.16^!!n6,35^.:(60.41,21.96,35^.:(6^!Av22.88^"!5$"0*E^+!/$"%,{^#'[^"+j^0'L$"(+N$"`5s^3+Z52,23.36^1+:52,23.36,6^/Es57.51,19.08,6^/Es55.21,18.67,6^/Es52.99,17.34,6^/Es51.00,18.40,6^/Es49.84,20.74,6^/Es49.82,23.69,6^/Es^"dj26.10,6^/Es49.72,28.14,6^/Es50.79,29.37,6^/Es52.24,30.07,6^/Es54.21,30.43,6^/Es56.15,30.35,6^/Es57.77,30.48,6^/Es58.79,28^"dh^1(G56,25.8^#!Z^3;2$"S:f^0'u5^!.F2.48^1&p06^!M#^3!Z3.8^!M>8^2#h53.1^!Z!1^5'845,48.8^3'89.04,52.7^2%,59.12,58.0^3%,^!&U44.8^##E^l)_mob +Prairie Wolf Alpha^,!:Stalk^%WA^0!4^/.n^!!8Flatland Couga^-!K3^#!:Elder Plainstrid^%WA+Adult Plainstrid^"hT^*.F^"!9^+&M^"!9^(&Z+^(&l^EJF^<-w$'@-7.xp 9+302^!Y7^!0Penemigos hasta alcanzar 3020+/6500xp^&o}C^(/f^&o}C^((y$(1(5^#)?7^A)77^=(m$(0(4^%)*0^A(~0^:(T$(8/?44^@)(44^((\step^!()Druid^,N6Bloodhoof^"OKs1
.hs >>Usa tu Piedr^!A=hogar^#fUr al Poblado Pezuñ^!A=Sangre^"dI6948
.bindlocation 222,1
.subzoneskip 222^!(; << Druid
#sofcore^,N6Bloodhoof^"OKs1
.deathskip^!)&uere y reaparece e^&Z/Áng^!d_ la Resurrec^!}+^#je << Druid
#hardcore^,N6Bloodhoof^"OKs1^-#w7.33,57.17,1^"01Regresa al Poblado Pezuñ^!A=Sangre
.subzoneskip 222^!(; << Druid^-#w6.97,57.07^aWDMaur^)aj66^3V=^(Fu^&UpMau^"U\caller^P.L^.!:75,60.24^aWDSkorn^*aj0^3V=^:jd^%s|korn Whitecloud
.isOn^!.H 770^&!ITauren^*.2^aWDBaine|r,^!#KRuul|r,^!#KMull^%{9fHarke^*#`4^4&~Una excava^!*+^%y>enanos^&"y+^!!F^')V^/)C51^"bg^'#[4^4_8L^.~1 son un peligr^'"z+Ruul Eagletalo^.%h7^!/,2.02^'#[58^6#Mpurifica^!*+ de Tronacuer^!fHimer 8,La purifica^!*+ de Tronacuerno RP^'g'59^2fwEl t^"_UFerocrín << ^%%m^#"v+Mull Thunderhor^.%h8.54,60.38^(',1^8#Mz^&y?a^%Ym^'"/^"'s Wind^"dE^.!o71,59.32^7AF^5)=^#o,^//K^v)%^"'z^"(#$'2'j^+(z^%!a^%(i>1.49$&_0{^O!T$"Y*I^3)2$&j/}^b)w^&I)^*'n^/!T3,60.4^!lJ^\B}^,&@5^4&0^'06^4"%^.!h^&HE$",>K$#u-k$"H/y^~&-^##z^"%"^'!+$#N#_^&&5^C(O^&&o^`&0^/*i^W'u^/'6^7fz^(_9^44!^E_Y^*Q1^!y1Teeth
.destroy 4702 >> |c#wEli^!zael|r |T134707:0|t[Pico de prospector] |c#wde tu bolsa, ya que no lo necesit^!~i^%!PHunter^-!35.50,58.4^POC|c#b^&%W|r^!%?Kennah|r
>>|c#bCompra^##D2384^"#9erdigones pesados^!#!ba este vendedor|r^)"Icollect 2519,1000,6061,1^)"I^#&J^"!6 Hawkseye^&"N^3T@8.38,59.1^b,9Narm|r^&C%2984^2BuLa llamad^"Qcfuego
.trainer >>Apren^!"ys hechizos de clas^'U.Narm Skychase^'"O^#\f$#-Vf << Warrio^.)l^!h|60.58^a"tKrang^!"+^&%' ^C#{Krang Stone^!0j^;){7.81,55.6^bGjYaw^(%f60^!-M^/%PDomesticar la bestia^O%*Yaw Sharpman^''!^2#78.4^!&W6^b[IGennia^!"+^F&\^##[5928^3O;scuch^!#F^#+5^&"T^"!, Rune^+2\Available 592^'A+^#go^&1P$"*".rain 892^!+N^B"t^"!, Rune^"2\^,%v^1q[39^!,S7.43^/ng2.87,54.88,5^0nh0.73^!%O0,5^/l939^!,S7.43,5^!kvuse 15914^%0~^"jY^%.C16^".9Fust^!8}doma^"6;en u^#4YeZancud^!6Jllanura adulto^"4Ww^"'3áxima distanc^"#y^%7=^!*J,1
.mob Adult Plainstrid^(04$"-+d^#.t^#*I^0.f^3*0^&*P87^I*E^9)G^8"~49.49,42.27^/"37.18,50.15^2"66.65,47.22^2"68.18,45.27^2"6^("C^+(T5^\(DAcechador^"<Nade^":A^E'A87^%&sPrairie Stalk$"A&W^!#S^P%-^3-A^p#;7.25,41.3^0)Z7.25,41.33,8^0!45.41,40.29^1!651.57,44.40^#!6^%'b6^_'Vguil^!{p^8&[ y vuelve a lanzarlo inmediatamente si te derriban^%@EwSi fallas y te quedas sin carga^!0Ila ^*'7 , abandon^)"e, luego vuelve a a^!"irla^!|C^!zf^-&>8^%&-Swoop$"@%q^4U0^=#3^3k8^P)a!^%)*^)Pe^."o63,6^eicJhawn^!#Cvendor ^1FK815^!'/Leche fría como el hielo^(Eza^&Ela^"Ec^"Di/^#;0vendor ^0FK3968^"F4an recién horneado^(Eza^&Ela^"Ec^&?n^#)GInnkeeper Grosk
.money <0.05^&)IJhawna Oatwin^!{P^,8T765^-Ds^*Pf$"(}Y^#(y8^4C=Los hábit^!=Dl^!Qvd^(#F^!!* Whitecloud^."I^0/n55.1^!c{65^2.i0,59.2^%;F^+.e3.^!L3.24^15'55.1^!c{6^25j57.47,61.26^15'59.6^!Ts4^%;iline^*.a0,59.23,53.^!L3.24,55.1^!c{65^!;K7,61.26^!>`^!Ts^dc1ori^',UPatrulla a lo largo^!Iwcamino orienta^+bC1 >> ^3S/Caravana Devast^!Ea^%z+6^!A/^3'hVentura y Cía.^'z-6^!:I^/'hSupervisor Saltatuercas
.unitscan ^!"' Clouds^,8j^&W?$&g&k^1(l^A'=^3w8^*`yFizsprocket^,%!61.51^!<%9,20 >>Viaj^!!ma Min^&bW^-(0^401^#w)^*`ynext
>>Mat^"!ms^!:ATrabajadore^!8o^,(0^!gBa^!bS|c#eControladore^!8o^,(0^*7y764^%7f+^"(0e Co. Work^"[/^&TY4,2^"7d+^"(0e Co.^('Y^502^#w)softcore^%abFizsprocket^,%!64.95,43.33
^"60a en^"!0na y pégate al la^!M4recho/este. ^"%Hl^!#k^4-Y|r. Despójalo para obtener su |c#lSujetapapeles^,#B5^&=g^4-W^;"@hard^v!{^!M4recho/este. ^"%Hl^!#k^4-Y|r. Despójalo para obtener su |c#lSujetapapeles^&)"¡Ten mucho cuidado! Es fácil atraer demasiad^!lVemig^!lV^"7J^#!5es difícil escapa^!\U^("p5^&=g^4-W^;&4^02e61.3^!N05^/2D61.3^!N055,2^/2D60.10^!C24,2^02D9.50,48.21,2^02D9.68,48.85,2^/2D60.14,49.14,2^/2D62.01^!o{4,2^/2D61.89^!C24,25,0$#F+D$&G2e^!>U^18?^1>;^%!)^!=|^08?^\=b^1F1^6y%^#(y|c#eMerode^'(-las^!tOp^-.Hs^-.8^!(:lGarr^!vS^''?8^'`SFlatland Prowl^/V\^*F*^05h.cast 15^!YB^&KD^%.iLobo alf^!6C^&WM^#!_Esto te permitirá a^"dFr^%I427^"GwMordedura Rango 2]^+VqWolf^"wt^:F:^#5{^(&&^21p6.34,67.01^//A7.19,63.7^2h~66.34,67.01^1*i63.86,66.31^1*i61.81,65.5^2b;61.61^!1=^2b;63.58^!t41^1*i65.5^!)_3^2ay67.62,59.0^#*j^(%wLobos^/"V^#5Azona^@%JDient^-6}59^-_w^0!H^,#G^81w6.34,67.01^//A7.19$#U''$"z)q^'?!^0*(deathskip >> Muere^!\'aparece^!9#^!)VfÁngel^#\oResurrecci^!`8^;(4^'B&^0"@^-Y{5,55.5,150 >> R^"d, al Pob^!A'Pezuñ^!%#Sangr^'`z^@Z38.53,60^e5Pul^+JU9^33CEl tótem Ferocrín^(P+0^3Wea purifica^!!F de Ferocrín^&W4Mull Thunderhorn^/O,^&yo^+"ACampTFP
.^#da^#3GA^/d`^>>J^&O"^&yo^+"ACampT^+"5^!~C^0"!^19Zstep^1!5FP^-+d9.6^!&6,10^!+Dzone The Barrens >> ^%NILos Baldío^(!P^#d7^!&HThe Barrens^!m85,59.15^a&0Omu^"i{fp^!!' Taurajo >> Consigu^!(Iru^"jdvuel^"::Camp^!kQo Taurajo^&#%Omusa^*"t^/bG854^&!O^#d7^!&HThe Barrens^!m85,59.15^a&0Omu^"i{fp^!!'^_#_fly^%"l Bluff >>Vue^!@=C^!qwel Truen^:"}zone^!.p^#"k Bluff^0"`5932^#'6^'(4^"9g^%'!^3"E^!"i Bluff,45.83,64.7^\gKl^!68fTabernera Pal^!!-home >>Establece tu Piedr^!#@hoga^!5yC^!qwel Truen^'"}^'hwPala
.bindlocation 1638^0"`5932^4"F^!"i Bluff,78.1,28.6^a!vHamuul T^"1>de Ru^"ql^%m-86^21"El oasi^!Cz^*,f^%"|Arch^"". Hamuul Runetotem^,"6^`!dTurak|^%vn^,!~6.7,27.3^&1h592^4uVEscuch^!.+llam^)g%5922^21"Claro^#4sLun^'tLTurak Runetotem
.isOn^!"I 5928^A"66.7,27.3^a!eTurak^(m15922^21"^F#@^+"b^7HL89^!7&|c#wLanz^%wB575^"<_Teletransporte a:^.#A]^(-!Moonglad^'94^)"WMoonglade,56.21,30.6^bt~Dendrit^!'i^'%>2^3%3^/#@^&!A3^37%Espíritu^!*,gran os^'*!Dendrite Starblaz^'94^)"WMoonglade,39.2,27.^\/H^#@~^3"c^*Gj5930,1^&"IGreat Bear Spirit
.skipgossip$"3'L$"D&!^!"|^2+,^3"a^'#(^3(3Vuelve^83J^>"@^+'=^!"%BearForm
.h^!8pUsa^10C^!N.ir^1"@cooldown item,6948,>0
.use 6948^05d,1^68~^?'#^,%Y44.29^!7d7^a%=Bunthen^!:Z^09i^!"G^99NBunthen Plainswind
.cooldown item,6948,<^#?*^08w^,!m^"88^,!M$"+/N^'#H^4*U^7)L^#)p600^44<uerpo y corazó^'HO^O3h^1=~7.00,49.82^b"4^"bPfly^-@Z^#%(^:BiTal
.sub^&#437^55i^(Ae2^#dB86^"'N1571^%,WUs^%,J2857^!,>Polv^","una Cenarion] |c#w^!UL|r |c#p^'(7lechúcico lun^!m+^&i=|c#e^!_El^!9p cuando ^!M5zca. ^:.4 ^)!_después^*u>^&u+^-!cl^(2W2152^!"_Vapulear^""@(Realiza 2 ataques extra cada 10 segundos)^&V@Aléjate^#~p^""5eTronatestas^""5w^"2*zo^"?z^&3m6002^%[lLunaclaw^&#qLunaclaw^93GTauren^3Gy9,5^d@yKirge Astadu^!VB^&?t5^!LE^//j^#J~El Cruce^&#qKirge Stern^&NB^2&k^##c 380 >>^#K!l n^!28haci^(""^#&=segú^!Y'd^"_*anece^!H<^&nf. De lo contrario, corres el ries^!nj^%{ma criatura^!EAnivel alto^#Zf^0#c52.26,31.9^c/7ong^)6V^"Ed^3Va^2EE^(*D^%"H7^5V,s Charcas^!-qOlvid^(*konga^0,~^6#i51.5,30.8^b,-hor^).I^""A^14,^5({^!!7^6&B1.44,30^dTGHelbrim^))B48^5A{o^#&Vhong^)K(pothecary Helbri^""L^4"<0,30.3^d=<v^#4Afp^!"6Crossroad^!:;^9S?^/(tDevrak^1U/48,870^6&B1^!~g9.0^bTEJaha^!=M^%9m361^2&9Un fard^!"gpellej^(%pJahan Hawkwing^6.e>>Recoge^!p/Champiñones cargad^!23alrededor^!*t^3*4^"-wManté^!V+máx^!:!istanci^#V/os|c#e Kolka^!j|c#wmientras recoges^!z*setas. So^!dk^",e12-14^+yJ48,1^5"-45.06,22.54
>>Sumérgete bajo el agua^#.+^"V)pFisura burbujeante^+yJ70,1^#.e^(o1^*0e5.2,23.3^&l?^*0e5.2,23.3,4^'l@^*0e5.2,22.0^6!B4.^"#,^6!B3.9,24.4^"!B^u&cente ^)%W^&%`^!83^!8,^*%>^'7p^I#s^5owZamahPickup^moW^6nJZamahPickup^-4F^'mi^')`$"92Q^!6o^04T^56U^&6y7^5b.O^!7;E^!&Mado^(ta^96=^3/G99,29.89^dT9^%eAo Boorand^He3^.0&^'dGBoorand^*I+^*Kp38^#/M^#H9^*"p$",3w^%ybpera a que termine^!9Moleplay^(!Cta es un^'',cronometrad^!#c45 minutos^)(&^!8T^3Ug^.89imer 7,^.8< RP^(Ao3^2'7Boticaria^""a^>8+#sticky^.u/uldronStirrer
+^"!>tás en un^'',^!1iími^"@%tiempo, no te quedes AFK. Se e^"'orá aproximad^!I>e entre 5-10 minutos^&F/^!?<^!'3r^"k.^'d>853$"37k^#'<^#:/^0'/^39q^':6^3S&Un viaj^;[u^!;m^2|9^+%2$"-"1^Qu>^%;o^8Ua^5sL6,55.^\,)|c#fAhanu^('@636^4SeUn viaj^:SE36^3,=Tal, maest^"fQjinete^"3[vient^'#L^!!t^&H)^#2q#xp^!L1<1.5^2"|37.8,59.^b%nEyah^)@?74^3MnPrepara^!6=^"bVla ceremoni^'nDEyahn Eagletalo^"M-^<z[0.93,62.7^b4|Ansekhw^"41rain 199 >>Aprend^!.1us^!'UMaz^",Ydos man^)D7nsekhwa
.money <0.10^"/z << Warrior/Hunt^(&2$"/#E22^!9B^.",Bastone^B!e^Ea428.14,32.97^+@%^)#E28.5^!}C95,^!\?^%LDl Alt^"[|os^'j_s y^!/{a ^![bs po^#!ulas visiones^*5y^5,?^)#E22.82,20.8^bMW^!1z^*Lk3^3(_^@2'^"!:^0&4EndGuide^#77quipa el^%t-145^!acCucharó^!D(caldera]^"dW5340
.itemStat 16,QUALITY,<7
.itemStat 16,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<10.1
.itemcount 534^%Gj^>~C47^!i{221^qit^#h;^1y:^Jg~^3j60.4,29^c_'Rahaur^!uI^%pP7^4|~Busc^!i,la cartera perdid^(~y72^341Midiendo fuerzas^%Cbenemig^'3Q^#!L
.dungeon RFC^-3B$",m2^'4~^4(c^A3w^'4;^31h^%Gicon^"Qk^*kL^%%p!^E3960.0,51.^bsvCairn^!N"^##K775^7be^9?&^"!5 Bloodhoo^'wU$"K"O^7be^9:F776^3dzos ri^"Aq la Madre Tierr^'7'^"!5 Bloodhoo^'wU^,"O>1.49$"8"<^7be^S'U^%)F$#m,2^*3`HidesTurnIn
.h^!dIUsa^1Nu^!=-ir^*h<^0~|>0^"2n6948^/N,,1^,y,^#My^*)J$"C{0^)kE^%IU^/o-al^*I.^&Ju^2#H<0^@"n^"<t^*%-$"+j:^'&}^4oL^7%m^0hF^7"UZeptoUC1^":;Abandona cualquier otr^'%y^"T-ngas^#_*^="U^&\U92^'vP Trinquet^"\4^1(;^'Ju63.09,37.1^b;jBrago^%qKRatchet^>q5^'!Y^%#TBrago^"Q?^="6^!!nDurotar^(!fDurota^0"<^#\Y^%"z^"!=Durotar,50.8,13.8,40 >>Sube ^!#wTorre^!,8Zepelín^"'I Tirisfal Glades >>Toma el zepelín^%jwos Clar^"17Tirisf^+'Kirisfal Glad^#Bv^(G'
#optional
.a^""j 1505 >>^&"k^)M;zzek, el veterano^)U51505^-G,
#op^."+49^!{=^0!nCamin^!&Udefensa^*!E498^.!5^#(3^+"M,61.85,52.5^b+tAusti^"2orainer >> ^%KAtus hechiz^""kclase^&2"1818 >> ^/1n^'';Dillinger^'Fcusti^!k.Mon^0wJ1498^.!5^#(3^+"M,61.71,52.0^\'s^"pe^&f!a Rene^!5-^#eg^!g`^9eZRémol^0k-^!!S^,5j2119^D#"58.19^"j"^b`C^%#Z^(1!^%%&^00k^2#g^'%-9^3%!Ulag el Cuchill^'<mDeathguard^)#\^[#859.16,48.5^!Iac#wHaz clic^"O# calave^!!0l suelo. Esto invoc^"dg^"sdeUlag.^#sdMátal^!Fi^&s71819,1
.mob Ulag the Cleave^*d%18$"Q'F^!%2^1c/^.#v^&%<2^!VM^9*wCole^)tA^:#[C^)!Q^/.+^"1/^##%ClassQ^8)k2^!vZ^bd0Colem^*6~182^4uQ^'%QCole^)tAColeman Farthing^)!-182^=A:PorttoSilvermoo^&:&^02`0,65.06,2^!_q^!67Undercity^%&<^!\zEntrañas^(5JUndercity^<8(PorttoSilvermoo^%:&Undercity,62.0,11.3,^!+i^!6Vlas escalera^'51^,73PorttoSilvermoo^%:&Undercity,54.9,11.3^#69Silvermoon City >>Use^!(4|c#pOrb^"q,raslado^(;#Paladi^%:&Silvermoon City,91.19,36.94,-^%6zSilvermoon City,91^!_~8.10,-^bVVIthelis|r u^!!&Ossel^#)%^&7L^<7B^%3jtheli^'fsOssela^"k-^(9o^##{^&a~]=])
TS.Guide:Add([=[

#tbc
#version 7
#group Guía TBC (H)
<< Horde
#name 10-13 Mulgore
#version 7
#subgroup Horda 1-30
#defaultfor Tauren Shaman
#next 13-18 Los Baldíos
]=], [=[
step
#xprate <1.5
.goto Thunder Bluff,60.0,51.7
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |c#fCairne|r
.accept 776 >>Acepta la misión Los ritos de la Madre Tierra
.isQuestTurnedIn 775
step
#xprate <1.5
.goto Thunder Bluff,37.8,59.4
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |c#fEyahn|r
.accept 744 >>Acepta la misión Preparación para la ceremonia
.target Eyahn Eagletalon
step
#xprate <1.5
#sticky
#completewith ThunderBluff
>>Mantente atento a |c#eAullido Fantasma|r. Despójalo^""eobtener su |T134358:0|t[|c#lCap^"#Hmarca de d^!"Vo|r]. Úsala^""einiciar^(#!
.collect 4854,1,770^(&S0^3&Fa capa del d^!"Vo marcado
.use 4854
.unitscan Ghost Howl^1"6loop^#%EMulgore,31.7,28.2,0^#%EMulgore,30.2,19.5,0^#%EMulgore,31.7,28.2,40,0^#%EMulgore,30.2,19.5,40,0^!!Zt^"!EHechiceras Vi^!!JFurioso^*!/as^""eobtener sus |c#lPlumas azur|r^!!Zt^"!EMatriarcas Vi^!!JFurioso^*!/as^""eobtener sus |c#lPluma^!&)bronc^!,N^%(n 744,1
.mob +Windfury Sorceress
.^%(n 744,2
.mob +Windfury ^%!sh^1%S^*(nArrachea^*""erodeadore^#,!s estepas^+((^4!GGarras|r
.^%(n 861,1
.mob Flatland Prowler
.isOn^!+e 861^!%S << Tauren Shaman^1+K^%#942.5,13.8^"%v5416 >>|c#wUsa el|r^!'e5139^!'ZTótem^!+~impieza Ferocrín] |c#wen el Pozo|r
.^%(n 760,1^2%Sabel Arrachea^2%@52.6,12^0%#52.6,12.2,9^/*<48.6,16.1,9^/*<51.8,33.8,9^/*<56.2,32.9,9^()|^#.7rra'Chea|r (Kodo grande y negro)^;-|c#lCuerno^!({|c#wPatrulla en sentido horario alrededor^!,'norte de^%!5^+"876,1^(+dArra'^!!c^C+J43.78,10.96^.!=43.78,10.96,9^0*<9.62,13.35,9^0*<7.12,16.84,9^/*<44.57,17.39,9^/*<48.70,20.85,9^,)|$"H&>^9.,next
.zone^+8F >> Regresa a Cim^"3=Trueno^!!&$";:{turnin^#9QEntreg^H9E^#6U^"9e Bloodhoof^!!&$":8[turnin^#76Entreg^z7*^2&h1.3,80.9^a#&Melor^("8861^7%Jháb^#%/l cazado^'=886^39SSergra Espinoscu^(#vMelor Stone^!#\^%>oC^((Q^0!4#optional^3&i1.3,80.9^a#&Melor^(=986^39SSergra Espinoscu^(#vMelor Stone^!#\^.>o^A(!WildManeTurnIn
.sub^!-E222 >>Viaja al Poblado Pezuñ^!@?Sangre^6(*^&/c6.75,60.2^b)zSkor^*)/^!?I^1&S^9?1^#!qSkorn Whitecloud^).#770^,7y^:7a8.53,60.40^b#;ull^)).^!"A^1&Sa purific^#(_de^'6W^'!tull^%#Thor^"(+ <<^A7h8.3^!0015^a#=Narm^!"Prain 547 >> Aprende tus hechiz^"11clase^&!jNarm Skychaser
.xp <12^#<: << Druid^:!>8.4^!006^b&wGennia^!"Prain 893^!KKprende tus hechiz^"11clase^&!jGennia Runetotem
.xp <12^#<: << Warrior^:!>9.52,60.58^a#=Krang^!"Prain 7384 >> Aprende t^:#A^!!A^).i^."mHunte^;"S7.81,55.6^b0@Yaw^'!<14281^*!.^:#AYaw Sharpmane^0"oHunte^;"S5.50,58.4^P8B|c#b^&!O|r^"!Fennah^%?'bCompra^#C%2384^!BvPerdigones pesados^!BPba^!;, ven^!>V|r << Hunte^!:O^"Kk2519,1000,764,1 << Hunter^&#-K^!"N Hawkseye
.itemcount 764,<80^"0d^56n^#Gl^,3w^CCe55.14,60.6^/OY51^!#G9.23,5^0F<3.00^"2g,5^0F<5.14,60.65,5^0F<7.47,61.26,5^0F<9.65,62.40,5^!Aglin^&D:,51^!#G9.23,53.00^"2g,55.14,60.65,57.47,61.26^!+F5,62^e0,orin^/Dza lo largo^#8-mino orienta^!/=^%QK6^3UyLos Ventura y Cía.^(!B5^2!6Supervisor Saltatuercas^(Iv^!"! Cloudstalker^>:7Fizsprocket^,#z61.51,47.29,20^'9S^!Bnin^!98los Ventura y Cía.^CEe^&Kqlo^!FMeTrabaj^'G*Ventura y Cía.|r y^!!g^!FMeControl^'G*Ventura y Cía.^,N1^'S\Venture Co. Work^"(K^&N+^'S1Venture Co. Supervisor^2[~oftcore^%'5Fizsprocket^,#z64.95,43.33
^":|^!PW^!'Fna y pégate al ^!?:derecho/este. ^"#wl^!#:^4';^=blc#lSujetapapele^+L9765^%"`^5';^0!nhard^O!T^":|^!PW^!'Fna y pégate al ^!?:derecho/este. ^"#wl^!#:^4';^=blc#lSujetapapeles^&(o¡Ten mucho cuidado! Es fácil atraer demasiados enemigos en esta mina y es difícil escapa^!A:^("?5^%"`^H&)^02Q61.35,47.5^/2461.35,47.55,2^/2460.10^!8O4,2^0249.50,48.21,2^0249.68,48.85,2^/2460.14,49.14,2^/2462.01^!T<4,2^/2461.89^!8O4,25^)Yc$#1*g^02Q$#W'3.xp 11+7150 >>^"*=^&(ahas^!*:canzar 7150+/8700 de experienci^E_F$&,87^&N~^4\_^2;j^&N~5^3Ns^w;2^"c.^%TK378 >> ^&T=Campam^!qATauraj^9bQe Barrens,44.45^gMIOmus^!J;fly Crossroads >>Vue^!!FEl Cruc^'E'Omusa^*N..cooldown item,6948,<0,1^&TMskip 38^,A@>1.49^2c=^0W:47.00,49.82^a"CT^"(_^G#bTal^"ib^!"Z^(%k^4#"^5"e^*";Hides^%\0hs >> Usa tu Piedr^!@/hogar^#~?r^*#H^0"~>0^"tO6948
.bindlocation 38^8"h^":'Hides^%\0^.%p51^!/P9.0^b%QJaha^)Z663^5(M^%iFcon Jaha^'UuJahan^!H9wing^""P^/%q^"*_30.8^bhVThork^)f671^2HMInterrup^&_Tlos ataques^&H[5041^4HMministr^%qT^/(*hork^8"-62,30.9^b0JDarsok^&/_Está^#?zc^"oh la tor^"v!^&f27^2HMArpías saqu^!q|as^&"DDarsok Swiftdagg^2-N^0"'2.23,31.0^b0J^"en^*iL^4_{^1kj^%#\^!qb^0O"a amenaz^&LUzancud^#tclan^)kY^#kjDarkt^"0L^)wb^#+D$"-"Q^%#\^!qb^0O"a amenaz^&LUzancud^#tclan^)kY^#kjDarkt^&e(^3&993,30.3^b/0Gazro^!\{^&#\9^2#PRapt^!>lladrone^'#)Gazro^")*^)d|^05ause 4926 >>^!Jwoja e^!K;pBarril Vacío de Chen|r^!;8suelo y comienz^)!c^#+'Si no e^!*|disponible, lo conseguirás más adelant^!*`^%_44926,1,819^'!y19^!bF^.!gEl barril vacío de Che^.k!^0#*5.86,19.9^b0fKran^*;&29^!di^3knllamad^"n-fuego^&!y152^6%-llamad^"n-fueg^'muKranal Fis^"Hd^)!-^55aDurotar,36.74,57.78,1^'CaDurotar,36.63,58.15,8^&C`Durotar,36.63,58.15,8^&C`Durotar,36.77,58.98,8^&C`Durotar,36.85,58.32,8^&C`Durotar,37^!Bt8.13,8^&C`Durotar,37.86,58.18,8^&C`Durotar,38.0^!Be79,8^&C`Durotar,38.93,57.54,8^&C`Durotar,39.19,57.90,8^&C`Durotar,39.16,58.56,1^!F@Sigue ^'A<subiendo^!"'ontaña^#F.^!4#elf^&1/Ten^%P7 de no c^"O}^!"'ontaña, ^'A<es muy est^!QT. Podr^!0;morir si ca^!PM^-!I^"7?CallofFire2^#!(^(%152^!&g3^b:`^""[^%)t^#)0^P)d^3dI^:(sTelf Joolam^.sA^"!'^)*~61.4,21.1^a*eUzze^!9t^#)s150^4F;Uzzek^!"(veteran^():498^2),C^""!de defens^'0LUzze^"8>^*s<^(KD^(#L34,28.^(Ln^)#L1,30.76,4^0-a^(!@4^0-a9.11,26.46,4^0-a9.39,25.05,4^/-a40.00,24.06,4^/-a42.51,24.29,40^'Y[|c#eLomorrayo^,`|^#>Z^'`e^"WzEscama^+c@1498^%W>Lightning^!C4$"C%J^""F^0"{^0".^&&;02^2"CThun'grim Vista^+%g^"!o]=])
