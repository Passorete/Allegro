-- Tempo Suite · guía de subida de nivel. Licencia: Guides/Content/LICENSE.txt
local _, TS = ...
if TS.Guide.lang ~= "es" then return end
TS.Guide:Add([=[

#hardcore
#classic
#tbc
<< Horde
#name 13-15 Bosque de Argénteos
#version 1
#group Guía de Supervivencia (H)
#subgroup Guía de Supervivencia 1-20
#next 15-19 Los Baldíos
]=], [=[
step << Undead Rogue
#sticky
#completewith RotHideCluesTurnIn
>>|c#wSi ves a|r |c#fAstor|r|c#w, habla con él y mátalo. Despójalo para obtener la carta. Patrulla el camino entre Rémol y El Sepulcro|r
.complete 1886,1
.unitscan Astor Hadren
step
#label WorgHearts
#completewith next
>>Mata |c#eHuargos|r mientras viajas hacia |c#fErland|r. Despójalos para obtener sus |c#lCorazones|r
.collect 3164,6,429,1
.mob Worg
.mob Mottled Worg
.unitscan Gorefang
step
.goto Silverpine Forest,56.18,9.18
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tH^&'/^)#M^#'T¡Asegúrate de ^"#,vida y maná al máximo antes de comenzar esta misión!|r
.accept 435 >>Acepta la misión Escolta a ^"#I
.target Deathstalker ^"#I^#%L^C%3$"\#A25,10.27,30,0^9!}25,11.43,30,0^:!}7,12.62,30,0^7!}3.46,13.45
>>E^&&8^)'i de forma segura has^"%GfRane Yorick^('_Ten cuidado! L^!*b^+*k|c#wpueden aparecer unos encima de otros,^!&y y bebe cada vez que pueda^##g^#+j435^*#L^;"v^*!/^\(GRane Yorick|r
.turnin^#&SEntreg^<&F^%&Z29^2&N^&#o salvajes^'&\49^3&Nl inform^!'Glos Mortacechadores^&&)Rane Yorick^%+Boo^8%Q7.72,10.07^9(F5.96,1^!.N5^:(G8.37,15.56,5^:(G9.40,13.58,5^9(G60.11,10.51,5^:(G7.72,10.07,50,0$"U+G^0+[^5%O49.77,28.66,5^9(G49.77,33.05,5^9(G49.64,37.84,10^9!=45.51,41.26,100 >> Viaj^!)`^'7l
.sub^!#Bkip 228^;+L44.20,39.73^a+"Dalar^)2N21^2(nDemuestra tu valía^'1walar Dawnweaver^!"M << !Mage !Pries^8"64.05,39.7^b4=Gwyn|r
.vendor >> |c#bCompr^!9-T134532:0|t[Champiñón^!*Cmotas rojas] |c#ba este vendedor^)#=4605,20,421,1^&#sGwyn Farrow
.money <0.05^<&h3.98,39.89^b:2dwin^%3%^+!z2815^!!fLeche fría como el hielo^4!B << Mage/Warlock/^"#E/Shaman/Druid^.",ómprale^%!q830^!!fPoci^!/!menor^"8dsanación^"!Bsi están disponibl^+*51179,20,421,1 << Mage/Warlock/^"#E/Shaman/Drui^'7mEdwin Harly
.money <0.05 << Mage/Warlock/^"#E/Shaman/Drui^"7M^'?n^a&tAllister|r y^!&4Podrig^)+D77^2+6Pas^!+.fronter^'*j+Shadow ^"!C Allister^<'<40.93^&+B63^4+8Suministr^%0Ke^),|^#!y+^!=Wguard Podrig^9'<43,41.67^*B~BorderCrossings^<'<40.9^b,3Alliste^*+E77^2+6Pas^!+.fr^,&A^4&1^N5/3.09,41.33,8^93L2.75,41.30,8^93L2.76^!"E0,8^93L^"#20.87,2 >> Entra en^!J!ripta^>-743,40.87^a"?^!Hzc|r en^!J!ripta^';k^!:O^1;Z^?:7^#!J32^4%C^'!hRenferrel^(D/^3!AEl Campo Muert^'*jHigh Execu^&N|c^<%32.79^g#k^&!K^)Ak^!A)^0"U^1@m^&"e^5A\^#"Ta Bosqu^!"8Argénteos^&"g^#!s^0"U^9!V135^3@LUna^"O\g^!CzZinge^(@Y^3!7Una fórmula morta^)!C0^2!6Regresa junto a Quinn^&'uApothecary^*!Lddquestitem^"An429^AEZ49.12,36.72^9C30.32,39.22^<C61.86,41^?D41.53^!,~^=D21.62,44.8^<?~51.80,46.60^<C60.83,47.74^>?}12,36.72^.BhCanosos Furia Lun^"=:^'IE^"9\^"AQonrage Whitescalp^(AASon of Arugal$"8>O^5C.^',`^4+4^2CC^&Cf2^2)BLa locur^!*5^)"B^,anemedy^7%B2.74,27.70,8^)EO^%.Nde Valga^+_DRemedy^7%B2.74,27.7^;2K53.13,27.92^:2J52.94,27.88^:2J52.83,28.56
^"+2^&1tasa y ve al^!Q_ndo pis^#`loja^!/f|c#pLibro^!<Ohechizos polvorient^!Psdel suelo^*#&2,1^N9|53.39,13.32^+%c Los Domini^"!ZIva^%9}^"%9^!.o^#S,^8#_39,13.3^<#93.08,13.11^=#d27,13.16^=#d43,12.5^bE2^!.o^&U< en e^+"%^!5`^""2^(U30^3'L^;/#^!.o^*S-$"6VL fu^!@~^&-Z^3g'Ivar el Hediond^':t^.Zl^8*B01,14.02,6^<2D^!&w82,6^<3?4,13.91^%0{^"0tIvar el Hediondo^+VQ^-VB^"V1abeza^5apDespeja tod^!"}zona dela^!A"^!(wgranero y atrae ^!)F^#aQEsclavos Corvozarpa^%aDfuera, uno po^!a..^&apIv^"gDá protegido por d^&aTEsclavos Corvozarp^#mnwdentro^!(wgranero. Puedes atraer a un^!#Aellos cua^!*?^"ske^#pua^##<^(#mSon inmunes^!mWiedo!^"P#^#M3^#M;^*.c^!f6^#'6^!"2the Foul^"6;Ravenclaw Slave$"Ff)^!'c^0)z^G'H^+.I^"3"T^!*)
+^0#h¡^!!8 hab^!g&^%gHij^!!&^"3"^#!T^"/hzona! Este es u^!tDite nivel 25, ¡aléj^#mtél^!m,^95}^+#(Nightlash^)<pOs^?eJ^0e'^%&y47^%<=Ferocious Grizzled Bear^"&QGiant Grizzled Bea^)!@Old VIcejaw^"!'^#3ANightlash^9bD44,21.0^&+\|c#eGnolls Putrepellejo|r alre^!W) de^-F{^#n!que^"m-zc^"+QLatipesadilla|r. M^!{;a y d^%+6a^2+-Esenci^)*n^S'I37,1^*lC7,2^(!?Nightlash^#&Qot Hide Gladerunne^#&G^&!4Mysti^#LC^+'wKillianV^!_L$"f'_^H(8^-yuAraña^+'La^.'=^!"YSangr^)-O^()Y si^#):Krethis Tejeumb^"`bc#w^"/'viva!, ¡TE MATARÁ! Tiene un escud^!)0130 de dañ^!)015^!9Jenfriam^!:o y una habilidad^!{?hoque instantáne^!)0110 de daño^.&{2^%H;ss Stalke^)%v^%##^"Zgspi^"(*^:%Z^"+q^+'U^5+a33.00,17.84^a1n^#'U^+ipVen^"<6basu^(Zs^#'U Sanatha
.isOnQues^!NI^ALd36.33,1^!GB^78'37^!}O5.99^;IC35.67,16.0^<s334^#tc3^<ID33.99,17.2^<ID34.14,15.2^<Pd35.06,14.5^<Oi35.85^!>(3^;!?^)#=^-Nl$%q*q^:SP1.60,21.65^9V71.37,1^!|K^;V91.60,21.6^=|o2.36,23.77^<V:4.67,24.8^=V;6.08,26.6^&UmTermi^!B6 matar^"Aq^F37^1~|$"O2S^6!:^5{~de vuel^!CK^?{b^#3+^*A{$"3[c^%B{^&lJ^,Bi^1Y4^'Kp3 >> ^CYF^6ZK^!!&$%jnK^!p-^1'7^.oq^&jn8^3&_El Viejo Embarcade^(z`^6oV << !Mage !^"B#^9(\05^!(<8^a")Gwyn^%2cbComp^"20T134532:0|t[Champiñ^!mUcon motas rojas] |c#ba esta ven^!Cha^<8Ocollect 4605,20,423^(KfGwyn Farro^#Ds^8"L98,39.8^bW;^!~V^3%"2815^!#dLeche fría como el hielo^(#?e^&#3^"G}^#Gn/^#GvShaman/Druid^)#'^!#{ómprale^%#o830^!#dPoci^!#Tmenore^!74sanación^"#?si^"Tzn disponibl^%1N^""c1179^""V1,1 << ^#Gn/^#GvShaman/Druid^&"L^!!& Harly^&&J^#Gn/Mage/^?&:8^!.32^b?6Andre^,#*Cómprale^!#m2491^!#d|c#fCinturón^!cyombre sabio|r] si^#Tzdisponible^'p,^!"2 Boynton
.money <0.1400^&#`Hunte^7EU45.01,39.30^a"yNad^#N<^'!|un^!!q549^"&8^!"7rco largo refinad^7!C^'%M304,1,438^"MO^"%K2515,1200,438^"%:Hunt^!nv^"!(Nadia Vernon
.money <0.2633
.itemStat 18,QUALITY,<7
.itemStat 18,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<10.5
.equip 18,2515^&#`Hunter/Rogue^:9:1,39.11^b"ylexand^!D_^7)4539^&&+B^!0Mde ag^"Bz^)%j^*+l^'(5lexandre Lefevre^-#Y^%"C^#+/Warrior^%+)$")"-lexand^!D_^1)4^!(|539^&&+B^!0Mde ag^"Bz|r] o^"(}537^&&+B^!0Mde^!0<bl^%%kalgu^">Aellas^8(Flexandre Lefevre^)#Y0^('l^1*a#optional^,7iShackles^"\ZEquipa e^!cq^I.p
.use 4786^"*'count 4786,1
.xp <1^!gU^")H6,4786^--a^C!GEquipa e^!cq^C,)
.use^"+=^"*'coun^&+>
.xp <14,1^()J^!+<^3);^C!GEquipa l^"jA^A#N
.use 4788^"*'count 478^!+2xp <1^!gU^")H8,478^"@i^6&=^C!GEquipa l^"jA$"u"z^@){^&"P9^,"F9^,",9^1C[^&!=^<FB8.17,1^:L\4.46,36.65,1^:L\4.91,33.14,^!w_ Baja^!oY^!*wlin^#A<^+!KDecrepitFerry$"fjG^"MT^&%u^<U)^!Zb31.0^<S422,31.5^=Sd3.51,32.38^>Sc61,31.1^#Q<^8T+28,30.2^<Sd39.70,30^?\*8.96,29.1^<Sd38.28,27.1^=[-7^!Sl4.1^=[W8.07,23.1^=Z_8.56,21.9^=Z_9.73,23^>[Z41.49,2^!&b^:!>41.14,25^>c;41.17,28^>!B42.01,29.2^=ZC^('W^-b<Glot^!E1Furia Lunar|r y^"b1lmanegras Furia Lunar^BW}Grillet^!DW^0aO! L^&~_Almanegras Furia Lunar^#)8s^!`.urec^!)m^!}`^#:(^!~deba^!)Dl 25%^"E%lud^%qtos rápidamente^%}c^%:(ébi^&DY^&|c^!HLmob +Moonrage Glut^!@v^(|e3^%_0^'!HDarksoul^B.E^+/~^5&<58.39,34.79
>>Haz clic en el |c#pBote^!zY la^"fBlos muelles^4#T^"3.c#eMano^!2oCorvozarp^%fwso^":N^!z6^".g16 y tienen^/esaturdi^#e|cuerpo a cuerp^!/<5 segundo^!!e^&Sp8 >>^3Sb^0Qs^&S:9 >>^/S,Pis^#2q^)zgs^<N.9.89,60.33
>>Haz clic en el |c#pCajón^"T&el camp^!"&o^3#TEstos enemigos lanza^!5JT135846^!9#Descarg^!BOEscarcha^!Powy huyen^!C|poca^%)@Atráelos hacia atrás y m^%)7uno a uno^#%Nque puedas hacer^)!dc^!!O de forma^!#\^"V#^%#M77^3#CPas^!"`frontera^'"u78^2"hMapas y runas^"(*^!`tan Apprentice^ne&regreso^Bd*^bDVliste^&+O^/b=^!%2^0%c^,#w^%%:81^2%0El análisi^!)O^!!2^&H9+^"pe ^"GQ ^%!C^<\140.93^'!+^!gQ^Eh*^%!)81^6*Hanálisi^!)O^!!2^'%<82^2%0Las inten^#Y4^#,J^##c^(g_4^2%0^9g9+^.fz^AiM.group$"-"1$%h(A^\"z^@dV^"&V^j"+^'!+^!#g^2%y^B#J^4&i$":"F^&1V^36.^"#Lvestiga^'#CMolino Ámb^(&v^6&i^')0$"="A^!#g^2%y^B#J^4&i$#@{"^#?kRotHideCluesTurnI^8}j$"0w>9^48!^4;n^&%[40^7->illo grabad^Du&Undea^8a@5.62,42.5^b{0Kar^*C!632^41HSuministr^%IHe^);q^#"@63^!2'^/"3Vuela a^"%~ña^'h9Karos Razok^1(,ZingeAndFaranell^7!;5.62,42.5^b{0Kar^"C!fp^#;phe^"f*onsigu^!y6rut^!1bvuel^!C/^(;s^!{h^%!Afly^!!Brcity^!<.uela a^"%~ña^'h9Karos Razok
.^&;bUndercit^'s+^*(7^&!3,61.48,41.8^blyGordon^+&|3^%+v^,&d^0!g^'&3^!+w^0CDichael Garrett^'~eordon Wendham^&!*Troll ^%b2^""% ^#b2^##~^&!3,61.15^!*{^P~%|c#b^&#!^"I}fLouis|r|c#b. ^"}-^#[lT13514^"aABastón nudos^5|W^(sI030,1,47^!`f^&j45544^&!SLouis Warren^)qA6^4yB6^Ay*1.^"fH^>%/^++5PyrewoodAmbush
+^&m<^:"C^"fv2030^)fk^"!a^)!-6^4yB6^Ay*1.^"fH << Orc$"F#s^!OsT132394^!":Hacha barbad^"KS^;"!25^1![^&lZ^"!'^`%N^'n3^)#`^I&g^4"(^%%|25^+%p2^!nC^'!+^`%N^'n3Tauren$"M*l30^#QjMart^!4[de roc^B!n6^0!D6286$"#(<2.5^5%i^5uT^-'U^1|!^;#&w^(cq�s^#Y%^%`;^!o>^"&y^*}(^""C^j!n2.5^,uv$%U1H^#%b^[(C$"O3`Rogue$"F1|5343^!#,Cimitarr^3*K.^,*57^0"K381^#-T^c!u8.^4)j^+%[^P'll^8#+^&,t^#!o^&,c7^k&Q8.6^HDQ^'%E47.20,59.69^&KN^'%E47.20,59.69,12^&KN^'%E43.55,68.11,12^&KN^'%E45.20,71.67,12 >>^"e,^"h?|c#f^!D=^&[>^%D5|^#M/^`@e^%D5^&[>^!D=^"I5El Apothecarium^'N{4^4m'Una fórmula mort^)dyMaster^'!.y ^7%>8.84,69.25^&Em135^4NnUna e^#EYde^"%G^&E4135^4lLuestra^"KJHelbrim^'_.^&!-y^"%G^.#-50.16,67.97
.solo$"6":^'N{4^4m'Una fórmula mortal^'N<5^3N1Una fórmula mort^)dy$#J'0^(_F^(-[^"WO^.+=^%-kMa^0%"85.14,10.02^b\tnastasi^"t,rain 2137^!J{prende tus hechiz^"{+clase^&!+Anastasia Hartw^!&uxp <14,1
.xp >16,1^&-lMag^)-_^-#}8$"%#M2^!wq^`"?^)!M^37683.86,72.06^a#CCaroly^"Q[^!"L17^!&M^D"@Caroly^!@)d^:!b^-3V^.!23.86,72.06^a#CCaroly^"Q[^!"L6761^G"C^0#F^)#)Warlock^/"i8.93,15.8^b"JRichard^(![2^#Y/^B!FRichard Kerwin^2#:^(+_ << Warlock^9"t8.93,15.8^b"JRichard^(%'455^G!KRichard Kerwin^(&K^(+_ <<^#i</Mage/Warlock^/=J9.54,26^Sk*^1BvZane^6BZ3718^!?FVarita humeante^>H,5208^+AZ5^+AI8^4>i8^ADF3.^'GHZane Bradford^,cS^7,Y52,69.10^O!T^+#IMennet^(b81886^4pFos^"4ccechadore^'d#Menn^"(Bkad
.isQuestC^#=| 188^">(^'cM^7,Y52,69.10^O!T^5#N^%9K89^39A^O"pTurnedI^"#1^C"-54.84,76.3^bi=Andr^*hO1898^H#+^%9K89^4{5^8"oAndron Gant^&"CTurnedI^"#1^C"-55.43,76^"sZDespoj^!#!|c#pEstanterí^!9YAndr^!(+detrá^!*#^"4'dr^"hO^%D5^!#F^!K)^W"[83.53^!(P^b:_^0*7^!#C^M#z97$"7'MTirisfal Glades,58^!6%8^"|*^&HcTirisfal Glades,59.75,84.64^a%{Varimathra^)uU197^I#~^#%)^(!j^8#p^.'L73.19,55.17^Z"O^#4&Mary^'6F3276^)68^!3a68^#3Wend^!(Wlino gruesa]^'%+ary Edras
.skill firstaid,<40^#:=^.'L73.19,55.17^Z"O^#4&Mary^'6F3274^)68Oficial de primeros auxilio^(%,ary Edras
.skill firstaid,<50^+:=^2fa48.32,15.9^bz8Angel^(F4116^JF&gela Curthas^:C/^/i5^~"%Angel^)F48^H<VAngela Curthas^0@e^";[^1Vn56,18^S`&^+!/Lazaru^"(~^"?60^+#2^;<HFather Lazarus^A>L^##F^8&_^~#.810^HE+^2!T^0!4^*0j^5b\GrimsonthePale
.abando^&<GAbandon^=.`, ya no hay oportunidad de hacerlo
.isOn^!.#^8-s56.2,96.^b3J^,/(^#1}5725^21pPoder destructivo^34Adungeon RFC^,%e^/GH3.27,48.55^b9Nichael^(5!63^!K1^04kMichael Garrett^&!U6324^2!GRegres^"!oPodrig^'/eichael Garrett^1fY^-%3^-GF3.27,48.55^b9Nichael|r
.fly The Supulcher >> Vuela a El Sepulcro^'/eichael Garrett
.zoneskip Silverpine For^"*H^0%i^,#mnex^/0J$#"#;^&eh^'!+^##L^.!H,43.43,41.6^[74^!"L^"%5^+&@4^3&1^0%A^()p^.!H,43.98,39^d-ZGw^"TWvendo^!&=|c#bCómprale^#S"4830^!>8Pociones menore^!28sanación^"Q_si están disponible^"2b^"&!Edwin Harly^+fO^5's^/"456.48,45.94,1^!9gEntra en la Mina^+fO^"f7^2*S^/"458.56,44.85
>>Mata ^!G)e^#*S el Pálido|r. Despójalo^"g;obtener su |c#lCabez^!7I^&FI42^!4?^#&"^#*S the ^#*Hroup 2^&%Bski^7"<58.12,45.5^%B5^0"44.29,41.09,30 >>|c#wSalta sobre la rue^">0madera. Realiza un Logout Skip desconectando y volviendo ^"muar. Si no consigues^%5}, corre de vuel^!#f^(,*|r^*%W^`(kDala^!YA^%p7^5)hLa locur^!!&Arug^(oa^!JH La locur^!!&Arug^&9i^3!d0,39.73^&"gDalar Dawnweaver^W&[7.90,63.10,12^!H1subzone 233^!,6^(wUMo^!D#Ámbar^,%Woo^8"57.12,63.39^&N'^0!47.91,62.48,5^'N(^0!49.10,61.88,5^'N(^0!49.79,63.08,5^'N(^/!460.79,62.55,5^'N(^/!461.98,62.56,5^'N(^/!461.00,64.89,5^'N(^/!460.10,65.93,5^'N(^0!49.02,67.10,5^'N(^0!4^!?H67.57,5^'N(^0!47.62,65.17,5^'N(^0!47.12,63.39,50,0^%*b|c#eProtect^%-;^!#!an^%wTeMag^">*^&!:^)05s^-0)s^"/uolgant^"2e^'/e7^!Z'mob^%!;^#y\mob^%!; ^&!I^+/:^,)WBerardsJour^'EW^0*A8.20,71.94,^!}A^#(d^!+3Aldea Piroleña^)Ac99^8)fPyrewoodAmbush^'0Ylos enemigos^"!Niroleña^+07s^-0)s^!/uGrillet^"2e^&/e^"Z(mob Pyrewood Watcher
.mob Pyrewood Tailor
.mob Pyrewood Sentry
.mob Pyrewood Le^!Ciworker
.mob Pyrewood Elder
.mob Pyrewood Armorer^2%< 4^[&L3.97,73.23^"7T^)7Lposada y ve al segundo pis^*GW4^!4O^.79^E&82.98,73.22^&#`l^!#FBoticario^#&9^%#8oja^%5mLibro|r ubicado^#7Ge^'b[^)'7^!St^!!6Apothecary^#&9^)%<4^!4O^!&S4^N/Q45.89,74.17^07TCapill^9%=^6&)6.50,74.3^bVmFaerlei^!;W^#6Z452^3eGa embosca^"9b^.+E^!,heathstalker Faerlei^3!c^&"c^"&!^,*h^8!C48^!"'^&.F^#%9Conseje^!#gy^%%:Lord Mayor Morris^!\"que aparecen^*#E2^%#7Councilman Smithers^"#5Councilman Hendricks^"#5Councilman Th^)):Councilman Wilhelm^"#5Councilma^!>@tin^"#5Councilman Higarth^"#5Councilman Brunswick^"#5^(!;Coop^%"3^0#Z^+)u2^,%q$"5(>^%=1^!&{^3=#^Z&_^+v+452^H:145^!%.^!HE^8@C5.66,74.90^)ii^2<,11,73.50^)ii^2)941,72.42^)ii^2%B61,73.00^)ii^;#=^!!,>>Termin^#EYtar$%%6IAmbermillT^!%q^#!(^2!y51,41.26,10^(7O^4DG^&@\^!O2228$"!D.^"HH^EH}^\H-^-*j^E4I2.79,40^"|d^\!sRenferr^*_f4^"=M^0+bUna fórmula^"c~l^'jB^'6%Renferrel^1*l^28(^F#8^!SI40.93^bkclliste^)!-47^5y{as investiga^#Y/de^-LE^##YShadow^#mV ^%!N^0#<7^*&a << Hunt^!MV^6*001,39.30^a"7Nad^!2#>>^&YJ un^!Y?549^"Y7^!!Srco largo refinado|r] ^%Wi^(W`
.collect 11304,1,438,1
.collect 2515,1200,438,1 << Hunte^'WONadia Verno^!4dney <0.2633
.itemStat 18,QUALITY,<7
.itemStat 18,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<10.5
.equip 18,2515^-aeDrui^3aLca^!oC9^!{;Lanza^"%;758^!%2Teletransporte a: Claro d^!YgLuna]^,!D^"&aMoonglade,52.53,40.5^b8kLogana^#.4rain^"ep^Cs!Loganaar^#)y^'tH^%pM^"V, ^2p>^1-h^(9N2^%0T^'tH^%pM^"(7 ^2p>^B'z^(9N79^#)y^'tH^%pM^".'^2p>^1-h^*0k^6#.^"1#^1!Y^20f^+Gn^6#.^!=g^5!Z^;=H^+?H^%'.Tauren/Shaman/^%)yhs >> Usa tu Pied^"!<hogar^"8oir^"5ECruce
.use 6948
.bindlocation 38^!H/^)55380^&'/!Tauren !Shaman !^%)yhs >> Usa tu Pied^"!<hogar^"8oir a Cerrotajo
.use 6948
.bindlocation 36^!B%^)55362
]=])
