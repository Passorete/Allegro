-- Tempo Suite · guía de subida de nivel. Licencia: Guides/Content/LICENSE.txt
local _, TS = ...
if TS.Guide.lang ~= "es" then return end
local faction = UnitFactionGroup("player")
if faction == "Horde" then return end
TS.Guide:Add([=[

#classic
#tbc
<< Human Mage
#name 1-10 Bosque de Elwynn Mago AoE
#version 1
#group Alianza Mago
#defaultfor Human
#next 10-12 Loch Modan Mago AoE
]=], [=[
step
#sticky
#completewith next
.goto Elwynn Forest,48.171,42.943
+Has seleccionado una guía destinada a Humanos. Deberías elegir la misma zona inicial en la que comienzas << Gnome
+Ten en cuenta que has seleccionado la guía de AoE. Suele ser mucho más difícil que el de mago a un solo objetivo, pero es MUCHO más rápido
step
>>Elimina tu Piedra de hogar
.goto Elwynn Forest,48.171,42.943
.target Deputy Willem
>>Habla con el |c#fAyudante de alguacil Willem|r
.accept 783 >> Acepta la misión Una amenaza interna^"#3^4"k923,41.606^2"0^%!jMcBride|r
.turnin^%!NEntreg^=!A^&"FMarshal McBride^'!W^3!JLa limpieza del campamento kóbold^"#3$"7"k5261^3!JEagan Desollapelambres^"#3^2"k6.2,40.4
.vendor >>Mata lobos hasta tener 50 cobres en^"#Zos para vender. Véndelos y compra 10x aguas al Hermano Danil.
.collect 159,10^#"txp 2 >> ^!"Aenemig^&"9el nivel 2^;(@,40.2^*%+|c#f^3#.^('L^%#H^0':^4#.^%%@^"#.Peltskinne^'#S3^4(nL^!";^",Qfronter^9(A6.1,40.7,40,0^7"n37.6,40,0^3"n7.6,37^!"T,0^5"n1,40.7,40,0^7"n37.6,40,0^3"n7.6,37^!"T,0
^#"Ca los L^!";jóven^"""l^#,d^!(gob^")'carne
.^%4& 33,1^8#w7.4,35.3^8!v9.7,3^")K^7!s4,35.3^8!v9.7,3^")K^7!s4,35.3^8!v9.7,3^")K^'!KAlimañas^%+k^(!-
.^%4& 7,1^A'B^7%m^N&{^"%G^0&<^L%/^!!z1.5^()C^!(b la basura, luego^/.K^!6V^-.9^z47^5"9^?2)^=2e15^3+EInvesti^""0Min^"1}Eco^'+P104^74dcarta glífic^%!jxp ^!":^:-d3^:!i5,36^:%Z6.6,32^:&#8.6,34.0^:&!5,36^:%Z^N"3^#+5Trabajadore^&+&^(*m15^<-e7,41.4^"#B+1110^%5C^,#3alcanzar 1110+/1400xp de camino de vuelta al puebl^#<S^2!67.7,41^*5M^,(?^y'[^"%W^0&V^8%>^<%{2^46DRefriega e^!''Ec^&<SSube las escaleras^3!79^!(G.7,15^71h5,40.0,15^71h661,39.40^'0BKhelden Bremen^.0'Khelden Bremen^)/Y^#+#^4?B^,*b.trainer^!"!pr^!%-tus hechizos^!&"lase$"==u18^3"!^"-tdad ^!%+dron^9<!53.7,52.2,6^5'}55.7^"1v6^5'}54^"%@9,6^5'}^w"3^*:dMatones Defia^!K3spójal^%A'^%:4Pañuelos^)-<8^<6q^(%&^O#`^%*.^!#!^0&;^3"f^3#w^%#+6^6DZrecompensa por Garrick Piesuaves^'1590^4=bMilly Osworth^\+g, repa^9+(^@(U^!!j31.7^8'`0.4,27.0^7'`^!!j31.7^8'`0.4,27.0^7'`^!!j31.7^8'`0.4,27.0^7'`^!!j31.7^8'`0.4,27.0^0'9Obrer^&;Gmi^*=421^&&>xp ^!06^:6Z5^"!;#era/som^2!650.7,39^0EI^*"6^),b^#"O^0%,^+"6^&5Q^*!.^()N^4=/La cosech^!UO^!!/^#"Hsom
#phase 3-6^<":^&5Q^*!.^s!w^+"G>>Despoj^"#ECub^"1Uuva^!#9^#>Ko^5(,5,49.4^)F-904^9,457.5,48^!!{^##J^%)dy despoja su Cabez^)#.6^*"}+117^0"o^18/^.8K75+/2800x^4(-^&&W^z)D^58C^1'=^>'{5 >>^1Cgform^!1Dl^"T#imi^;=*^u7)^#%q^!0/^3Dl^>/p^w=(^";.^0%b^0:q^=AQ5^4-Y^"%j^!!-Villadorad^#%Q^(+;^!@Wpo^!g'^%@M principal^6?V^!",^8?\^!NW1.3^:?\471^!Li86^&%)Brother Neals^1"%^%L%Neal^*Mi^"&'^2B'^L%h5.6^!1(^&%)Falkhaan Isenstrid^0N6Falkhaan Isenzanca^!Mi^&A85^4<(Descanso y relajación^&--ftcore^MnI39.5,60.5,200^!.|uere^!!>suci^!.u el Áng^"kDla Resurrec^!!5, o corre a^/'1^2"w^!6y5.9^(:N^"b~^I:>42.105,65.927^:(}Dugha^)DP^"'T^6#J^.'5^-'yDughan^'<6^!b'^23M^!G[Abisa^9Qo2.9,65^%F">>A tu izquierda ^!mA^!S(entrar^#63Posada^3"y3.283^!!u21^&#&William Pestle^.)4William Mortero^((k6^!'8^1"Ys vela^!4flo^&QB^9/D3.771,65.80^'0~Innkeeper Farley^1%,Tabernero Farley^*.O^"(\^0#O^4(B.home^!#Tstablece^0pO^2-0.xp^"0(^:;a6^8"73.7,66.4,12^5+`3.2,66^!8J^'Ik^/LM.^WIb2.1,67.^'&@Remy "Two Times"^.'oRemy "Dos Veces"^('K4^4spIntercambi^!:spolv^!:sor^#Sp^3.2BoarMeat1
>>E^#`da matar^!&yjabalíes^!y_vea^#Jjconsegui^#hA de jabalí^'nT769,4^7!<34.486,84.25^'&@"Auntie" Bernice Stonefield^.'o"Tita" Bernice Pedregosa^('K8^4_~El collar perdid^3<u34.660,84.48^(>ca Stonefield^.'oLa vieja Pedregosa^)"[^44i¡Princesa debe morir!^9&ECandles
>> Obtén V^),uK^#,g cercan^*PF60^%A9^&&?label Candles^13~>> Obtén P^(&P^%,pK^#,g cercan^*PF4^&j}#label Dust
>>Grinde^**"ci^!)oest^"8uel exterior^#3!^"H4^3)5132,85.72^/?KB^!>@Maclur^):`^""N^1sa^/"5^%7B^!>@Maclur^'9i8^4N5Un pastel^"+H^!!Z^*#{^',"^6/089.^'=?Maybell^&!T^.ECaybell^)"G^%\-0^4!AJ^'uOamorado^92Y2.4,8^!HD^&8"V^!.F^%}/^&|ktod^!!7leche^!+Qpueda^#2Y^8:!^*NI^5+\^%WOC^V+729.840,85.99^+73^!1aommy Jo^,)b^%V,0^5B-J^'uOamorado^'UO^'!{^(.B^&&O1^4i'^'",la abuelit^8=U32.5,85.5
>>Term^"iU^(1=l^!f"^."w^#+"8^'M.^>0g^I/{^%)5^5!V^2(#^%!)^90:^&(D^4ENVuelve^!"'^('p^""P1429,34.945,83.855^*"/la^"<zbuel^,-}^%!b1^5FC^'",la abuelit^'AzGramm^*4:^',E^48eUna nota^"#N^#?:^22%Kobold^v2hGold^#0Z^c1J$"M0T^5BJ^."V^<.P^48eDiente^!2NO^%>'^"N4^!H!^:#10.5,82.3^)&(2^'#q^#05^)!-ro^+/tel C^"4Ude^%*(^7J)78.1^),!^&#s.xp 7+16^!K%^;z<600+/45^!Y~^"%thidewindow
#requires^,&c^)3SGoldtooth
#requires^'%`$"8<P^%"=^!!D^1By^(!,^%>'^'#ialgun^!cz^'ZTregreso^,P8^"%m269^>%d269^'%<^;Ec^@Eh^AE(^#!y^"DU^2N7^7D:^6EA^&D`^4JlUn peligro^!"Aolor a pescad^#!F^EP#$"2OS4^!Jl^40`eligr^2#C^<T\3^4F|Más preocupaci^#w*^#cf^CT:^%#p7^7vbCante^"M~Jasp^9K`^gV`^*QW^@Q2^%cg^5!B^7PG^4QI^&Pk^497Un enví^#,bVentormen^!3e^%:;^5%f^38v^'?8^!&a^#i;l^#`5^#iv^%BC.xp ^!K5^:TF8^##pmoney <0.125^4SZ4.0^-%=C^"Bcuna bol^!Jq 6 ranur^""QBrog$"iT(^+Ve^&%6C^"BcAgu^!%i^#uw^#-5^"2L40^*2vMúrloc^-6=^"n~ójalo^,A[Hoj^!%ialga.^!O4^#Av^)-vla isla si^!H_vía necesitas^%4#^5~d6,63.3^8~B1.4,64.6,5^6~@7.6,62.8,5^6~@6.4,66.6,5^6~@3.8,66.8,5^!~@^&7n11^(8{Ve ^#(/na y sigue^#w8^"u0l medi^3SG61.8,5^!&<^5~@60.4,50.2^(7p7^:CY73.973,72.179^1.mGuardia Thom^"h?^%j*^5L\^3-#^#?Uuard Thomas^'-E^4@'Encu^!gu^#(-g^""-s^%S2^'!,5^42YProtege^!Ivfro^!1g^9N;Prowlers^+MwMerodeadores mi^!gu^!(nes otras^!!`^"!D^&"|5^&%>^4_[ears^+MwOsos mi^!gu^!(nes otras^!!`ones.^"-'a cual^!h+a^&M_^("~52,^#{:^2"g2.7,60^!a+^#!w^5.3Encu^!gu^#(-g^""-s^%S2^'!,4^434Descubr^!#}dest^#|)Rolf^7"m81.38^!0v11^'b#Supervisor Raelen^1LaSupervisora Raele^!:F^%'D5^5!sEl cumpli^!#}^"*yplaz^8<'8^!-76.1^F78^4%Nu^%J?Mantente atento^#"8fard^".&tronc^!./^#7'^"v[os árbol^"%i^"T613872,^#2j^%Y6u^"BT^1!579.8,55^!ss >> Ve^'.tcadáver^!*w^#"1^7!;79.8,5^"P9^%#[^*.0alreded^!G}l cadáver. Atra^!+8os 2^'!Penfr^!%#^!%fs cabañas, aléja^!4`haz oveja a uno^'*vma^"3W otro, luego^#41l^%!P^!*@ha^"69o oveja. Despoj^+"C^"zGsuelo
>> Ten cuidado y^"*Aest^'&dpuede ser difícil^'@<^5.n^9(O^&>0^4:s^%ve^%/'^8"*6.8,62.4,4^50A83.7,59.4,4^50A76.8,62.4,4^50A83.7,59.4,4^50A76.8,62.4,4^50A^,!k>>Inicia tu^&Kgy t^#`/^!-E^&*u^B*A2^2!6^s-{^%~.^#,y^4hQ^8,W^#**^&2I.xp 9^>?-9^+*0^!14^1!579.457,68.789^'-lara Timberlai^+-O^!->ara Timberlai^)-)83^3#fArtículos roj^#:"in^8,B76.7,75.6^8(U9.7^"'t^7(02.0^"(;^9(T7,75.6^8(U9.7^"'t^7(02.0^"(;^#'h^(.Uúltim^).L^!@E^=9"^,7V^F60^W;G^"90^0%F^28t^%%W^"*\^2OG^,*@^;:8^!#Y^19p^"""el i^!!l^!3e^,!cDeputy R^!H\^.QNHaggard^6QN^#!YFarmer Furlbrow^&![Farmer Saldea^+)@^%#*ranjero Salde^"S:^&g-^4!:^'#4Gryan Mantorreci^%*w^4>U^!zh^47&as Escrit^%I[los Páram^"(EPon^!Z2^%6GDefias (botín raro)^(-3972,1,184^'KW^5i?L^"HKrit^%I[Cejad^8G~70.5,7^!D@^6B;8.1,77^!;E^7!?2,8^!J_^6,T0.8,80.9^7!B^G!K^!;E^7!?2,8^!J_^6,T0.8,80.9^7!B^G!K^!;E^7!?2,8^!J_^6,T0.8,80.9^"!B>>Empieza a dar vuel^!8} la granja,^!8indo^%"v^"LKojándo^&LA^'qnpañuel^*jP83,1
.isOnQuest 8^#`>^&0g^##j^2!<9.4,79.2^'1f^#!?a. Us^"VjPo^&Y5Sana^"Y5inf^&oja^!h)si es^"QPario^">B^!SF^#Ya^%S9la^!l0era
>>Tambié^#=Ws salt^"l+un lado a^!>w^%?[val^"[>l bord^#?\^#"T^""+matar a^%!@a y a su^'F|^)!m8^'IBoftcore^9~(^4:#6,69.7,12^!g2uere y resuci^!6I el Áng^!<s la Resurr^%Y7si ti^!{Qpoca vida,^"*! contrario solo corr^!*"^'9Le^..z^:@z5,68.^\5Q^%n{^!;5^05G^6:{.is^!)&C^')8^)")Redridge Mountains,7.87,73.85
.zone Redridge Mountains^.m\de^%V7a Mont^!E} Crestagran^&Io^@%C+^"#Ta man^#:k^*Fsquí^#"#Redridge Mountains,11.2,78.4^-%K>>Reaparece^>#C^#"#Redridge Mountains,20.8,56.6,1^!qgReaparece^>#C^-%K^"""Redridge Mountains,30.6^!@5
.fp Redridg^+&B Con^"_5la rut^!bMvuel^!,F^9%vhard^##6C^!)C^&M[maes^#,Hvuelo.^!J=extremo^&J9^!+|no atra^"-&aten^&-v^*#|ni mori^%JM^"&". Procura no salir^!6C^&_.y m^&7%lert^%{T^#!(^>!B^+&B Con^"_5la rut^!bMvuel^!,F^8%v.hs >>^!.%tu Pied^"kvhogar^"+}ir^,tm^Fj|No esperes^!+c ev^#C@ rol^5iJ^GpG^#ma^2os^:mU^1"!2.2^!ik^Kuo^"@K^2[Y^:@1^#AA^!s1^2os^/qt^<ta2^6@Kl Cuart^"(qArroyo^!hl^%gj ayu^:"+1.706,65.544^'.Kmith Argu^'?tVerner Osgoo^/}:Verner Osbi^*Y0109^4b*La tare^!#vElmor^Lyd^`y0^Y(9^&ti^6AW fug^#"c>>Sa^%.qposada y v^(,vsur^6)%,89.6^(#kybell Maclu^!-"^+!eMaybell Maclure^*'\^!AW^3%6fug^8"c34.660,84.48^'PUMa Stonefiel^/!iLa vieja Pedregosa^)3o^!t5^0%6¡^&=ldebe^"1t!^7"N24.2,74.5^4K{^1,Wyuda^#HCa^%,B^"Ki^(!E^#*M^0!4^K*4^'@|^!Gn^!"GWestfall,60.0,1^!0f^4K.^9JY^"G3^)#"^"Ga^0!4^AGEWestfall,59.918,19.41^'#`Verna^'J~^1(ma^#G4^(%}3^!+A^0*Fstofad^">E^4HY^3"k6.416,30.51^)@Vlma^2Pf^"@/lma^)P>^%22^51C^A!E^NCB^'"_1.7,49.4,15^!if^NBJ, ^%AG^!E"ina^!7JCentinel^*)Q^'"_6.327,47.520^'Sw^!ObStoutman^1,E^.Oc^)#M^"P*^0#;^>Om^-"e7.002,47.16^8-L^&#+Q^!,4rmaster Lewis^1+"Intend^!=BLewi^!\9^#(s618^4k%Mensa^!*fa toda pris^%?Cphase 3-6^<(&xp 11+37^#%M^0dzalcanzar 3750+/8800xp^5#M6,52.6^!<oS^##V Hill^><U^2#e^-"kTho^),b618^5[MMensa^!*fa toda prisa^&#+Tho^'(v628^4k%Pro^"<M^"dkVentormenta
.fly Stormwind^!oouela a Vent^%!G^(%:^&!:Classic,56.2,64.6
>>Elig^",KCohetes como^!?;mpensa. Tienen un daño muy bue^!CAse^"Pjn us^%AJ"split pulling"^'5)organ^58IMorgan^0?n6^5"eUn enví^#DJ^)!K^"&Iera/som^#%6^&!:Classic,57.1,57.7
.tr^!2Z^!!upr^!(%Espad^"/y1^!I*^)%;^&!:Classic,74.3,47.^'5*Osric Strang^.#-Osric Strang^)"t^#!y^3cz^5!Y>>V^!(%y R^)yj^51t^/#g1.8,12.^'>\Grimand^%?{^//aimand^#?{^+/<^!@@^3;n^8@&^/#g1.8,12.^'>\Grimand^%?{^//aimand^#?{^)4l5^4o,Una^&T3a Pico T^+%(^=1}^."s63.9,8.3,^!UOEntr^%1.Tranvía Subterráne^###>>Tom^!=,tranvía cu^![kllegue^%{6baja cu^![kllegue^%{>^!WS^(&=nty^0&'nty^)346^"+\^0v- por^!`Irat^#`@^&"(s^0"C^#Mhflau^"75las ratas dispersas por ahí^(_Y6661^%_J^=!Anty^))(6^6+\A por^!`Irat^#`@^&"(s^."C^"#'Ironforge,77.0,51.0,3^*"aForjaz^)&5Ironforge,55.501,47.742^!1"Ironforge^>0lForjaz^42PIronforge,27.17,8.5^3*Ptus hechiz^#W0las^&88^<#@Du^!2#ogh,53.5,34.9^#[M^#I[^/#MDu^!2#ogh,60.1^!75,5^'jwDu^!2#ogh,63.1,49.8^&&@Rudra Amberstill^.&2Rudra Semperámba^!6,^%+9^8J)prot^'QHl rebañ^:qf^(!,Du^!2#ogh,62.3,50.3,14^&jvDu^!2#ogh,62.2^#=a^!QlSube est^!f5^#pYa m^#U;^%'4^#hIVagash^(gQ^#1F^%g?su Colmillo
>>Atráelo^'ID^#ep a^!I<^!%>rancho. Asegúra^"E#hacerle 51%+^!%>^!3.
>>Ten^&Whya qu^##0^%%d^!8n ser difícil^2#V6,46.1^2#V78,54.^"pq^&,N314^&,A^|'"^%E+^9N&^:%V^%"jlgun^)`5^&f4^0#V8.6,54.7^(@>^!4Cdor, comp^!oVmida+agu^*:(^)#N8.7,56.^'B/Senator Mehr^"M+hall^3I(Senador Mehr^#[isant^!LV^#%~43^41*El servidor públic^*0p^)"O9.084^!H23^'"<Forem^"Gtne^5N}Supervisor Petroceja^)E243^!*.^/!3¡Malditos troggs^*Ql^("O7^!dp6.6,3^2,{^!wJ53.3,3^2,{71.9,50.7,3^2,{72.9,53.1,3^2,{7^!dp6.6,3^2,{^!wJ53.3,3^2,{71.9,50.7,3^2,{72.9,53.1,3^"w?^#)\los Troggs^"2j cueva^(&n432,1^(&n433^&qG^&<zxp 10+63^!Im^:Ig6350+/7600$"1'd^#+M^#&E^2Z5^3&*^B1!8.9,5^+aM ^@a?$"+)K^#+M^#(6^3W@^4'v^%!+--xpgate^#Iy^7)Y^.0(^"#k^%#b^#/hx30 bebi^#H*nivel 5 a Kazan^2:[Coc^"N8 Ghilm. La^&_krás^"58a^!,8r 2^!!{ones adicionales más tar^+[g^(!/83.892,39.18^'22Pilot Hammerfoot^1"jPiloto Podomartill^)ez41^7jGpiloto perdid^5-`79.7,36^!GP^#"51^8`@piloto perdido^',I1^4h:Vengar al pilot^,0i Sarnagarra^:5DGarr^%w|^)%m0.0,36.4^).317^68J^s%b^&"l^5JJ^3!o^/%t4.4,31.1,25 ^!:pavies^"Ftúnel^#:fLoch Modan
]=])
TS.Guide:Add([=[

#classic
#tbc
<< Gnome Mage
#name 1-10 Dun Morogh Mago AoE
#version 1
#group Alianza Mago
#defaultfor Dwarf/Gnome
#next 10-12 Loch Modan Mago AoE
]=], [=[
step
#era/som
#sticky
#completewith next
.goto Dun Morogh,29.927,71.201
+Has seleccionado una guía destinada para Gnomos y Enanos. Deberías elegir la misma zona inicial en la que comienzas << Human
+Ten en cuenta que has seleccionado la guía de AoE. Suele ser mucho más difícil que el de mago a un solo objetivo, pero es MUCHO más rápido
step
#phase 3-6
#sticky
#completewith next
.goto Dun Morogh,29.927,71.201
+Has seleccionado una guía destinada para Gnomos y Enanos. Deberías elegir la misma zona in^}%}bir en AoE s^>#{jugar con un^<#Ocon los recientes cambios del 100% de experiencia en misiones, también es^"#(lent^#"y>>Elimina tu Piedr^!%)hogar^="G.target Sten Stoutarm
>>Habla con |c#fSten Brazorrecio|r
.accept 179 >> Acepta^#!2ión Los e^!!I modistos^""w>>Mata lob^"!Fspójalos^"![conseguir carne^0"G8.7,74.8
.^%)V 179,1^"!w.xp 2 >> ^!!nenemigos hasta el nivel 2^"!w^.!=30.0,71.5
>>vende la basura. Compra 15 Aguas. ^'!n adi^!'6les si no tienes sufi^"%k dinero
.collect 159,15^"!w^<#P^A"wturnin^%"HEntreg^>";^3#1^%"O233^3"DEntreg^!#_correo en el Valle de Crestanevada^&"P3114^3"DMemorándum glífic^##z^1#P^"#:^&#2Balir Frosthammer^.%:Balir Martilloescarcha^*)O0^3!zUna nueva amenaza^#/p^2/\Rockjaw^%(na^!+oTroggs Comep^!*`s norm^!&:^!0Sn^!-Gres^*'}0^&'m^.!C6.9,72.7,30,0^0!E5.1,72.1,30,0^0!E6.9,72.7,30,0^0!E5.1,72.1,30,0^%(na^!+oTroggs Comep^!*`s fornidos^*'}0,^5';22.601,71.433^.%:Talin Ojo Ávid^)#v^#"u^0#b^L)M^#'{^"!WKeeneye^''48^4)hCazador de jabalíes^()t^4(o^K)M^6"32,72.5,4^3#90.5^!!s,4^3#91.1,69.0,4^3#92.8,69.6,4^3#92.2,72.5,4^3#90.5^!!s,4^3#91.1,69.0,4^3#92.8,69.6,4^."uJabalíes^#3gzona^)"D83^7%F^*))^3'Y^H(y^#'9^0(A^2&}^&3m3+86^!-6^13_alcanzar 860+/1400x^1!53.0,75^7";4^<#)7.7,76.3^5"93.0,75^7";4^<#)7.7,76.3^"!u^",hlabel^&,J^/!35.076,75.71^/({Grelin Barbablanc^!-D^&(O^!&Z^j(A^#"7Whitebeard^(-d^!:'^0;ba c^!38de^!))trol^%&w^1"i,76.0^&!*Nori Pridedrift^."HNori Rumborgull^);v336^<,|u^!@Afu^"!ade albaza hirviendo
>>^!3>vez a^!,uda, un tempori^&',5 minutos comenzará. Relájate y sigu^!94^!?I^5(Y^!:I7^!9=Sube aquí arriba y m^.0=si aún no^!))has terminad^!89^/2#^33&Scalding1
>>Si fuiste demasi^!?Pento y fallast^!#=^%%jcronometr^!%#ve y acéptal^!'<nuevo^8'),$"O&j^1#-8,66.4^&&iDurnan Furcutt^0:1Durnan Cortapieles^()"^%%~^8(l^?%W^))~^'!P^1#-8,66.4^.&MDurnan Cortapieles^()"^%%~^8(l^?%W^6%J^(&\5^3&NDevuelv^!(7taza
.vendor >> ^,EL^8*I09,66.366^&%KMarryk Nurribi^/'(Marryk Nurribit^)!v^#AV^0!b^2A<.trainer^!&Npr^!EKtus hechiz^!J5 clase^%GMCorr^!.Ovuelta fue^!I7l búnke^3I-^l@i^&CJ^!2}^0!b^4?Q^8Em^''#^%K30 aguas al^"&vdor^,JD^#61^1C53,79.2^5Bw2.7,79.3^5Bw0.9^!5_^5Bw2.7,79.3^5Bw0.9^!5_^5Bw2.7,79.3^5Bw0.9^!5_^-BSas C^"Side^!3B Pe^'"+^*:y2^./%^")cMug^{37^'(i^!'L^0!j^.'5^73;^U;g^#9u^1O:^29W^?:;218^42Ll diario roba^&/srequires^4"y6.8,79.9^5%79.0,79.0,15^1%430.6,80.3
>>Entr^!Vvl^%9WTrol^#Q*a Grik'nir y d^&T6^!*8Diario de^#:4^(#@218^%#2^%#llgun^!O&^#>mde camino^(*Ha este punt^33_1,75.8^L;\^"&?^14W^-&&^@&f^7?ms observac^!_g de Senir^%"S^##=lgunas criatur^"*Q^#"1^#Y}^8!z33.484,71.84^+Vlel^"1uontaraz Thalo^)4n2^8':s observac^!_g de Senir^'2=ountaineer Thalo^'K742^4QdLas observac^!_g de Senir^5.B3^"O!^'/gHands Springsprocke^12&nit Piñomuelle^(8V21^"Du^/"lSuministr^%b~Tannok^5"<4.^!L@6,2^2+735.7,66.0,^!"sAtravies^!aptúnel^9@yBoarMeat44^'&D^!,j^&K(^"b|obtener 4 Carn^!6<^#K(^"b|despué^)T{317^;@{Ribs^'&D^!,j^&K(^"b|obtener 6 Costill^"&,^#K(^"b|despué^!T{^"3H2886,6^%&I^!A\^&K( ha^!ejl nor^!%urumbo a Kharanos^0"76.4,62.9,4^3*s7.7,60.5,4^2*s43.9,55.7^!Pm5+241^!4O^:P_2415/+28^!P7^##|oftcor^0h\47.0,55.1,1^")jMuere y resuci^!P[ el Áng^"ppla Resurrección, o^"LJ^#">^%"#. Asegúra^!F<^!`4tu sub^!n@NO sea Desfilader^!.z^@W;46.726,53.82^'>/^!)9^)-1^.eYenir^4.*^#)k^K*e^"#|^@ou46.7,53^*9p^C>e46.8,52^(I2Ragnar Thunderbrew^.#?Ragnar Cebatruen^"0v^%EC8^4J4^2*+^!"`cerve^6:%48.3,57.0^!'o6^>m|^#)Q^1'"217,52.195^(Z,nnok^:AA^"-I^9@|^%-z^0"f^:-\>>Piso superio^0Ao47.5,52.1^MBj^1'"4,52.5
.home^!"jstablec^!%U^,wt en Destil^!|K^)'<^)Je^#ETtanta bebid^"QC^!%Y5 como puedas permitirt^6![6.021,51.67^'*QTharek Blackston^0ajharek^#wunegr^)mT40^43mHerramienta^#"lBrasacer^8*}9.426,48.410
>>NO mates^#0Cos^):y^&%-Pilot Bellowfiz^173Piloto Bramiz^)'017^7vTs^("vdel reactor a vapo^55)49.622,48.61^'4dPilot Stonegea^+*p^+"dRosca^"ow^*"L^5w+l Cubil Par^%CY^.!W50.4,49^!)/^#MFeldin Steelgrill^/M/eldi^!y:^%%"^)/s^"%P^0*0^@%8^#G\^(7|^.!W50.084^"#`^'G6Loslor Rudg^/&)Loslor Rudg^):"5541^4v1un^!zT^%67Es^!'Y^%CY^.!W52.0,50.1^4d<51.5,53.9^4d<50.1,53.9^4d<49.9,50^6!:48.0,49^6jI48.2,46^6!:43^"/?^5jH$"&"*49.9,50^6!:48.0,49^6jI48.2,46^6!:43^"/?^5jH$"&"*49.9,50^6!:48.0,49^6jI$#O#T^L#T>>Obtén^"0Bbjet^%5p^A/)^-C&^+C&^5}U^-0`^?/o^&_@^!/@^1;a^@/(^50.^'3Y^4W.La taj^&1:>>V^"Z3^!!nPos^!u)^08l9^!;;^4K&^(:L^a9Y>>Puede^!p[prar un Cuchillo^&Gvollar^&d( la posada si ^!Tmseas, es mejor^!C\un bastón^#=qque^"H9gas un arm^#"Estadística^5t-42.5,54.8^5%E2^":J2^5%E1^"%p^5}z42.5,54.8^5%E2^":J2^5%E$"&"*$"&"*^+"*^#(w^*\?^&\-los Wendigos. D^&[t^,N>sus Crine^+O/3^'[CDespoj^"DZaj^1'44.1,56.9^(*(5541^&N}^#7/earFu^1AQ0.6,62.6^4_/40.682,65.13^'6ZHe^!EJRumblesho^/SMHe^!EJ^&5G^()*^%;t^1q6^6;U^(,LV^!G"y repa^&LAxp ^!.w^:I}7^Dc?^/"/35.2,56.4,5^3W~6.0^%3>^2SQ4.6,51.7^'DHundra MacGrann^/D.undra MacGrann^*?Y^6`s re^!MI^"aC^!+3Tundra MacGrann^7n/5^!DW^),MV^#mG.^%,B^"*V20^#,5^!B?^#,*^2isEvershin^0Q%30.2,4^1h;Rejold^!Kad^,5%^5gc^'3O^&Quejold Barley^!Q\^'#@9^3#5Un fav^!4<camb^"iW^!0_rri^!W7^#3L^'#@^4{4L^&PN perfect^8u+186,45.53^'DZMarleth Barley^2Q\Marleth^!Kad^,GO^4IPRivales acérrimo^#0%^#!C^!\S^'kP^8!<31.5,38.9,6^3k&8.3,39.9,6^3k&8.7,43^!b.^2!<5.8^!V6^5!?5.8^!V6^4!?^!{f51.8^4!?^h!l^!b.^2!<5.8^!V6^5!?5.8^!V6^4!?^!{f51.8^"!?^%,lOsos, J^&c5y Leopardos. V^!_Nnorte->oeste->su^+<*9^,;w9,2^*0S9,3^%,GTermin^!)brecolectar^"w:^0Wa^)0S84^%/Z^3%)9,45.725^I'k^!,p^0-W^G,V^?-8^5o{Regresa junto ^!OUmiz^#!visQuestTurnedIn 384^"38+43^!\O^:gt4360+/45^'gJ^!37+3735 ^#2e^5gn3735+/45^'gJ.hs >> Usa^1Z@^!3iir^)i6^=Zw^'>Yuna Malta rapsódica y una C^#+bdel T^!Yt a Belm^,"*^!"v^#it686^6!y47.6^!b7,1^5?'71,52.69
>>Ba^!<[s escaleras, luego h^&(MJarven, y dal^!CG^/"=
>>Espera ^"Blal pasar el ra^!Bvsobre el^%'Ms^!ktde "desprotegido", luego entrégala^((0^5W)^00'^'0H^4U,^-&Y^#0\$"(hW^%(.^"gC^0'}^?g+>>^"9Ola receta cuando vayas a ^!hir^!*Suev^%TUxp ^!3c^:?)8^7(S^NiG>>^+qwa^"i3r Polimorfi^6e0^8Jg^"*z3^1:~^!''taberner^5[K^mpy^%|28^4cTPoblado Pe^'je$",bu^&%p^!aZ^0">^Bg=^+Td^[j=^%!B^6vw^92J#era/som
>>^&Iael edifici^0D84^!7C9^**5zzle Sprysprocke^/FZRazzle Engranágil^)kp^5BFOpera^!z6 Recombobula^!z6^5"Q3.1,45.0,2^3|<2.1,45.4,2^!=uC^!z,por^!(Vampa^'}DCardalu^%25^0G7^!4L3^5G>1.5,43^6M=39.7,40.0^5!92.1,34^%!;^"NPej^"OB^&-pe^"U? zona. Ten cuidado si necesitas limpi^"2Wcampamento central. ^#Vkatraer^!OA^&-p^!OUs cabañas y cortarles la líne^!69v^##8(LoS) detrá^!+Qlas cabañas si necesitas 2^'-qmás. Si tienes mala suerte, c^!"%^"!nla otra zona^*NQs^!NDs^#%ksuelo^*;h5^'NZ Lanza^(,G al Viejo^"*;hielo^%2!d^&NMs car^!Nm^.:b8^#a!^*;h2^7@b^eO/^&.6^!*?^3KA^ZM|4^"K}^51m^2Lm^!#H^2LUStout^l@Y^!)!^3KA^.IJ^??!4^5tI^%8{^!yi Brillan^6zp^mI"^&#a^5ZO^:=:^&2J^'Mz^4%M27.2,43.0^4`W24.8,39.3^4`W25.6,43^6aA24.3,44.0^4`W25^"&E^&`7^(_vGnom^"_Tia^9_c^"13aj^!I'Piño^+_<412^*H94^((Vxp ^!F?^::D9^4"-24.5,50.8,^!CT^.`-^4"-22.1,50.3^4`W21.3,52^%qs^*%(Rebanacabez^!+qntr^!Kk^&!k^'##287^&d8hardcore^%F,^#3#s^!2Y^%0Seste rincón^*!o^/!93^"`"^)#&28^&pC#softcor^0T_23.4^"tH^!*NSub^!>}r^!'Oo^%5D^(!h#softcore
>>S^!Gjabajo, mueres^!/1ué^0.|23^"`"^)#&28^&pC#softcore
.deathskip^!"euer^"abaparece^#0*Ánge^!K\la Resurrec^(6>#hardcor^0T_^*=C,15^!8}^4Hlsi está disponible,^!75o,^#%;a mat^!Fl^,)Z^=NG^*CB^BBy^#-v^#BG^0-g^2B.^6C5^&BO9^4IJLos informe^%1`^%-2$"">"^#-v^#<q^0-g^O<U6^!{&2.6^4ey6^!;~9.8^'0!udra Amber^!GE^/1!^!!BSemperámbar^*d`^!Ma^2f2^!PM^")/^#|ybañ^#F2^&7T^%*0with nex^02v62.3^".B14^2!m^!sP9^!SN^%+C^!?1par^"J|la montañ^&{z^#-pVagash^)0g^-qH Colmillo
>>Atráelo^'A5guard^";Lsur^"|yancho. ^+K'hacerle 51%+^!Ijdaño^![u^'?#y^"Q,^!?1^%"Zp^!PWser difícil^0!k2.6,46.^+\?^7[2^Q!V^2'{^&9p^5T\^='@^Psy68.6,54.7^(>2^!SW la basura^&oHal^!A. comida/agua^".1^"C-ari^5L/68.7,5^!oc^'+vator Mehr^"M:hallo^+::^#K<Senador Mehr^#.Asant^)NN43^4;OEl servidor públic^%''^A&s8.9,55.9^)>2^!SW la basura,^+tW^.!i9.084,56.3^(v7Foreman^"#jbr^4#`upervisor Petroceja^![b^&#*^4N`¡Malditos troggs!^4!N70.6,56^6L/70.8,53^6LO71.9,50.7^4Kh72.9,53.1^4Kh70.6,56^6L/70.8,53^6LO71.9,50.7^4Kh72.9,53.1^%KD^(9cTrogg^#I|^.9:432^*j343^&~q^D!HForeman^"#jbr^4#`^5'P^%5f^"'0^0-I^5&t$".)E^|+*^%5f^")}^3ZC^4)`^/!s7.1,5^"Qn^4#l7,58.2^4@.71.0^!LN^#@.xp ^"et^!"\^"&h^-k)^&A810^7+B^4,7^%&@c^)Oz^"7#^3eua Kazan^2gICoc^#vbGhilm. La^&V%^!V<^!7+a^!--r 2^!#Yones adicion^!kYmás tard^5Lv83^"J1^-cAHammerfoo^+<7^+a4Podomartillo^*\o^!GV^2/{p^"a,perdi^%b(^-q<^82[79.7,36.2^(;l^5u+El p^"a,perdido^(MS^4d8Vengar^!ly^!a,^,7MSarnagarra^:78Garr^0J78^!aj6.4^*Mp^&K&^2&*92,39.18^':B^Z%b^&"h^5D=^5!k^%Q@po^!(`túnel^!I"el^!;[vinist^0Fh79^!@d.7^4@b8^!>?3.5^4cd86.278,48.812^1%NMontaraz^0Qq^#TF^1oJ^4T,^&SHountainee^!DY^/TW^4?L^+T-^!(.Kadrell
]=])
TS.Guide:Add([=[

#classic
#tbc
<< Alliance Mage
#name 10-12 Loch Modan Mago AoE
#version 1
#group Alianza Mago
#defaultfor Human Mage/Gnome Mage
#next 12-18 Costa Oscura Mago AoE
]=], [=[
step
#era/som
#completewith next
+Mientras haces misiones en Loch Modan, guarda TODOS los Trozos de carne de jabalí que consigas y NO los vendas. Los necesitarás para más adelante
step << Gnome
.goto Loch Modan,22.071,73.127
.target Mountaineer Cobbleflint
>>Habla con el |c#fMontaraz Pedernal|r
.accept 224 >> Acepta la misión En defensa de las tierras del rey
step << Gnome
.goto Loch Modan,23.233,73.675
>>Entra en el búnker desde atrás
.target Captain Rugelfuss
>>Habla con el |c#fCapitán Rugelfuss|r
^&#H67^3#=La amenaza trogg^>"a9.9,68.2,45 >> Corre haci^!#4^!"-d^!"{Troggs^="a30.0,72.4,50,0^/"O34.7,71.6,50,0^/"O30.9,81.1,50,0^/"O30.0,72.4,50,0^/"O34.7,71.6,50,0^/"O30.9,81.1,50,0
>>Mata a^%&ugg Rompecantos. Despójalo^#&"obtener sus Dientes
>>Ten cuidado ya^!&Qest^'#1puede ser difícil. Corre si accidentalment^!!paes 2 enemigos ^!#4vez
.^%-V 224,1
.^%-V 224,2
.^%-V 267,1$"<+`turnin^%*7Entreg$#1**turnin^%'kEntreg^C'\Human^0'/4.1,18.2
.vendor >>Vende y repara^&&DHuman^0'/4.764,18.397^;&Zico Tormenta^("f353^4"UUna e^#"Oa Pico Tormenta^2&~Stormpike^&-y30^4-lZarpas asquerosa^',I^"!9#sticky^13_^'*'as Araña^!30la zona^+)TIcor de Araña
.collect 3174,3^+*(Oso^!30la zona^+)TC^%2\Oso
.collect 3173,3^+*(J^"2Q^!30la zona^+)TIntestin^"2eJ^"2Q
.collect 3172,3^=!B35.1,47.8,130 ^#"K^&.3por el camino^""+^(%|de cocin^!+Y^/7l
>>^".Va Thelsamar. NO^!.}blezcas tu piedr^!+Yhogar^92>4.828,49.283^&&UVidra Hearthstove^*'k|c#fVidra Hogartuf^!'>^#&4418^3&*Morcill^!+I Thelsamar^4%\.abandon 1338^!&*bandon^,'% pedido de^+&f. Esto e^#/Odesbloquear^,)Dtarea^!+Gm^2'S^!!O^20g8,48.6^((WCompr^!+Y1 a 2 bols^!+I 6 cas^"#l^"'Tlenar todos tus huec^"(i^!!*^5!i5.5,48.4^(!E ^#!:comida/agua (intenta ^"(y40 bebid^!!& nivel 5, 20 comid^!!& nivel 5)^5!i2.6,49.9,80.^36?7.2,46.1,80.^36?6.7,41.6^!0fcu^!?8 a Kadrell. Patrulla^,'f^*#f^1,LKadrell^:-dKadrel^)<:416^4%+ata ratas^&%71339^69_^C".^31?^&#61^C1%^?*w^,0?,418^#9?^41@^&#61^@00^?*w^,/O,418^#9?^41@^&#61^2/@^"D}^*/&^?*w^,.S,418^@9?^G4S^57*^b3k^%))^3;_^>(g^C8g^&0M^.(}^701^[8F^"""#label^)%*^/+G3.71,17.20^)46algun^!&8^#4(^!Jm^'3tconsegui^-5/^#Ja,^*6! e^&6oa^"6e^,0plabel^)%*^/+G9.3,27.0^)46algun^!&8^#4(^!Jm^'3tconsegui^-5/^#Ja,^*6!^3"t^4+=Gear
>>^"/:^"-mRatatúnele^)Gm^%4,^)GVOrejas^(Ej416^%+D^33V1^&K"Ve^"F8^!1"^"J`la cueva m^%QMmatas^#/5^"+A^""NGear^43W19.9,12^41G4,20.7,12^21G5.3^!E7,12^21G5.9,22.1,12^41G3^!(e,12^21G5.7,24.3,12^4Hw9,24.9,12^21G5.7,24.3,12^41G3^!(e^V#3^=#;^?#_^)%!>>Recoge^!0gcofres^"M*^#6|^&0Y^!%f. ^)M8por^#M)^!;c^%Li a^#8911^3M;los Geománticos lanzan G^"W|de llama (Inmunidad al Fuego) despué^!(4^!(hsegundo^)&Z30^%KS^2)74^!#958^b'@>>^!(>nta^!%Ur^%3glim^'3\uga^"'o^!0gKóbolds/G^(#z^3,M^<7+2$"H9d2$"E842$"*6f^./?2^2O-3,17.9,60^!@@rr^!-tvuel^!.d^%NY,^!!Undo^4Es^4){^1;Ev^/;0^3:p^!:U^TQs^"8"^09k^/7f^g9}^(LQ^|9/^'5T^+#m^""5Meat9^0"%6.9,10.7,4^7\M10.6,4^2CB28.6,15.4,4^5\M5,26^6!e33.4,30.3^5!?9.4,33.3^5!c$","0^6!e33.4,30.3^5!?9.4,33.3^5!c^%"0^/+g^8cZ^!9z^B*|^""NIchor^0"D31.9,16^6!A28.0,2^7!f33.8,40.5^5!?6.2^"!m^6%:0,32.1^5!B$"/"3^6%:0,32.1^5!B^%"3^23/^8#@Ico^:2@^/!<8.0^":[^4!A7.1,39^!!I^2"(9.8^"9P^4"*7.7,25^7#z8.6,2^!Oa^3!@8.0^":[^4!A$"N"n^3c7^9%)^&E~^:56hidewindow
#requires^#/7^1)YRatCatching
#requires^7)D$#:VU^#7N^#[/^07?^(Zq^"%*^?#d^keu^#7N^#d|^07?^8da
#era/som^0"h4.76^!b;^)9<^%`h^2awhast^'a\^'aJ^!&!^"aw. También c^"`f1 Sílex y yesca y 2 Madera Simpl^(/s4470^"tE^"%b4471^&*Lxp 12 ^%A5^&9vhasta el^%C/2^-O4^/k,^'#e^)#q^.%>64.82,66.0^/fpueba si Aldren tiene un Cintur^#m4hombre sabio. Cómpralo si te lo^"|Ps permitir. Guárdal^#S.^/m"^(!U^2!6^.%>65.94,65^!%%^#&mProspector Ironband^1(EProspector Vetaferro^(c6298 >>^2<#informe sobre el avanc^!@6la excavació^";G^(!Usoftcor^0ZL68.12,62.98
.deathskip^!"%uer^"?(sucit^!HF^#@1en^0jM^#!Phardcore
^!#u^,@8^)sd^)~Nedificio^3416,46.89,2^50002^!tn1^&%GBrock Stoneseeker^.,TBrock Busca^"sB^!}F^##W6387^2#LEstudiante^!*ghonor^.,TJern Corna^-D2^"#O^2zn^H#5^%%FJern Hornhelm^(_i1^2#LI^##3a Forjaz^6"f^#,#^%~Jedificio^3416,46.89,2^50002^!tn1^&%G$%@&d^E+y33.94,50.96
.fp^''v^"-Onsigu^!#Bru^'(d^,4n^-%JThorgrum Borrelson^(%+^#%~^0#v^1%c^(hO^#!(^/"'^('99^3#}Vuela^&#\^(!3fly^!1#forge >> Vuela^/)B^#NJ^!#4Ironforge,27.15,8.57
.traine^!"gApr^!Pz^!66echiz^#h+las^'2!skip^14=+Dirígete haci^"eGscale^!{ptrá^!!=los instructor^"!>paladines, al fon^"MUla sala. Sube aproximad^!&@e^%6Da mitad, luego colócate^!Qzord^&%Uscalera^#4aque parezc^"\_estés flo^!Qi^!={conéctate, luego^!"Kve ^#eDr^!_yaliza Logout Skip y aparecerá^%TW^(eB^B&m12.24,89.17,120 >> Sal de^3/@^-&U74.65,11.74^<6w^7W*1^3(a^.*e^076^/U0302^2'[Pólvor^#[K^&6T^,/9>>V^"!i^"%;La Gran Fundi^!+F^%!sgi^!A-la derecha y^"!-^3.t^'&N49.59,28.96,3^'.A^'&N51.52,26.32^.)8Golnir Dedorroc^),;^#'a^0(\^,,s^%%T^#!WBoulderto^'%8638^3<:Gry^!c|urde^-;P^-"+39.55,57.49^&%USenator Barin Redston^+DA^#&PSenador Barin Rocarroj^+28^4!8L^!*v^!%f^-w}^."+5.50,47^-&d^!!\ry^!c|urde^,.n^42*Gry^!c|urde^'1?Gry^!c|urde^*-h^3%,Regres^"!d^!3J^"-*^*/l^%,s^5:D^"!6$"W4q^')l2^3%Q^0#M^28f^G:%^",U^0%N^C,<.hs >> Usa tu P^!!+^"5cgar^",4ir a Kharano^3&SDu^!K"ogh,47.50,52.08^L3a^(AT^03%^""'Du^!K"ogh,5^!pQ42.85,15^!.lV^%+jel punt^#EZhace^!N7atajo (skip)^%Pa^%AP^""'Du^!K"ogh,59.5,42^+T+Du^!K"ogh,60.4,44^+Wu^)!A1.1^.!2^)!A1.2,42^+Z8^+!A^!aT^*ZY^+!e0^!-|^)!-^+!A3,38^+Yt^)!A1.7,38^+gg^)!A^!}41^+Yt^)!A5.8,12^+aO^)!A5.6,10^7!O6.5,10.0^)!-^)!A6.9,8^+aOWetlands^"aw67.2,5^'!+Wetlands,17.7,67^+ggWetlands,16.8,6^,Z9Wetlands,15.1,64.0^)!-Wetlands,12.1,6^&f;>>A^!?!ste enlace y síg^!Bden ot^!,1ntalla.^(;s^,)- sin mori^!})^'#; a^!2SHumedales
>>Evi^&aFCocodrilos al cruza^!)/^![q^5!Y8^")Oiaj^!v5Puert^!=jMenethil^%`0^+NZ^(#;^!l:37.5,^")P^"M9^")Gaquí^%`0^+NZ^(#;^!g/33.1,15^&vF^!s#ña arrib^!)5^")Dnor^#Q:^.N_^(#;32.4,29.1,15 >>Síg^!/y^"<faquí^%`0^+NZ^(#;33.0,27.2,15^1#D33.0,25.2,15^0!_^!%T3.4,6^!(T^)U)S^!Hlcorriendo recto^,#0, cae y muer^&B&^%To^-"4^6/~^)&=7,46.7^"}@ Nad^%#1la orill^%{|money <0^!0b^,!:0.4,56.0^3!A0.1,5^!qL^1!?0.6,5^,!h1437^!qI60,56.721^)Z`Si^"Z=s 8 platas, revi^#3=Neal Allen^!Yj^!Z;Tub^!%qbron^!'~c^)Ysestá all^%"6.money <0^!Zc^+!:8.1,56.3^6Z`Dewi^%Z>pocion^"C{cur^"JV y^%_#^'HSte quede 1^!Ipla^%&~^,"%9.5,59.7^!N}^%+e Harb^%!c^7Ng^8+q^%f?^&kv^*&iDarkshore1
+Esper^#)4^!Hoarco. Haz un^!g5u^"J4 tu libr^!"b^&6;^!!*ienza a cocinar^!,atro^%66arn^!Hgj^"m,^!HAguardaste anteri^"EBe. Necesita^!,Omenos 10^"5/^"MDabilidad ahora, y 50^"a6tarde (así^!HAcocina todo)^-"&4.7,57.3^,fF^#kmDarkshore1
.zone Darkshore >>^"IHl barco cuando llegue. Tómalo a Costa Oscura. Si has termina^"O{^%%Ecomida,^+%Qnjurar tanta agu^!%p^"i~5 como sea posibl^'09m
#phase 3-6^}"2Empie^#%Jnjurar tanta agu^!%p^"i~5 como sea posible
]=])
