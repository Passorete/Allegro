-- Tempo Suite · guía de subida de nivel. Licencia: Guides/Content/LICENSE.txt
local _, TS = ...
if TS.Guide.lang ~= "es" then return end
local faction = UnitFactionGroup("player")
if faction == "Horde" then return end
TS.Guide:Add([=[

#forever
#disabledungeons
<< Alliance Mage
#name 12-18 Costa Oscura Mago AoE
#version 1
#group Alianza Mago
#defaultfor none Alliance Mage
#next 18-21 Montañas Crestagrana Mago AoE
]=], [=[
step
#completewith next
.goto 1439/1,533.23,6399.77
.vendor >> Puedes comprar comida de nivel 5 extremadamente barata de Laird (vendedor de pescado)
step
>>Sube al piso superior
.goto 1439/1,519.48,6405.89
.target Wizbang Cranktoggle
>>Habla con |c#fManiveo Zumbang|r
.accept 983 >>Acepta la misión La caja mecánica 827
step
>>Salta al 1.er piso
.goto 1439/1,515.55,6406.32
.home >> Establece tu Piedra de hogar en Auberdine
step
.goto 1439/1,497.21,6427.72
.target Barithras Moonshade
>>Habla con |c#fBarithras Sombra Lunar^)#~47^6#nuev^!"Elas setas^1".73.63,6439.07^&!hSentinel Glynda Nal'Shea^.!HCentinela Glynda Nal'Shea^(#~4811^2#nEl cristal rojo^0".397.65,6437.76^&!hTharnariun Treetender^.!HTharnariun Espinarbolado^(#~2118^2#nTierras apestadas^0".362.93,6434.27^&!hTerenthis^.!HTerenthis^*#~4^5#nexten^"#_de la amenaza^0".543.06,6342.5^'"HGwennyth Bly'Leggon^0(SGwennyth Bly'Leggonde^(!w352^3!iVarad^1%Z561.40,6343.01
.fp^')@ >> Consigu^!!@ru^",lvuelo de^-)@^+.(Bear
>> Mata Reptadores a lo largo^#!Bcosta
.^%.' 983,1^0!4558.78,6111.57
>> Despoj^!!`criatura marina
.^%.' 3524,1^"!4#sticky^1.)>> Busca un Oso cardo rabioso. Atrae a uno y usa^!!Psperanz^!'W^(#ben tus bolsas (orbe mor^!,K^'"g2118^2#N386.51,5988.430^!#+irígete a^!-Hproximidades del camp^!2mo fúrbolg^*#`^'"Wlabel^&%4$"+"/^+-821.88,5804.16^("h2118^3#N43.71,5962.67,150,0^,#G77.12,6393.66^a%/^3"MReadAndy
>> Guarda x5 Carne de zancudo pa^!/Dspués
.collect 5469,5,217^5#Y0.44,6313.31
.turnin^#6gEntreg^@6Y^%,k100^31m^/6J41^5#V^(-e^F-8turnin^%,dEntreg^1,T^;-W^&1z68^31m^7,F35.8^!5c9.38,40,0
>>Corre hacia los Muelles^+#-600.70,6425.100^&-YCerellean Whiteclaw^02Jrellean Zarpablanc^)1~96^36dUn amor etern^##6^3)*Thundr^!5&^")ktrill^#)ade^")F oscura en el mar^()@1001^&)2^<?q734.32,6479.68,60^"1n^""est^""[m^""S y s^%<.agua en el cruc^1;&854.8^!'c0.26^!!nz clic en^!)Iabe^"+Zla tortug^%/i bajo el agu^))A4681^6*Z^*&(^!)j^""[Trill^#)ade regreso^!-2^%)F^g3Y^#%K^##U ^7%=^>=G^I<c^#!J^#<,^1!<^/;n^;=&^'<438 >> ^2,llimpi^'#ninfección^?;[^:;%^&-W4^4!?^9:@^/;7^':d5 >> ^K:S^&*b76^!!@^0<%^#'O Tejeviento^#;\^%'G^%2l^,)O332.80,5883.2^,6+338.70,5985.81,0^*5;5,1^*5;5,2^<%B71^D#~5^63E^S#66^5Cimaestro perdi^%'z^#J+las escalera^,!0384^"Gb31.65^/DlElissa Starbreez^+(sla^,D;Elissa Brisa Estel^+Ep65^52hT^!+zde Althalaxx^1E245.46,6536^!=|^%)2orbold Steelhand^/.p^#!1Man^"CHcer^)H0982^3(tProfundo océano, mar inmens^%3i^">A^&3H^,Lu2.62,6580.99^0-P^/(Y^).F^#(w^1,o^1(Z^',F^#(YWindweav^(,+4762^3(tEl Río Fonroc^')&95^3DZBashal'Aran^'";5^3G~Las herramienta^!/Jlos Altonat^%3i^">AThreshers^&3c>> Nad^"/`^/;L, matand^!/?^+/Y^48m^,3o1.75,7052.59^";i^+&S37.60,7076.1^!G|Ent^&8{1er barco por^#6Ejero^%7Masco, luego v^"E- parte trase^!@<^#W!más^"6Jdel barco^*-;2^&8\requires^(!q^+*W02.02,7124.2^";i^+*W45.90,7134.68
^#%[^%7N2do barco por^#6Ejero^%7Masco, luego v^"E- parte trase^!@<^#W!más^"6Jdel barco^*-;2^2--193.29,7082^"SZ^"%h^#>k^40L^0>K^(>t^4*b^/!B323^2"04.60,6959.14^(*n23^3*aC^+Mi varad^,Q{48/1,48.92,6748.85^.,7Asterion^)2G^!*.^1!W^*)s^#+-Asterio^))h^45Y^))s^*"/48/1,-33.31,6660.^"K;^!4<Grellines.^!Mwójalos^"F?obtener sus Pendient^*("955^-'m48/1,48.92,6748.85^.,7Asterion^)2G5^!5Y^0!V^*)s^7%/6^S#o60.33,6653.4^'#*sátiro^9"tel Sell^*);56^i"76^A!E^7%/7^D#o^?L{^#A[cualquier tip^%3Wchaluna^="tcolmillo^,-y^'+S^=Lz^(A[Osos C^)Vvs que veas. Ten al menos un 50% de mana y elimín^!"2rápi^%lSant^"G@que te apliquen Rabia animal (perjuici^,Yg3^3Qm-383.77,7222.89
>>Usa el Tub^!"Kensayo vacío que tienes^+V7^)H276^E!`+^#SNlos huevos pequeños que^!S/oje^#"/subir cocina^"/Iadelante.^%SOTODAS^"W|lumas ligeras que c^!_U^2cH-144.04,6209.82
>> ^!<b^"IgEl C^#e@Roj^!0%las montaña^)!o481^'JP^":b^&#`^17'5726.433^/B'Tysha^!n/bl^-n(^.ANTysha Filolun^*S+5^8pHí^"sbAmeth^1*,^":banaya^,3371.67,5693.25^!TN^%)YAnaia^"Oealba. Patrulla^%6*medi^")Bmeth^#*n^',.63,1
.unitscan ANAYA DAWNRUNNER^#!(^":bghost^':P^+3247.44,5630.37^"TO^%)Ylos fantasm^>)4reliqui^*!;95^.&8^!+m147.82,5576.23
>> ^,U[tablill^";Csue^,2+3^-:s^"!866.22,5634.1^!(f^,U[antorcha ver^!+U el gazeb^+2*7^3!H05.84,5771.35
>> ^,U[tablill^";Csue^,2+^'bmhidewindow^(=5^#"p^,=9^0%Z$"&'V^&13^!8_^5::^5&(^,?F8.30,5677.53
>>Termin^!&%matar^/-{R^%3ey^"`knseguir^.h4^/2>^9go>>^(oVT^*\;^,[f09.00,5620^!wa^'>h2^3v_^+\;^)>3>>^(oVT^*\;^,[f82.36,5242.1^'fV472^3G<^:>Chs >> Usa^1}"^!(tir a^:|h^)YB33^TY4^!V[^3":^7V>^FW*9^6|L^3qY^:S_5.58^eS:^&WB2^3"&^;Q-.vendor^"e}mpra unas Especias suav^"90^%Qj^"4w^"9*ngas sufic^!AP^"#<^"61r todos^!7P^"6\^1S_72.97,6557^"=qVerifica^#9+ngas 10 punto^!7U^"61, o no podr^!6)^!%/r o e^""!r^(!y^'<~lanndarian Nightsong^/=nlanndarian Ar^!10noch^)zj217^3+1Guis^!&E^&-t^&).7^4)#Guis^!&E^%-t^0#;91^"#&82.30^1)`^:V}^"TW^2(}^<T<^(Vf^4&.^.UC^CV)^78\orrup^!(M^%T.Bosque Negr^1gs489.35,6506.32^'!yrchaeologist Holle^20:Arqueóloga Holle^)!-72^3'{El prospector^!B9ist^3mj471.66,6439.9^/Ib^'5wGlynda Nal'She^)5_481^5SLEl c^#@_roj^'wl^&6GGlynda Nal'She^(ht81^4QnA^#qBcasc^.P>^""C67.08^%vc
>> Rellen^*CoAgua V^"CW^"7{po^&.Qlun^*p0812,1
>> Rellen^!CoCuenco V^"CW^"7{po^&.Qlun^!p0^"3I12347,1,47^!<N^BsI529.30,6415.93^0+Gbebi^"5.nivel 15^!-Iald^%:q>>Vuelve^!KP^!yK^+>=600^!Ob424^!!Q^e|j^%+o^!*)^1&P^1{\^+!m77.77,6371.39^'2kubber Blump^/2Mubber Blump^((:1^6qbRico^!6Wsc^2}t^+vY^puv^"8<^1e>^28"^'+*^!Wc^0&O^46b^(!\^41d^3!8 << Gnom^1;k-157.79,6206.77^!GA^)Cwe^.,9^&,_^!+V^0!K^-+>^(+d^4``Los trozos^!C_in^!UUr^2IsMoonstalkersF$"(TU^'H=Moonstalker;Moonstalker Runt^2-U.88^"V[6^'#,^&UW^BVP7^3!N^6a1^#V|76.56,6805.87
>>Equip^!B5nuev^!'Fita^+CaMuest^"B,grano^*5P^#/JBarrica^%ibc^!uQal sureste haci^!!.Mad^!uOl cubil (no luches co^!j6l^!;<emigos^!W?^'/;^&Uy^+'/503.63,6732.95,4^"O7^%M:a Mad^!uOl cubil^"YQcuidado y^";P^!#&rías pueden derrib^!iMdurante 2 segundos^%Z#enemigos^#<bser^%..6 y v^#-m^!%=ntarlo si te cuest^,CB-430.27,6662^!w!^)EN9^2E*Muest^"B,nuez^*5P^+&c^-"'51.23,6870.06^+%Y^&5+^5!Jfruta^*!.^+&c. Un^%"j aparecerá ^#[e de ti, y^"@u^!Z@cab^!Z7^!#ho^!&=-^"#;^)AP^"[8rrer^-%A20.01,6873.99^+%Y^&Z#^&_f^#5gde pu^"AW^";allen^!5Ytu inv^!";io cerc^%5Lhoguera. Esto hará^"AP^!B4los Furlbogs cercanos se^""Han amistosos.^&#|l S^"fT^!#Japarece^"@u^!%icamp^!`}^!Ky^+&Oreded^!9dl fuego. Inicia^!3iáximo rang^&*E^"%_ser difícil^"09^#''can^&HUca^%WU^!VL^!?Vué^!C0^!S0lo^-'e89.22,6879^!.n^)d}^F;!-659.52,6901.50,3^!n(Diríget^#vMc^!-5a^!*(^%|#^6=+-704^!6,809.8^!2fQuédat^!WU^&vIsup^!11^%|#ueva. Si no hay Oronj^%W\al final^!!8lado sup^!11, entonce^!v,a y^#c,ue u^"S6abajo^!w3l primero azul^##&bo^&#(c^!-5debería haber re^"!qido^#H:u^!{nhay^!%n^!')do la^*#&^)_?47^"Y1^%_;47^2|a-658.87,7246.47^.4NBalthule Golpesombr^+>D5^6SST^!(>de Althalaxx^&4cBalthule Shadowstrike^'f=66^5GnT^!(>de Althalaxx^%*e^&0fs Fanátic^#I)a Fa^"S& Oscura^(61a^1v<apiro^,~l-684.41,7161^!Fp^(d:^.qf^%%q8.87,7246.47^.4NBalthule Golpesombr^+>D6^6SST^!(>de Al^M%|7^M%E^'dU^+<`^,1-37.04,7540.35^)\f7^M_w^3pPTurtles^&<ORepta^".) arrecif^!+@o larg^%2Icosta, no ^!1zsví^%oe^#"Qar est^'!9y no mat^!p}^#5H4^"58es o^"oM^!jLncim^"e@tuy^)a71^6qt423.72,7277.04,^!j{^,,\17.83,7262.19^&!Q100^5>#La Caja Mecánica 323^'HW00^5C?a caja mecánica 525^%%Qoftcore^%B_^'%5Deja algunos múrloc^(52vivos, vas a mor^!vM^!=Eell^!C'a^'ZY^)#1^1@k7433.800^)&1^!1D^K%~hardcore^%B_^%%5^0@j7433.800^)&1^!1D^L%~oftcore
.deathskip >> Muere y resuci^!;D^:cK^/W%^4?%^9[~^L_i^#[U^5nl^N[7^,i'^;g`^Tht9^6.5^Hfv^+Wo^>VV^UWa^4L"^:H~^,!Y7.21,6427.72^0.lrithras S^!4I Lunar^)4D47^8.2^#:F^!6VSetas^(3frithra^#2Yhad^(3E4^4UDOnu^1iT503.10,6401.96^1P@arte^!:\se busca fue^"DQ^![(s^*OH740^3)qSE BUSCA: ¡Viscoso!^#!VisQuestC^)/:^tVI^%.=^6n<^/U-^#*Mend^(2dbowl^+Y1543.42^#Tc^'bQ^jTN^5(=^?ZJ^!0U^F[>^0D\Murkde^!=F^/V"Patriarca^)Ue^!E\encu^!G*s y Matriarcas^#MGs^!p_s cómodo^<UVPelambres.^!bTarten^!G3i^"-Gcon^"|Ac^!|:grisáceos.^)<*86^5T{ Sire^*TaMatriarch^1D_Murkde^.)813.37,4818.17^!O4^"7f^!|@c^!|:grisáceo^=UWCuer^!G"bellud^-U/^&Jg^*"C89.14,5002.00^.(\Onu^*s.^"-F^0'>^!-.^%(}Onu^(-P4^6:;Espa^!hLl Maest^%35^=J\79.97,4986.72^0hgagua^+hGiyani^!"d << Human^)QOos rest^-BN585.63,5237.37^*6j^3t|^9~y^%_?^2"K549.61,4990.65
>>^!!bej^!O)^'M% murloc, aléja^"PP^'NC^%,Uentr^!GZUna vez^!&'^"|fs^!U#, muév^!Ou^%!?^"\}^'!p^!(Linvocar a ^#1K
>> Si tienes suerte, ^#1K ya^!>Mrá allí a ^!?930 metr^!5J^&C:^#`L^&W+(si^!?=ien murió^%>kél antes)^)*F4740^'V0^%,I^"T#ngrejos^4CH^+(MT^%5M cangrej^!C>gran calidad^4B"^?#l799.82,4808.12^(#730^N#*^1#l^+\qlos Oráculos lanzan descarg^"I.relámpag^"#g90 de daño y se curan al 100 %^!-Eol^!8.san^#\fsi^!Tpn^!'_55 % de vida. Us^#Ygbe^"=Bt^#3!de aquí^%H{rtar^!vZíne^!8.v^#DC>>Siempre d^#(Vuna ^!a-de escape.^!;PCazamareas no son^"#{tanto, pero ojo^!-Esu habi^!#J de venen^"\soco daño
>>I^"cM guardar^!9spocione^!!/san^#\f^!#z^!H8a^#`M,^!=Jcialment^"9tgrand^-C#865.32,4678.43^*"W1^MJZ>>El caparaz^#?Bt^#3!^"%)is^!%&r^""Alíne^!8.v^1J9896.76,45^!@v^)"A2^O"4^'4K desde su cuello, t^((M^#E42^'NDescondido^#N+l terreno (solo necesi^!,cs^"a- 3^'ND^!#4^#ZDrlo)^-3b2.83,4517.3^)0+33^N)>^*"a602.01^""J8^'n}Prospector Remtravel^*3Cel^!37Prospector Tripirrem^(3.729^42}^![Aospect^!OIspistad^1E!602.01^""J^"mU^)UVes MUY^(giHaz^#"Notro jug^!VFsi^"gt^!i9^%h7^(!m^"+gol^(LP^a"l^##v731,1^38?^;!b>>Escol^"i2^1"@^%Q2que^'"b pille el ag^#lktodo (^)qi^&%kn golpe^!o9^!%Haggre^!%=^%sSr^"Kp^!h1^%lQcon Bol^"-~Fuego
>>^&"a es muy blando, así^!3v^#o? quitarle el ag^%lk^!-m^!**^%%Q
>>C^"bK^"PKoggs^%h~n,^"4+ polimorf^"n-no está atac^""%^&idatac^!"\^!'L^#hGle^!hA^##,do. Polimorfia^'i5l mag^+n~^%p0^%j#DESPUÉS ^#qadispar^"1mb^#3:^!n8 a^)%Y^!2" no^#'=^5\`^!%i^"i4a, simple^"/isáltala -^%'lexig^!/hen^(1!y también depende much^%6s^"8n^)7P^!%y^1=jGlaive$#oD5^#lHZancud^#?Ylan^!k{Asegúr^#A\^""Val menos 1 pluma liger^#>'^%uJ^(zD705^&k!^=E%$";H6^4g0herylune^#/<te at^!@Za^!8uPoderes Subyac^!"}. Es^!'C^%&_gratuit^"-h^!'Baja tas^!';caída^'zD5352,1,968^(i/^4SELos Poderes Subyac^!"}^"!'^#BV^##{^+HC33.02,4529.09^!pY^"gc^4K8 y elimin^"Ah^&1P^+}Zalta^"}P^#G8^)v!4^.%"^#f-^%#_E^-&G0.09,4519.4^'Vc^)#`^-a>^##\^(3994^4eOLa f^#;L^'#`^%DOSuelt^"Gquenc^!+G^#;*^!'Hu inventari^!-(^!|F^(L4^!KM^3[3^0K3^'KY^!6,^23%^(FU^"K,rtillo Crepuscula^2\716.64,4576.6^!!'^,YSlibro^)k.pedestal^+GT^#3B^&%(^!DSe aleje si ya i^!:=s^!Bt^'m>^&#6^8<'^A"2^&"W5^4`hRegresa ju^"*A^'a|^-&[^(\=^(&S>> Ter^"'P^2:6>> ^#5G^#qLl último^&6gsalien^#?L^!fD^%"jm^""a, haz^!)b^%MAy cocina tod^#Eurne/huevo^"07todavía^%L(^!+Osubir t^,D0cocina
>> N^#7As 5^!Fn^*D.cocin^#-"^))|regalad^!-lVilla Oscur^!/?^&,o5^4,e^(4%P^-j#3.28,4321.68,100^-w2389.79,4836.94,100^-w271.46,4749.17,100^-w2389.79,4836.94^(1{$"v6O^+S&muy ma^&75^!+e^#4|^!IAy^!/M^#OTída,^%8_s^"-(^+t:^f4O^88J^<8.^!K6^!Cbel sur de C^!W#^"('^vc[22^"`V815.55^)~#^9uk^5|w^&+K^7'T^+b`^)ak^=bN^",8^1j{^7+|^E`{7.16^0`Icomida/bebi^!*7^#`& si e^#CMari^&DY^/,2^'1# de Kerlonian. ^"Dz^#F}hí,^")( ^!a;paso^,,<3.47,4996^){mKerlonian Ever^"uS^-#GKerlonian Semprumbrí^!z}^#2C532^3UDEl^!?)ert^&4zisOn^!s< 5321^([z^!40queño cofre^!'L^&"bKerlonia^,T+33.47,4996^!{m^&&F5321,2^&sEOn^!s< 5321^'p:0/1,152.23,3260^"v|Corre^'aFsu^!bEallefresno. Asign^!6zCuer^"W)^!d"^!YV^!}ybar^"t4ac^")H, y úsalo en Kerlonian^%FQempiece a caminar^#4Emismo lugar^"bnduerm^)4"^!#E^%,6^:#828.01,3305.31^&&~Liladri^"+#river^.&`Liladris Riolun^)~~^#&*^39%^-%i^*#(89.71,3185.39^'*TDelgren the Purifier^.&`Delgr^"!2Purificado^*}K67^4~la T^!"ede Althalaxx^%3moftcore^&"i^#Y6^!!:o^*"a. Diríget^("bSantu^!<Ode Aessina^+#*394.43,2677.6^''!^!7Csi^+Qk^&=ssil^*n;5^6#L^4C8#hard$"m"q5^6#L^4C8.hs >>^!h#tu Pied^"(thogar^#nMr a Auberdi^%C)^+p>77.77,6371.3^'D5Gubber Blump^/}Tubber Blump^(!.113^F~~^,p>3.06^"~!13^'%H^i}l^!py^0"`^4f2^'!+^!jm^0"`^3hk^'!+^!i'^0"`^3hk^'!+^!fI^0"`^Ff2470.35,6439.0^'eTSentin^!L|ynda Nal'Shea^.!UCentinela Glynda Nal'She^),p4740^3"cSE BUSCA: ¡^#uH!^&.*^!-|C^(;5^!'jnserv^!"Wsi^!tU^!3mr^&w"^&cV^!+;regi^!L3^#n)nserv^"m}cap^!%1+3^!/>guante. Abando^+IM^#4lya no la^%en^-q3362.93,6434.71^/,;erenthi^*<O86^62T^#HN perdido^',Lerenthis^'Jd9^3l?E^&HP perdi^2i}489^!%0506.32^&%%Archaeologist Holle^+(Lla^!#OArqueóloga Holle^)(&^"'7^JjJ^."I73^1>T489^!%0506.32^&%%Archaeologist Holle^+(Lla^!#OArqueóloga Holle^)P(74^MgL^%#(TurnedI^!#a^7B:^':?741^&4+de v^"Veal muelle. Espera ^"lpllegu^!jdbarc^%3qDarnassu^,'}555.50,6418.99,3^/KI69.03,6579.24,40^.:F741
.zone Teldrassil >> Tom^!3Obarc^%3qDarnass^%B<^(:@74^':238/1,965.80,8781.63,^!.= Atravies^">)ortal mor^'pF^':?74^':257/1,2607.74,9642.04^1nQ^'!uo Jefe Mostachogr^*'B^"!T^J#U^#"HChief^,);Greywhiske^)`D^3};^DwU8/1,841.05,8641.122
.fp^,%@Consigu^!/3ru^"FSvue^!|Y^(%@
.fly^'72 >> Vuela^<74^!LH6,6422.92,5^!&%^!%DWetland^!7Y^1%1Menethil^7'amoney <0.08^'#Y7/0,-819.67,-3691.42,15^)&#7/0,-807.26,-3716.22,15^)&#7/0,-827.94,-3724.49,15^)&#7/0,-834.55,-3711.29--c:1437,10.760,56.7^!D-^(NN8 platas,^!tFrueba si Neal Allen^"!2 el tub^!&&bronce y^!VWpralo^#L?^0L-^%j.4371,1,17^&ZL^+!o782.03,-3793.12^"%sIronforg^*%dForjaz^!#L << ski^:N+55/0,-115^!%5-4816.32,0
+Realiza un Logout Skip^"L,^!G(^%bp^!['^!50^"Q2z^"Tvgrifo, desconect^"4+ volv^"_(a entr^&DM^!%!Stormwind City^)#ptran^!\)^"#\la Ciu^#[9Ventorment^#7e^+#FFlyAndy^')[3/0,638.8^!!c1.95^0MTun Tub^!&&bronc^!h(aún^!9wo has hecho^"q/e es un obje^!g5 sumin^":klimitado, omite^''%^!S}l pnj^!9wo^"'Y
.bronzetub^"+B << Human^%b3^-!k29/0,409.13,-9100.58^#"pElwynn Forest^!&*iaj^!2tBos^!{}e Elwynn^&%tGnom^'n|29/0,62^!9S-8830.70^%*y^/"iViaja^"{&^7"9 << Gnome^%b3^%!k^".J^"be^'".^!dG^',3R^#,(V^"jz^*!b06.4,-8812.0^#*}^)!b490.12,-8835.76^!,H^/"i^:,5^D#L^,!v3.08,-8867^!/52^-!z507.6,-8885.59,1^!vaDéjate caer^"#Orepisa^%Vja corr^"*&co^!"nl^!i!ed blanca^*nO. Avanza^#Khl^()Bsal^#[+^.)-^!qObe al pis^!!&arrib^#*V Pos^"ji^"h_do^"D;^*&74.00,-9459.11^+.j^!%+14.84,-9477.86^+.j^!%+34.28,-9471.61
.traine^!(;Apren^!q0^"'hiz^"|;clas^,1@^!%+-1637.62,-^!5889,12^!.h^!#oRedridge Mountain^!0f^"9#^%aj^-QU^!-!has^!9/s Montañ^"0?Crestagrana. Organiza^!"5combina^#inde teclas^#Fk^"QU, asegurándo^"F}^!o{^)"3estén^#kC^!t/e en^!"5^![As
]=])
TS.Guide:Add([=[

#forever
#disabledungeons
<< Alliance Mage
#name 18-21 Montañas Crestagrana Mago AoE
#version 1
#group Alianza Mago
#defaultfor none Alliance Mage
#next 21-22 Bosque del Ocaso Mago AoE
]=], [=[
step
#sticky
#completewith Gnolls
+empieza a hacer AoE a los enemigos de misión que veas en grupos de 3+.
>>Manten abierto este tutorial en otra pestaña para la sección de AoE de Montañas Crestagrana si lo necesitas:
step
>>Habla con el Guardia Parker. Patrulla un poco alrededor del cruce
.goto 1429/0,-1902.44,-9609.56
.target Guard Parker
>>Habla con el |c#fGuardia Parker|r
.accept 244 >>Acepta la misión Gnolls invasores
step
#sticky
#label Gnolls
.goto 1433/0,-2238.15,-9443.60
>>Habla con el |c#fAyudante de alguacil Feldon|r
.turnin^#"jEntreg^;"\^%#ODeputy^#!2^("s6^2"fEvaluar la amenaza^""=^.!~4.89,-9435.060
.fp Redridge Mountains >> Consigue la ruta de vuelo^6&4^#"=requires^5")98.28,-9283.90^&#PMarshal Marris^2!\^%!9Marris^)"u0^2"fLa amenaza de^!'YRoca Negra^""=^-!~68.54,-9279.27^&#PForeman Oslow^1!\Supervisor Olento^("u125^2"fLas herramientas perdida^#)H^-"F42.49,-9259.0^'#sVerner Osgood^*!m|c#fVerner Osbie^!(6^%!@18^2!6El preci^!%iunas herradura^#)H^"(&a e^!!bAyuntamiento^."G16.00,-9215.85^&"(Bailiff Conach^3*G^&#BConach^**%91^2!6Ley de Solomon^3"L21.87,-9218^"(kEntra e^!!bedificio^(#qgistrate Solomon^1!mMagistrado Solom^"(7^&!@^3#'Mensajero a Ventorment^3)V172.5^!'M61.02^'-dockmaster Bare^4"*estr^!&;embarcadero Bar^+&l27^2!LPescado ^!!Dvent^3)V151.53,-9247.12^'!Z8^3!MSe busca: Teniente Fangore^%&'Dentr^!&;la posada^-#"158.91,-9235.9^')1Darcy^.'-Darcy^*!\9^2!LUna comida grati^3'l157.1^!+(23.96
.home >> Establece tu Piedr^!)khogar en Villa^!14Lago^3#(07.32,-9351.6^'6cShaw^+'7^!.ahaw^)&b374^3*HEl collar de Hilary^%#}Busca el Collar de Hilary bajo el agua. Está en un mont^#8Ltierra marrón^/'s4.32,-9386.56,90,0^."747.41,-9308.08,90,0^-!2090.96,-9373.82,90,0^,!21986.76,-9324.30,90,0^.!246.40,-9359.92,90,0^-!2309.57,-9376.28,90,0^-!2397.70,-9363.97,90,0
.^%:8 3741,1^#1O^*:8next^,!21906.66,-9478.500,0
+Haz^(?og^"9o^#5ecampamento^2)=^!<s^!57609.83^C<I^#:5^")i^0:(^/)M^2<a^&)q3^3+PUna visita al herboris^4,*^*8V21
.fly Stormwind >> Vuela^1.*^(/W^(.'. Ve al instruct^!=2 arma^'7:53/0,612.99,-8796.14
.trainer >> Aprende Espada^!?;1 mano y Dag^%2%#softcor^'='53/0,660.17,-8814.51,3^)"A53/0,638.26,-8342.31
+Ve^"24Cas^!.USubastas. Compr^!CDTub^!0obronce si es asequible
>>Si no hay ninguno aquí o son demasiado caros, también puedes comprar un^!0oBillibub^#5PDistrit^"0oos Enanos
>>Si no puedes encontrar uno, omite^"E"paso
.bronzetub^#1!#hard^e!l.vendo^!"BComprueb^!D+Billibub tiene un Tub^!0obronce^#5PDistrit^"0oos Enanos. Cómpralo si e^!,6disponible
.bronzetub^#1!^*!A520.77,-8954.16^2'1ener^"<hcus Jonatha^)F1^":B^0,K^5:*^&,&^'!+cus Jonatha^'E>12^33/^::*>>Corre a^"4=dor^)6W^!Ho87.73,-9456.79^1!@Herrero Argu^!B/^%,Z^!>M^0,K^:>6^&3dmith Argus^(>Y^35\Regresa junt^":!rner^%*=Corre a Colin^"48Centinel^(6U6/0,1045.12,-10508.8^'?7Gryan Stoutmant^!'0^+3PGryan Mantor^!>2^(946^5F) hermandad^%);Defi^&.f^/4G^#M+hsLakeshire
.hs Lakeshir^!:ZUs^!"p^-:F^#%u^&:.^!Osa^")fs^)(u^04MhsLakeshire^%M,WFFP^-"%37.4^!!l628.5^"J4Westfall^>IyPáram^"Q*Po^#<y<< Gnome^"0\^&J.^(0J^8IHWFFP^/5z3.1^!G#59.4^+2|^2De^&%!^42F^4"c^3E,^',l2^3?/scam^"5'barriga^(,m^3TmEl aullid^&/F^"9i^.6>la Fortalez^.BV220.56^#GZ74^GFz^&-m1^T-c^0G/^&*243^>,alos^2#Z$":I3>>Sub^#3uplanta superi^"5m^7Ba45.45^!HI1.6^/)EWiley el^!T[^!.7^#%d^!.+^0%T^8-o^%"|Wiley the Black^(={^3(!^=-o^.F45.58^#E|5^'KT^#Dt^-)C^"DN^(%h^#E>^31*^3E!#era/som^,,'Murlocs^!/[^%+&os primeros 3 objetos^&`a^''otofa^"'(^)`7^!Ogras^!azs^!`os^!!}one^!9i^#+&^&8csufic^!#%s Troz^"#.carn^!ZPjabalí^""Jsubir Cocina a 5^"TWfócate mucho^!,a^!%qntosangre, no te preocupes po^!`z^&!1ar^!f`todavía
.collect 2296,5,92,1
.collect 1080,5,92,1
.collect 1081,5,92^3Fd^'"yMata Crí^"-[dragón. Despójala^#"Kobtener sus e^"-a^(Ft122^%Fd>>^6F!a zona^"!_ult^!JZvíde^!"2AoE^-f'
>>Pont^!;_la zona muerta (deadzone)^%%wFurtivos dur^!bNel pul^!fnáre^#f[que no te^!22^!Q8^.VY1^"'v793.71,5^1G?21.94,-9776.63^2!7513.8^"K14.6^3!8^B!F21.94,-9776.63^2!7513.8^"K14.6^%!8^&#s246^"&3^##p246,2^#%y^"7W^'%c^+#Zmú^!%a^*#DTendrás^!!m^"mkmatar individualm^!6F^"#PClamamareas (descarg^!6hrelámpagos + o^!8C sana^!lE)
>>P^"C`^-mkRompeolas (Cargar) y Come^!&ys (probabili^#+sinfligir 25^!%Jaño y ro^"Acvid^!I?atacar). Haz^!"%^!#Eforma creativa
>>^!I{a 8 Ale^!gba^!>Lspué^.k)630.63,-9581.16^**l7^*,+468,8,150^&+q^%0"^)/`a C^%,ncó^!H)y las^#9P^!.&ría^!,yest^%%)S^#F~s esperando reaparic^!.Q, v^!Mq^#I9r^!0wseguir^!n8nas Hachas y luego^!<Zve^"Jm^-&H895^"\8697.86^6,>^/*h#^!/|phase 3-6^*/aas^#9P^!.&ría^!,yest^%%)S^#F~s esperando reaparic^!.Q, v^!Mq^#I9r^!0wseguir^!n8nas Hachas y luego^!<Zve^"Jm^-&H^0#_^?0forc^"4&^&+(^&13^%5;^'!bsu^!)bh^!QPuidado y^".dlos Avanzada tiran red y^")Qenegados usan Embate^";@scudo.
>>Evita^#*h^#)Senegado^"2wsu alto nivel. Junta 3 como máxim^&e~z. H^')_^!Pie^"{Fuy alto riesgo, recompensa media
>>No recojas^!2\s^!"bh^"!K^%2[, t^%*{una oportun^!)"mejor^"!hterminarlas más adela^!;h^*!/3226.7^!-!89.5^2,u3210.46,-9637.19^1,K^Z!m^%*@3014,8^%'OVe^,f(Despoj^!#vcaja gri^.-V472.1^!c~66.72^*'c5^0,lT^""9^!)I^&&plos Morr^"'6d^'9+^3(-267.02,-9596.3^(*C^)8=^3\w^(|Z7^'p|^+{6^Z|J6^4<G^5zbisQuestC^&1`^-!1^!wh0^!Cz^dw[^%"w^4Yz^_}~12^F}!^&Im^6EH^5|/^3}7^%DV8^3U<El pu^!6vsempitern^4nD43.3^!!m^"MS^U{J^&Im2^4"l^/Ko^#7}evel^0"*^-tn^PtA^&Im7^3"a^0z@^6{U^&JO5^3kqCazadores f^#AF^'!,5^4'nCazadores f^#AF$"7|!^&!*7^3"a^Dz@045.3^!v(45.8^+!c^"!Nrtie Jainrose^)!.^!ks^4l\^2kT^((Ztie Jainrose^(JP^3M0Un ram^!#~narciso^'d=3^3YD^(!wpoco^!s8^&f;^!Ica Panzallena. Llévatela kite^!;?has^"H;^%szAdams^#iapueblo^!2:n c^+8zusa atropello (80^#@~de^#G'instantáneo), y ^"BK(mantenlo ralenti^!8by usa nov^!j+^!K0sible)
>>Asegú^!Utd^%C(la mayo^!;fdel^#@~(51%+ )
>>Est^'!+es MUY difícil^.tP10.7^!%b88^!~A^'uu4^41(^!c)^!*M45.6^'~?^-!Q^G"b34^>)(^-'1^-"-31^"}"098.71,6^1J~13^!pB9149.82,6^0JU430^"}"030.51,6^1J~13^!pB9149.82,6^1~w31^"}"098.71,6^1J~13^!pB9149.82,6^0JU430^"}"030.51,60,0^%'!G^!NJ^0?>^%O-Pic^!@TRemache^)Nw89^*BD89,^+8P4^,BD4^&Ij^/g?^&&~^!NOrup^"7l^"?Nbien^"bGs^0?>^%;O^(<2^"yk^#l2mala suer^!*S^"Kt^!9;impia^"=w^#!fcercan^!zZ^%Awotr^,Al^8AB2375.13,-9228.7^3PY401.83,-9180.95^2PW449^"<`16^!%U^-P1^/K'^0"+^.Kl9.97^#%,24,^"2C ^"oKhacia^!!,^"Wo^%mG^'>8^!!qA^!Wn^)!Ha^+Y&
>>^,Dpsu vene^%ye^#*M^!{c^!;~añ^-,-con Castañeta (raro):^'vpaturdi^!7e^!+Y8 segundo^.>t813.20^!gk0.04^8`1^*D/^"IpO^!(W^,K/^((*^,!0911.11,-9195.0^3%Q^,!0$"k@[7^!.t79.2^'.j^+=G^L>\^!=1^4w{^O<q57^H<"^44"^6t&^=u86^At;as c^!}C^4=v58^"S*235^!5F^%=Jarc^/k-Darc^)jq^":1^23|^/9s^2=t57.1^!;e23.81
.ve^!WT^!*Vmpra bebid^!#o^!OL 15^,*;^-1j63.61^!s22.080
>>Sal^#QJP^!n-. V^!T!o^!Sz^%SQ^!hv^#8:edificio^&#4Chef Breanna^1"{Chef Breanna^)o/2 >> ^1to^#o4^)~"^%%b^"!;^2GO^#o4^/~"^G1>146^"0l225.110
+^#mmtod^#Q(^,n,^">Slleg^!Vq50^"<T^%c4en c^!ml^"4#no^%3|^'nD^"/g,^!-F^%n&^"Utcamin^!y0illa Oscu^3*`171^#fj895.21,9^!1Yzone Duskwood^!~/iaja a Bosque^!<>Ocaso
]=])
