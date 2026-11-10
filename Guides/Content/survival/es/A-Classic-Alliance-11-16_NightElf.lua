-- Tempo Suite · guía de subida de nivel. Licencia: Guides/Content/LICENSE.txt
local _, TS = ...
if TS.Guide.lang ~= "es" then return end
TS.Guide:Add([=[

#hardcore
#classic
#tbc
<< Alliance
#name 11-13 Costa Oscura (Elfo de la noche)
#version 1
#group Guía de Supervivencia (A)
#subgroup Guía de Supervivencia 1-20
#next 13-13 Loch Modan (Elfo de la noche)
#defaultfor NightElf
]=], [=[
step << NightElf
.goto Teldrassil,56.25,92.44
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |c#fNessa Cantosombrío|r
.turnin 6344 >> Entrega la misión Nessa Cantosombrío
.accept 6341 >> Acepta la misión Las presas de Teldrassil
.target Nessa Shadowsong
step << NightElf
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |c#fVesprystus|r
.goto Teldrassil,58.39,94.01
.turnin 6341 >> Entrega la misión Las presas de Teldrassil
.accept 6342 >> Acepta la misión Vuelo a Auberdine
.target ^'"p^/#j#completewith WashedA^;"d^n#Ufly^'!4 >>^!!<a a Costa Oscura^&!*^'"p^&#j!^&#a#map Darkshore
#completewith next^#"dDarkshore,36.71,44.98,5,0^#"dFelwood,19.10,20.63^a#VGwennyth Bly'Leggonde|r
.fp^'!4 >> Consigue la ruta de v^!!:de^0!4Gwennyth Bly'Leggonde^/#j^-%6label^,'F$"2#E^#(T352^!,.^0(Darado^D!Q^7%@label^,'F$"S#i^#(T352^!,.^0(Darado^M!Q^,%6^.#K27^!#O^b3>Laird^+2A^!.N^0/.^7.7Laird^!!T^F+<^(!,27^!#O^b3>Laird|r
>>|c#bCompra comida si es necesari^!2Bvendor >>|T133918:0|t[Parg^!(hlodo boquilargo] |c#wes muy barat^"2B^"!sLaird^!!T^E+-0,43.78,5^!,!iaja escaleras arriba hacia^!"cManiveo Zumbang|r^!!T^>(<51,18.97^a%M^/!7^%)<983^57L caja mecánica 827^&"IWizbang Cranktoggl^(+QWarrior !Rogu^C1(7.12^!!i616^a%MAllyndia^-#cagu^2#J^#"GAllyndia^!!&^,"6BigThrea^0"#7.04,44.1^b*>Shaussiy|r
.hom^!5(Establece tu Piedr^!4ohogar en^0,TInnkeeper Shaussiy^&%a^#%T/^!%J/Paladin^/"&8.250,41.008^a!eKurdram Rocamartill^""Yrain 258^"=Qprende Minería, lanza Buscar minerales
.skill mining,1,1^&"UKurdram Stonehamme^"(+ << ^#%T/^!%J/Paladin^/"&8.191,40.93^b+SDelfrum Barbasílex^!"Wrain 2020^!&Mprende Herrería. Esto te permitirá fabricar p^!'q^!A'afilar de +2 de daño para tu arm^!%4s cuales son^!/vpotentes.^.#?^-!eT^*!8crear contrapeso^!A'+2 de daño para tu arma, los cuales son^!/vpotentes. << ^&#-^"#ublacksmith^-#k^%!|Flintbea^#/Z^K'225,41.199^a"cThelgru^.%g^**7un|r |T13470^#0@ic^!06^!%#^"0"ba|r^!"#Thelgru^/%gcollect 2901,1,9144^(#f^&!Z^-*N^1#_844,43.4^c1,Tharnariun Espinarbolad^!!D^#2q2118^32gTier^!4jpestadas^&!*Tharnariun Treetend^#*E^4=Z^-/E^%4%22.24,18.22^b#=erenthi^!DH^&2q^4;KLa exten^"2Td^!A2amenaz^'C|Terenthi^"Cg
#optional^b<Yubber Blump^&Mz^*;8096^!C&31^&"m11^7On familia y la cañ^!3npesca^'?@11^8MJ familia y la cañ^!3npescar
.itemcount 12238,6^'A0ubber Blump^15_RabidThistl^%:/^('\5.88,47.01^&B{^*;850,53.30^&B{^('\5.72,55.84,0
>>Mat^!:[eReptadore^!,Gmarea pigmeo|r y |c#eReptadore^"-zrrecife jóvenes|r. Despójalos^",7obtener sus |c#lPatas^%)AwPuede que^"5~ites entrar al^"6,^!,6en^",Qrlo^!)i^%%@ 983,1
.mob Pygmy Tide Crawler
.mob Young Reef Crawl^4+@^,@&8.81,26.69
>>Despoj^!&D|c#pCriatura marina varada|r^+!{lo^"!iHu^%2Ccriatura marina^".>^"%>^!GJ,1^&0zDruid^,%Bend^#!ZSube^!/&6065^!.zHerborist^!4?] al 15. Recoge 5^"/&187^!.zRaíz de t^!+p]^"!/un^'&Afutura^*.>449,5,6123,1^@@;22.39,29.45
>>Descubre el Campamento Fúrbolg (Corre^#@Yel tótem y luego aléjate)^*'l^%%?^%0}^;+)8.47,57.92,5^2*;9.79^!Y73,5^2*;8.86,60^!*%^2*;8.47,57.92
.use 7586 ^"#wUs^!4QT13433^"#dEsper^!<}de^(1J^#Gmn^#4~c#eOso cardo rabios^#45^#%I2118,1
.unitscan^"+* ^#+# Bea^53W6.53^!*@9,5^'Ni^**O38,55.96,5^'Ni^**111,54.69,5^'Ni^+*19,47.35,5^'Ni^+*O3^!*@9$#p)v.xp 12-355^!A!^!#qenemigos hasta^!"Ate falten 3550 punt^".-experienci^%"%l nivel 12 (5250+/8800 experiencia)^"!'^=NK13,21^"#yHaz clic en^&.k^.L\|r del suelo^&4v^#L}^34d^0L_^!!&^-9Nera/som^0Y+3,21^"#yHaz clic en^&.k^.L\|r del suel^'h.100^75P^,L_41^9+h^3YD1^'(j$"2Y#^#&F^%`Z^1\6^#`=^##Q46^#LS^Y`O^<2Y1.63,18.15$"!BK^#&F^%A?^0&8^0A%^&AF3^4A<La limpie^".pla infección^P@o$",@'^&,@^5'l^:DI^&Dm^!`#^LD_^%'H76^4'>Thundris Tejeviento^(Fj^*D#^YZw45,40.50^bPfalmon^!dD^&aT^!4V^#J:tan^!0E^!5#3634^!4wFaltriqu^!_omarrones pequeñas^"4Wcomo^'00^&0B^"J:^#5&2382^!4wFlechas^"Nwdas^"4Wo^#5&2384^"J&erdigon^!"8sados] << Hunte^'`i^##*^C3C98,14.4^b#o^1&)^('w^%&C^1*i^2&(^%'05^6*5s herramient^"Uqlos Altonat^'-A95^4JWBashal'Ara^))\^#&'Windweav^(Y?^1@<^2%342.97,45.47,1^17~43.50,45^#djc#wEnt^!5e la Cueva Lechúcico lunar^!5Sast 1897^!#E^#@u el^%(/85^"E2Polv^"m%una Cenario^'@C^#6b^'dal^.!= dentr^"m%a c^!!C^!9finvocar ^#VPeGarralu^"FPuse 15208^,"b^\"<^!A%1520^!%0^!:H^"=IGarraluna|r. ^'&@el^!&7Espíritu de Garralu^"FPskipgossip^(;F600^!Z0mob Lunaclaw^'lTunaclaw Spirit$"IqY^#*E634^4oKRegreso a Ness^'Vm^'sA^+"H^Cs5^/{g^+Dk36,45.57^b!oCaylais Plum^!#@^!(&fly Teldrassil^!qauela a Teldrassil^&"iCaylais Moonfeath^()Y^&"D^"",Teldrassil,56.25,92.4^b!oNessa Cantosombrí^)6j634^5=vRegreso a Ness^'VmNessa Shadowsong^H'5^)#*5.889,89.456
.zone Darnassus^!iIom^!EQportal morado a Darnassu^'7C^,+tnassus,35.375,8.40^b=fMathrengyl^!*@^#Ko^%!o^#A~^0!`Cuerpo y coraz^";Draine^!5[^%k2tus hechiz^#SVlas^'p4Mathrengyl^!K=walk^0#D^%gT^1'#^atfrias'ta Rugefi^"e'^%&Fnassus,58.72,34^!Sz^N#Q^&!MBladesing^9"h^`"5Ilyenia Fuego^&+6^'04 11866,1^/!:7.56,46.72^'u667^)#Jel us^!2`Armas arrojadiz^(hGIlyenia^"*Pir^'|Z$","[yell Ciel^")"^!09^0!865,44.49^!)s^';Vun stack de^#3a542^"STCuchillo^(#mos cortantes]^'`F3107,200^)'D^!"+Skys^!.%^/#CPries^(2h^%,:7.90,82.^c2'Jandri^!!y^N'pJandria^/#C^"C*>>^&:=el Enclave^&99^a"sSyur^"63^-,B1.84,16.69,^+g(^%,:7.00,21^T'vSyurna^/#C^#EC^+)}star^/&o40.377,8.5^!eQ^_&Kocast^"QG^N%[ocast^%P+^03Yh^!2tUs^!|`^'>shoga^#hfir a Auberdin^%P+^B8o88,44.10,8^38<01,43.77,1^!Z1Viaja^#e&^!77erellean Zarpablanca|r^##\muell^#P+^1_t43,43.708^b7yerellean ^*"Q^'H*6^4?QUn amor etern^'W?^'!+White^!AL^;#s1439,32.432^!!w44,1^!PN^""oal final^![z^""=,^#jesalta^%c<^AK"3.6^!\N^!;V^,o'Tortug^&nlesqueléti^!"H^2nWRes^#aOtortug^2n04681^:k{$"\Zs^%`d^8a+^>`> <<^%5~/^#Uu^,e!^5&v$"!Ff^&TH^(4>40^%T-918^"K:arg^"JDodo boquilargo]^0E-^1UZ708,43.431^["*^"%0fCentinela Glynda Nal'She^)'u481^4VmEl cristal roj^''>Sentinel Glynda Nal'She^3%n^#wC^"Tk^%=J^&bO7.70,10.0^b)1Asterion^&ZGSigu^!<scamino a^)Tl^&ZGEvita matar a^%*`eGrells salvajes^!pfa^%*`eDuendes vil|r por el camin^)C!^#U)^0'|^*Tk^&U0^4`W^1TkAste^!6E^2#_44.78^!8Z1,4^1v'45.43,39.15,4^1v'46.30,39^!0,^1v'47.36^!0O6,4^1v'44.80,36.9^5!g^'!p^%y'^5%v^9%Z^Aw.endien^"b@^(uz55^%TWWild ^!%k^"TUVile Spri^&7f^:h[^w'P^'%+^!#J^F#y6^j#I5.88,38^!C,^4"*76^!"23^6!f69^!/Q^5!B5.07^!!&6^)~~Sátiro Deth'ryl^;&s^"/DlSell^!0tp^"=2^!IU antigu^!+)^(&:^!I<mob Deth'ryll Saty^Bn_$"%%>^!"c^F#1^"Hm^P"[^+2dTysha^4,M^";a^!vnr y bus^!6aVolant^!gBzancud^!6?l bosque|c#e cercan^!eI^('K^"!Oón^%!E^)!<^;,f^!&kCarne de^%!E^"&E^"K75469,5^"&3Foreststrider Fledgli^#YP^%3c^""+^.'k0.30,59.7^\l;^.5:^!"+ Fil^!OK^)?_5^4?N^!}5íd^!C#Ameth^+"V^&44^!"+^!N'bla^&yk^+"8heLay^/-F^%i}s maldi^!k@,^(-!^%i}s en pena|r,^*-#^%i}s gemebund^!d8^>,cReliquia^-2?8^%,?Cursed Highborne^#2,rithing Highborne^#2,ailing Highbor^%Hm^0k(30^!SE0
>>Haz clic e^!*spLa instaura^!}&^+#G^,,O3^:Av^&+h5.6^".H1
>>Haz clic^#mz|c#pLlama^#,Y^+B,957^4Av^%&I^""\^,+n5.98,40.62
>>Haz clic^#mz|c#p^4#P^,,O3,2^4/,1.91,57.92,5^2-{1.81^!&'7,5^2-{1.98,62.13^4!B2.92,62.50^4!B^'&T^7!B^j!n^4!B2.92,62.50^4!B^*&T^c)M$"v(e^;%Y3.2^#4!^?*4$"#22^&6s^5nT^50f^00)^"5}Final^=5Bnorte$#94|^9K)^"5}Final^78&,6^(U"^*DH^?F8^<"%^/<,^v>!^!<N^<<}^5AU34,49.70,6^5Gs8,45.24,6^4,W73,45.67,6^4@G34,49.70,6^5Gs8,45.24,6^4,W73,45.67^/+qLechúcicos^"?/es^?*cT132832^!OJ|c#lHuevos pequeños|r]^%&1ubirá^!Uknivel^&OV71^"h<ocina] |c#whasta^"!8 10 más tarde usando^#!2^>!n^&)v6889,10,2178^!qqll cooking,10^%/tYoung^!.:kin^")fRaging^!.:kin^")fMoonkin Oracl^#/@Moonki^5%|2.014,33.796,8^1#%38.717,33.659,10^4G)254^!2:55,10^42s216,50.191,10^1#%37.662,49.162,10^4G)254^!2:5^!gPc#wTen cuidado^"-P^#"SOsos cardo^!1@turde^"PJ^,*|^)+I$":*`^0&:109,41.170,5^3%(512,41.6^ctcGorbold Man^"y~cero|r
+^#`W|T134059^!(CEspecias suaves]
>>Usa la^")v4059^!(CEspecias suaves^"(zy tus^0(Nw^0(:^!(y^!""hacer ^#(:a las^!gOs hierbas. Haz esto ^"(salcanza^!WU^&(lde ^")"^#zu^.'g^%bporbold Steelhan^9_s,40^`EE^!-_lanndarian Arrullanoch^!i:^#J02178^3J&Guis^!&;^#(T^&3C2178^437Guis^!&;^#(T^-"\<^*"JAlanndarian^"v0so^-KloolsT^!3@^<lv9^!j[4.4^'|KThundris Windweave^!a?^[!bThundris Tejevien^!>:^(3C8^69ps herramienta^!/3los ^%=d^*Kjend^/"'2.417,43.809,1^2'P2.417,43.809,0
.zone Wetland^!zWTom^!>_barco al Puert^!&_Menethi^&>}ub^!>o^")s^!{B^#+.5966^"l8rimeros auxilios]|c#w^!"Bras esperas el barc^(>ePuerto Menethil|^#Y@^"!N^#!(s,9.49^!Q?69^b-0Shellei Brondir|r
.fp Menethil Harb^!lV Cons^!>sla rut^!?Mvue^!Z)l Puert^!&_Menethil^'AHhellei Brondi^%Y@^5m|^#!(s,5.485,64.1^!\# >> S^!t+de^/tF y nad^%w|el punto marca^!/6 la rut^#i>^"!N^#!(s,2.433,78.689,-^%n}Ironforge,17.089,83.373,-1^#(4Ironforge >>Utiliz^"\1ervicio automátic^"b-ersonaje atas^!!T^!0bir directamente a Forjaz. Tend^!;;que desconecta^%~[lugar^!!qvegar al menú de ayuda en otro personaj^&{:desplázate^#!jabaj^&00utoayuda^"09^%O/tu personaje y muévelo. Si no puedes desatascarlo, omite este paso^%!qa lo ^!s%^"!Os montañas^#!jPáram^"y_Pon^!gd
.subzoneskip 809--IF Gates
.subzoneskip 2257--Deeprun Tram^"(4skip Elwynn^#4:^"(4skip Stormwind City^(!:^&'K^(!:Westfall
]=])
TS.Guide:Add([=[

#hardcore
#classic
#tbc
<< Alliance
#name 13-13 Loch Modan (Elfo de la noche)
#version 1
#group Guía de Supervivencia (A)
#subgroup Guía de Supervivencia 1-20
#next 13-15 Páramos de Poniente
#defaultfor NightElf
]=], [=[
step
.goto 1415,44.720,49.200,60,0
.goto 1415,43.162,49.946,60,0
.goto 1415,42.564,50.884,20,0
.goto 1415,42.363,50.812,20,0
.goto 1415,41.682,50.232,20,0
.goto 1415,40.959,50.142,20,0
.goto 1415,39.818,51.078,20,0
.goto 1415,39.778,51.615,30,0
.goto 1415,39.505,52.636,30,0
.goto 1415,40.160,54.451,20,0
.goto 1415,40.505,54.507,20,0
.goto 1415,41.370,57.126,40,0
.goto 1415,41.988,59.434,30,0
.goto 1415,41.342,61.214,30,0
.goto 1415,41.309,61.938,20,0
.goto 1415,40.545,64.111,30,0
.goto 1415,41.066,65.878,20^0"B9,66.26^/%.41^!&[66.99^/%.41.625,67.689^)!BStormwindClassic,4.493,29.15^*#+StormwindClassic,10.336^"#W6,1^'!@StormwindClassic,7,45.471,1^'!@StormwindClassic,5.560^!%u25,1^'!@StormwindClassic,13.669,74.499^)!dWestfall,42.024,70.980
.zone Westfall >> Si el sitio web de servicio de personaje atascado no está disponible, nada hacia Páramos de Poniente
.zoneskip Ironforge
.subzoneskip 809--IF Gates
.subzoneskip 2257--Deeprun Tram
^(-v^&#S54.28,9.26,5^0#`55.12,14.64^))j^&#S56.36,17.81,65^&#_Elwynn Forest,23.24,77.^&#>Elwynn Forest >> Corre por la orilla y dirígete al Bosque de Elwynn. Ten cuidad^!"jno atraer a muchos |c#eMúrlocs|r en la costa ya que hay algunos que patrullan^B!v^/!B^(!v^&%% City
^(-vElwynn Forest,36.809,72.429,10^8%/69.961,86.583^##<^&%% City >> Corre^#"5Ventormenta^B!v^0#E^("u^/+l5.724,65.401
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHab^!%<n |c#fKeldric Señalo|r
.vendor >> |c#bCompra|r |T134830:0|t[Poción^!*4anación inferior] |c#bsi^.)j|r
.target Keldric Señalo^B!F^0#E^("u^/+l7.816,58.33^*.d^/"=3.301,62.103^:->63.047,65.744,1^''2^/"=6.276,62.135
>>|Tinterface/worldmap/chatbu^?&oDungar Tragolarg^!&;f^))}^!(Wnsigue la ruta de vuel^!+`la Ciudad de^+(H^#%/Dungar Longdrink^v#u61.149,11.568,2^9!k4.0,8.1^%,a^&#i >> Entra en el Tranvía Subterráneo. Toma el tranvía a Forjaz^\#u>>|c#wSub^!,&Tranvía una vez^!*sllegue. Baja en el otro lado y busca a^!&NMonty^"+8el andén central|r^#"#Lanz^%+w6221^!+jInvocar abisario^!+Dwy^#+v52^#+lCrear piedr^!&vsalud^!+Dwmientras esperas|r << Warlock^a(7^#!,
.accept 6661 >> Acepta la mis^!+QA^#27s ratas d^)"zs^(#/^&&K^!!,^_&2use 17117 ^"""Usa l^%+w3942^!+jFlauta cazarratase^!+Dw^!1-s|r^!1=Ratas del s^(#/|r
.complete 6661,1
.mob ^%46Rat^a"d^f&iturnin^&%vEntreg^W%gimer 11,^F%W RP^)&!2^3%pMi hermano Niblis^l%-#^%"*with next^#+K^&!W,77.0^!D.^:+*^#*7step^#&zrior^#+K^&!W,70.774,90.279^b&muren Pico T^#2z^(+{1680^3%LTormus^""@hond^'2sMuren^"1?pike^)1z^'"!55.491,47.75^b9MGryth Thurden^#3c^*"V^:3K^%01^#%"Gryth Thurden^>"948.640,42.488^a!fTormus^""@honda^('11680^4'!Tormus^""@hond^'2sTormus^!(k^"#c^"#6ah^.")25.800,75.500,-1^.!224^!S'74.600,-1^.!223.800,71.800,-^\&Iu^""KSubastador^'%%^!4.^">> los sigu^!GEs objetos pa^!)A^!!|^!GMmisiones más rápidas en Loch Modan pronto
>>Esto te ahorrará tiempo^%C@no necesitarás correr^"4Yndo enemigos para matar. Omite este paso si prefieres no c^!>=r^!Gd^!#.1343^#/jIntestin^"GNjabalí]^!#.134027^"3Earn^!D2oso]^!#.134437^"3pcor de araña]
.collect 3172,3,418,1^*!73^%!)^*!74^%!)^&(NAuctioneer Lympkin^&(NAuctioneer Redmuse^&(NAuctioneer Buckler^),iDun Morogh,53.305,35.112^#OQ^!/PDun Morogh^!NMal^(*|^e3uRudra Semperámbar^(CCRudra Amberstill^#'ADun Morogh,56.503,47.923^*GPDun Morogh,60.1^!V9^)L"Dun Morogh^!A08^!Yb851^&-\314^3-MLa protec^%C}l rebaño^<0-Dun Mor^!"=2.^!`t3,14^2"M2.^!"44,10 >>^!A+esta part^!(Vla montaña^4&H62.6,46.1
>>Mat^#@BeVagash|r. Despójalo^")vobtener su |c#lColmil^!JB^";oEst^'!oes difícil. B^!@Eun grupo^")vél ^!IL^"*@ario^2)jno puedes encontrar un grupo o derrotarlo en solitario^&?{Mir^!B-vide^!0qabajo a^!+Yde intentar^")p^"@AeVagash|r. Se puede^!)Eleta^!@4solitario^!#tcualquier clas^!I:^&:k314^%:\Vagash$"J%U^,*:^#5~^#*#^05m^f)f8.614,54.643^bS9azan Mogosh^<QA3968^"P{an recién hornead^"FI^"PN^'&7^&Earior/Rogue^:Q?3968^"P{an recién hornead^"FIb^%FB2815^!/BLeche fría como el hiel^"FI^"PN^'&7^"Ea!^#7D !Rogu^'-iKazan Mogo^d"Pel^"9Aen^!96Mehr P^!L;sa^!@k y el^#9Apervisor Petrocejas^(@h433^302El^"e?dor públic^'J&+Senator Mehr Stonehallow^3''71,55.969^&0>43^4DK¡Malditos troggs!^0''9.084^!bN30^&!}+Forema^!?~nebrow^-=b/Paladin^##g^Z!`^!Swank Cortefiel|^%=O^)&}9.324^!?Z56
.train 2575 >>Aprende^"Y870^"#=Minería]^-=b/Paladin^%#gcast 25^"A}^.T!02^")d^!2`r minerales^"!B^/"670.7,56.^*h\^("/70.62,52.39^)W?^("/70.7,56.4^%3k|c#eAplastac^"JYs Come^"S3s^!'P|c#eCascahuesos Come^"S3^!'0^&/u432^%/h+Rockjaw Skullthumpe^)/y433^%/h+Rockjaw Bonesnapp^%9T^d(T^3'C^('N^6'k^&-y^#%_^0-g^1%B^7#j^>+0^%!t^!-"^0!f^y,g^3'A81.2,42.7,4^2&V83.892,39.188^&!=Pilot Hammerfoot^d#BPiloto Podomart^#9-^&+h19^6-!piloto perdid^#38>>Haz clic^#[=|c#pCadáve^!ACenan^!T|^.&P9.672,36.17^'3{419^4!jEl piloto perdido^'+i^!\}^0#!Ve^!gYa^%!;^%"V^(?hSarnagarra^@?TGarr^!(z^."%8.97,37.14^)*u17,1
.unitscan Mangecla^"0N
#som^=%n>>Elig^!@=daga, úsal^!U9la ^!W%iz^!<(^!wWst^"IQ^!??gas^!d#espad^"P(endedo^!5+^+4y$"0%B^&!a7^4!TVe^!gYa^%!;^#96er^"HB^v%-^#E_^#&(^%i(64^"iE^"6)g^!%9artes^!)f^"e%^!<-tu recompensa. Equíp^#%stu^"%isecundaria^";f^<%(^>,H^U"a^@?i84.4,31.1,25 >> Vuela a^(Pc^<?p^'Pb,24.134,18.20^bVbGothor Brum^!Y+^&=1|c#wV^!5;y re^!'\^.;v^'WJothor Brum^"W5
.grou^%2g^+#(76^!"t397^d(yMontaraz^/cA^&fGuntai^!S5^'bE^&Ng0^4.OZarpas asquerosas^#'wNO aceptes^)%ZUn pedid^!I_^*c@ todavía|^#6|^+#AThelsamarFirst^)8iOsos negros mayores^+-f^#VT^-Ks^(U9^!'z^&8fJ^"UQes^!Lleses^+-f^#VT^'-Ns^!-D^2Ud^!'z^&8fRondador^#gEbosque^*-fa^3"|Ico^!M.^3[f^!=5^%&J Boa^!=H^1[J^!=5Elder Black Bea^!=H^1[4^!=5Forest Lurke^%-wGuard^!aC^&Hp7^!uq|c#l[Troz^"!bc^%"c^%\Q^"plw^"(Wubi^!5enivel^#Hn7^"-ZCocina^#uSás tarde^3#u^3*234.828,49.283,13^!@GViaja a^'#_^##slabel^-#_^.'{34.828,49.283^&&TVidra Hearthstov^bBb^#!wogartuf^)o+418^4skorcill^"fs^-"k^*#P^&,6O
.abandon 1338^!+~bandon^*+t^7+4. ^!f:desbloque^-S,tarea^!(1^!Zb^.,b^!7@te d^!f-550xp gratu^!@sal^%f{^K#Z757^!k_1^b/cYanni Cuorefort^!UD^*N~w^#g@1 o 2^%%t634^"y,altriqueras marr^!fhpequeñas^"#m^7.I^""GStoutheart^*)Z^)&p^.#M5.534,48.404^d3ITabernero^+'q^WUw|c#b. Procura ^"-dunos 40$"DV0|c#b. Procura ^"-dunos 20^HUb 40^HU3^8TIInnkeeper^*.b^"9nline^*'B6.72,41^#Dg24,43.19,37.33,45.63,36.77,46.20^!mK9,46.88,32.67,49.71^!mK9,46.88,36.77,46.20,37.33,45.63,37.24,43.19,36.72,41.97^0'H6.72,41.97,1^'J-^)'A7.24,43.19,1^'J-^)'A7.33,45.63,1^'J-^)'A6.77,46.20,1^'J-^+'A19,46.88,1^'J-^)'A2.67,49.71,2^'Q6^)'A6.77,46.20^m9@Kadrell^%?`^'8VKad^"!:^#7%trull^!1Wcarreter^"1'cruz^(5P^*3P6^43Bata ratas^&3N133^4N3^@1I^2>2^#!=^*?e^+0NBraveSoul$&9<+^"&dsolo^59kSto^&SZ$&1&5^7&d^!cWGea^+#Aatatúnel^,%'^/"m^"#aOr^%n5^(YC6^%"CTunnel Rat Scout^""ATunnel Rat Vermin^""ATunnel Rat Forager^""ATunnel Rat Geomancer^""ATunnel Rat Digger^""ATunnel Rat Surveyo^,".^":C^',<^B=C5.50,1^!YO2^!BPEntr^%W8Min^!Q|Fuenteplat^&}3^""%^":C^'!m^11093,22.55
>>Abre lo^!!)pCaj^!;1^"}@Li^"Q}^!!mo^;&1^"/BlEquipamien^!>Y^"hN^'SHLo^!!)pCaj^!;1^"}@Li^"Q}^!!m^!DMs^#yQn^(zupor^!OD^%#y^&!mPodrás ^#%[ar est^'3@a un^#IW^!I6alto si dese^!+.jarla por aho^"aa^'~m07,1^8)#$&J-L << ^%v:^#A+^/*P42.867,9.885^aHvNillen Ande^#:D^)[IfNillen Ande^!:D^!:t^!ec^%B1476^&b3Maz^";Ppinchos pesada^%avque es un artícul^!).suministro limitad^')#^!CPueb^#[/tá disponible y cómpral^![/^!(Fs. Si no^"(Gs pagarlo, entonces m^3.h^(f*^#ezsuficien^!H"^"(!Hazlo rápidamente y^#f%tro jug^!p;pod^%ACprarlo antes^"J"ú^(FqNillen Ande^&Kq^/bL5.05,30.19^1BI26.06,43.44^4D"71,16.84^4D"71,16.84,5^3BJ5.48,16.82,5^2BJ25.05,30.19,5^2BJ26.06,43.44,5^3BJ7.71,16.84,5^3BJ5.48,16.82^g4g^""5Asegúrat^!+L^")b1^'GW89^#G~ñ^!%2lin^"Gd^"Vutu próxim^'-[de clase^!*)^!'tín^"Is^#'t^""6^-"g^!@m^".@aparece^&4,^)#p. Revis^!""Map^"E5Mund^#u%localiza^""~ubicacione^29w^%.C2589,10,1644,1,1^)!M$"\9b^42QDelivery^.SB^!2:$#AjV7,18.4^nNC^/mQ^"s\^#lw^0sM^/l[^;mA^2Zh^&#g^2!67,18.4^nNC^/mQ^"s\^%Kz^0sM^BK\^'L#^4bT^7a9^<mB^)|p$#n8L^?=l^04c9,10.7,9^33}0.9,10.6,9^34h8.6,15.4,9^33}0.5,26.6,9^33}3.4,30.3,9^33}9.4,33.3,9^54h9,10.7,9^33}0.9,10.6,9^34h8.6,15.4,9^33}0.5,26.6,9^33}3.4,30.3,9^33}9.4,33.3,9^54h9,10.7^*!.^<>;^.3w8.0,34.9^5"O7.1,39.8^5"/9.8^!K-^5"/7.7,25^7"18.6,22^7"v^%!)^5"O7.1,39.8^5"/9.8^!K-^5"/7.7,25^7"18.6,22^7"v^%!)^5C>^.!:1.9,16^6#:28.0,2^7#_33.8,40.5^5"O6.2^"#f^6"N0,32.1^5"O$"j"n^%"n^8W6$(/k<^8l6^%;3^#mJ^0;"^(m1^#9?^\A%Vidra^+z;^#9`Vidra^*t|^/#/4.828,49.283^&;441^!:8^0;"Morcill^!7*^'!/^4K@$"&~;^(N0a un^#Fl5237^!FaSílex y yesca^"FKjunto^!"31^#Fl543^"uhMade^!?qmple]|c#w. ^%wh^f|o^%354470^)Ja4471,1^&&a^"#5Stoutheart^5%B3.938,50.954^a#{Thorgrum Borrelso^!Fcfp^'%L >> Consigu^!bHrut^!b@vue^"U}^'%K^%&`Thorgrum Borrelso^&Eu^-0g2.071,73.127^2(NCobbleflint^nBgedernal^(u)224^3@fEn defens^!b@las tier^%=Wrey^5Qo3.233,73.67^\a(^#"JCapitán Rugelfuss|r e^!"Lbúnke^'%8Cap^!=7Rugelfus^'{K26^!J/^2{9amenaza trogg^1NM^3k=29.9,68.2,4^30~0.76,69^'j|Viaja al Valle Rompecanto^#-V^1:201,48.7^2W_27.68,56.83^46@35,71.5^2YB31.54,74.96^46@35,71.5^5VO31.54,74.96,4^30~3.88,76.58^4!9^)#44^5@,^&"m4^5<7^c!g3.88,76.58^)IYTroggs^)#Y|r y^!IPExploradores^)#Y^BJ<D^!bt$"E[J^'WZ224^&C:Stonespl^!'l T^!%s^'WZ224,2^#:kStonespl^!'l^%Vo^&WY267^&C:^2!{^!!&^4!K^D`B^3!|^!!&^1!K^a9F^9/=^<0@^>0d^"7g^#.v^07W^D.Z^#V,^!!kT^=.2^7,_^y-m^'#\^"25^3[6^01v$";9"ly Ironforge^!0guela a Forjaz^=7'^!'.ries^\5}|c#fHarick Tamborroc^&{Mb^&;_a^&;"68^!*.Varita humeant^!:bb. Equípala cuando ^!ze^"z|15 s^!oblo eres y^!>H^!"ZIronforge,23.141,15.922^''H520^!Jg^#"9Ardwyn Caile^"6h^!'.r^e%*Toldren Acerhon^!w>^.!t5.204^!VC49
.traine^!=HApr^!h*tus hechiz^"_W^!/G^'%Poldren Deepir^(%7Rogu^%D!^'!m51.494,15.33^bziFenthwick^!'uraine^!=HApr^!h*tus hechiz^"_W^!/G^&!BFenthwick^&!,Rogu^%D!^'!m61.170,89.539^a%&Buliwyf Petraman^"girain 19^"bApr^!h*Maz^"I&1 mano^&"w^%!K^!2Fhand^&"dHunte^/&u69.865,82.886^a"4Regnus Tronagranit^'!;^I#>Regnus Thundergranit^"gA << Warrio^/&u65.907,88.40^c"5ilban Cálcul^'!;^I#>Bilban Tosslespann^#S< << Warrio^/&u$"0"A^!of^.(g2^!(Q^'q{^7(C^6"L2.551,88.69^b"(Kelomir Manoyerr^!!.^)um^#0V^#0J3046^#M?rtil^"Iaro^#Mabsi te lo ^!|*s permiti^)SdKelomir^!"?^&(6^."E74.40,51.10,3^'?'^'">74.40,51.10,^!UNc#wEntra^#E7Tranvía Subterráne^"m'^\"#Monty^&E9andén central^(7mnty^&Dj6661^3JYA por^!<N^!Yq^!<Bt^%"Ts^("J^##Uuse 17117^#|dUsa l^&%Y942^"Snlauta cazar^!Yqe^"B@en las^"[5eRat^#<Ds^+"J^'@Z666^!Qmmob^!2Nrun Ra^c>o^(!Z^-!8^#:C6661^4:9A por^!<N^!Yq^!<Bt^%"Ts^("J
.timer 11,A por^!<N^!Yq^!<Bt^%"Ts^("J RP^&!*6662^3JYMi hermano Nibli^#Hn^1J+zone^"u*wind City >> Toma^*)Thacia Vent^%|@^"&|Sub^!0*^%<B96^"+GPrimeros auxilio^#ZBy^&&n71^!&cCocin^#[U^,Z; mi^!(9s esp^!ZZ^()S^&H}Necesitarás tu^!&=T13596^"+GPrimeros auxilio^#ZBen 80^"I=un^*H&^";a24^"Gb^!62 !Dwarf^f%S^"!K|r^%;nbaje^""@^%)O^#cG^"!K^#c0está^2(H^(@B^%!u^1_w^Q!V^*()^&/g^)'`^e#fGrimand Elmore^(*kGrimand Elmor^%<6^!!&windClassic,51^!e812.091^&)*353^3(zUna e^#!la Pico T^%'Z^e#fFuren Barbalarg^)ftFuren Longbeard^#01^!!&windClassic,58.091,16.552^&""133^5f(Un pedid^!1BPico T^%'Z^%3@Druid^#01^!!&windClassic,20.898,55.491^a#bSheldras Árbol Lun^#o4^M<pSheldras Moontre^'>A^""4#ah^-"/^!(G,53.612,59.76^\Kyl^!WdfSubastadora Jax^!K!>>S^!H.planeas adopta^",9606^"inHerboristería] como^"Ugofe^""aprimaria, c^"I&5^!,8418^"jBRaíz^!V?^!N{]^/+ifutura
>>^#I'los sigu^"VZ objet^%Vv^#%~r^!"d^!i*más rápido en Páram^"<PPon^!VZ pronto
>>Esto te ahorrará tiempo y^"oGno^"-"^%2@correr busc^!08enemig^%":matar. Omite este paso si prefi^!M~no^##@r nad^!0!^"3;^"96Carne fibro^"V#buitre]^!&:13388^"o<Oj^!)Jmúrloc]^!&:13599^"#/Morr^!)Jdentrosangre]^!&:^!#4^"#wOkra]^!&:13434^"35Híga^")KDentosangre]^!&:13279^#o<rasc^!)Jaceite]^(Z=449,5,6123^)nI729,3,3^!MD^%MO730,3,3^!MD^%MO731,3,3^!MD^%MO732,3,3^!MD^%MO723,8,22^)nI814,5,103^)MCuctio^!W'^!%B^&&t!$"K&j$'!*O$"T%3^68!5.724,65.40^b6;Keldric Seña^"PL^&Kt^!K;^*Kf4830^"?coc^%?1sanac^!1Ainferior^&K<^"=Bdisponibl^):cKeldric Señal^%G<^36a66.277,62.137^a6:Dungar Tragolarg^!F+fp^(*#^=|"la Ciudad de^*;j^%!>Dungar^!8,drink
]=])
