-- Tempo Suite · guía de subida de nivel. Licencia: Guides/Content/LICENSE.txt
local _, TS = ...
if TS.Guide.lang ~= "es" then return end
TS.Guide:Add([=[

#hardcore
#classic
#tbc
<< Alliance
#name 18-19 Loch Modan
#version 1
#group Guía de Supervivencia (A)
#subgroup Guía de Supervivencia 1-20
#next 19-20 Montañas Crestagrana
]=], [=[
step
.goto Wetlands,7.95,56.38
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tHabla con |c#fDewin Brillalba|r
.vendor >> |c#bCompra tantas|r |T134831:0|t[Pociones de sanación] |c#bcomo haya disponibles|r
>>|c#wEste es un artículo de suministro limitado. Omite este paso si |c#fDewin Brillalba|r no tiene ninguna|r
.target Dewin Shimmerdawn
step
.goto Wetlands,10.4,56.0,25,0
.goto Wetlands,10.1,56.9,25,0
.goto Wetlands,10.6,57.2,25,0
.goto Wetlands,10.761,56.737
>>|Tinterface/worldmap/chatbubble_64grey.blp^0'"Neal Allen^6&Zun^#&93024^!&.Tub^!%4bronce]^l%NNeal Allen^/#Ko^(#8Neal Allen
.bronzetube^!"y << Hunter^.!o1.113,58.316^J!N^0'"Edwina Monzor^6&Zun^%&9410^!&.Carcaj medio^"%oy^#&92382^!&.Flechas afiladas]
.collect 11362,1
.collect 2515,1800^&#6Edwina Monzor^6"y3,61.01,10^2(s496,60.201^a#wSamor Festivus|r arriba$"u,YSamor Festivus^;*LSamor Festivus^&%G!Druid !^3%>9.49,59.69^a#wShellei|r
.fly Ironforge >> Vuela a Forjaz^&!P^#!U Brondir
.zoneskip^('h
.xp <18,1^5"s^`"<Bilban Cálculo|r << Warrio^!%F^["9Brezospina|r << Warlock^a"=Fenthwick|r << Rogue^a"=Toldren Acerhondo|r << Priest^b3Oink|r << Mage^a"=Brandur Martiyerr^%"ialadin^#*-^&(w,65.905,88.405^)&j^"*,^&(w,51.1,8.7,15,0^)%j^"*,^&(w,50.343,5.657^)%j^"*,^&(w,51.495,15.330^'#k^"*,^&(w,25.207^!5156^("f^"*,^&(w,27.18,8.60^&!m^"*,^&(w,23.141,6.149^!"faladin
.traine^!,yAprende tus hechizo^!,Fclase^&(Y^#&}Tosslespanne^*&k^%(WBriarthorn^)%j^%(W^&#w^'#k^%(W^%"{Deepiron^("f^&6eink^&!m^%(WB^#'qIronhamm^""S^&#G^=-{^.&+5.501,47.742^a(YGryth Thurd^":(fly Loch Modan^).cLoch Modan^&!+Gryth Thurden^(.5^'#e^"-s$"/0"Loch Modan^).cLoch Modan^K.M^#4\rou^%4YLoch Modan,34.53,43.72^)4;Loch Modan,34.69,43.1^\Enel^!"{Magistrado Narizrom^!6Kaccept 255^!*.cepta la misión Mercenarios^&"AMagistrate Bluntnos^"=d^0!=7.17,47.94,8^2!?7.24,47^dEpJern Cornament^!6Kaccept 436^!*.cepta la misión La excav^"8+ de Vetaferro^&"AJern Hornhelm^"!o#completewith nex^%+,^(!623.85,17.92,100^!"Yiaja al norte a la Est^"8+ de Algaz^)#~^(!6^+!v^1%[24.77,18.40^e'wontaraz Pico Tor^&#Gturnin 353 >> Entreg^*#+Una entrega a Pico Tor^!#G << NightElf^&#@307^3#4Zarpas asquerosa^(&Dountaineer Stormpik^#&'^A">35.50,18.97,2^!!gEntra en la Mina de Fuenteplata^4!835.93,22.55
>>Abre los |c#pCaj^%>1la Liga de Mineros|r. Despójalos para obtener^#'7lEquipamient^!=@m^!!_^&CTL^C"! se pueden encontrar por tod^!%6M^!=J
.^%#J 307^+0p$"g("^"%A^0&.^|%)43.43^!ML4,5^)(\ la Pres^!!elas Tres Cabeza^"B#^/"H46.05,13.6^\E\^#%KIngeniero jefe Hinderweir VII^*3#^!"Q^/+MSe aproxima una oscura amenaza^&#OChief Eng^"#@Hinderweir VII^4"(5^%!k24
>>Haz clic^#*!|c#pBarrica sospechos^)%/2^""S^0#ySe aproxima una oscura amenaza^&+a199^3+QSe aproxima una oscura amenaz^5)d^h!l^#%KIngeniero jefe Hinderweir VII^(%.199^4#}^k'&^0)~+|c#w¡Ten cuidado^!!tl^!-N|c#eCorredor^&-hHorda|r|c#w! E^!OLgrupo élite de 2 |c#eOrc^!-Ny u^!6WeTaur^!W8que patrulla^!!plado^"N}de El Lago (la líne^!/utu mapa)|r
.line^*&.5.5,67.1^!Ql,62.0,62.9,57.6,63.7,54.3,64.2,51.8,64.5,46.1,64.2^!/?,63.4,33.7,59.3,24.4^!Ql,22.4,57.3,19.4
.unitscan Haren Swifthoof
.unitscan Gradok
.unitscan Thragom^H5D82.92,59.37,8^22@83.28^!#B7,2^!>b^(/<Cabaña del Errant^#0!^aM8aryl el Jovenzuel^!_{^&-@^47BLa fanfarronad^!/-un cazad^&Jn^)!93.49,65.4^'ZaDaryl the Youngling^3_T^+!9225,62.8^cDeClaude Erksine^!(@^'H(^!(.na^!5&^)Gm^!#vscot^('Vlaude Erksin^4_U^+!9391,62.393^d'-gh Tirojust^"ez^MN'Dargh Trueai^#(Z^`#6Marek Corac^"9|^&=K8^4DaLa^!%O^!Mdrocoliscos^0!@1.76,61.66^(D;rek^"K`eart^4/n80.09,64.16,6^2'}77.16,75.57,6^2'}70.78,72.91,6^2'}76.6^!#?27,6^2'}76.36^#1y6^3'}$"u"z^'"z
>>Mat^!7feÁguilas ratoneras montesa^'edDebes ^#._ar^)%5y regresar ^!7f^3,P en men^"&n15 minutos. Si fallas^(%5, abandónala y vuelve a a^!%:rl^+?*257,1
.mob^&<A Buzzard$"*.fhaci^8#m$"!33^;1F^%=;^5Bl^<1i^&2.8^3+5El re^"F)^)1S^<1)^0&P4.65,49.60,7^3&T5.80^#AO7^3&T1.10,38.98,7^2!N65.59,41.89,7^2!N^!*H,32.02,7^3&T2.79,39.86,7^3&T3.87^!<,5^5"&9.45,39^"Yv^&+lJabalíe^%+Nes mayor^(q\^C+;junto^=*q12^p*B8^%)IElder^()Boa^#'a$#s)+^!+W^0,:^W+?^!bl^`"FVyrin V^!S=veloz^2!K1.7^!B@15^'+e71^67Fvengan^"7+Vyr^!j>^"+'Vyri^#AAwin^7/@$&_E&54.7,38.3,2^*e% la isla ubicad^!#mel centr^!)l^#%"^5SS8.86,38.32^4,Q54^!280.02^4:S5^!<035.79^4:S54.72,38.15^)/lC^'?2^!Gblago^:\|su^!\YCarne^!%W|c#lPiel^+[>85,1^)[<85,2^"-H^!!,C^#?2k$&z&~64.89,66.66,8^-*hE^5o*^3*/64.89,66.66^cIQgmar Ceñima^!'Z^#30^#oG^3=@^7o+^%0i9^4O<Recoger ídol^+qVmar Fellhew^4*065.934,65.62^\MP^#Z#Pr^!\dtor^'nz^)OI9^4<`Un informe sobre el avanc^!%(l^*o-^&01^("7Ironba^%5n^/#A6^#;J89,3^5JO67,60.58,4^5?i86^!*29,2^5@z03,68.89,3^5JO3^!;&82^*.Nava^",1Rompecantos|r,^!+GGeománticos Rompecant^#+P^!+Froggs rabios^<mlsu^!l~lÍ^!#g^+<J9^&FWStonespl^!"{ Digger^"--Stonespl^!"{ Geomancer^"--Berserk Trog^5Ah$"+'#^#+?^0+|^K+&^!>5^Bo:1.2^!/q33^.|'Fuerte^"ougris
.isOnQues^!<l^)>= 3^/"A39.43,66.38^4qe41.00,63.03^4qe39.97^!F,7^4qe37.8^!YI87,15^2~v6^!<~1.0^&Dma^!)MeViejo Tiznad^,4?^44/beza^%DBeViejo Tiznado^"2Mwno siempre está d^&6Hsu cueva y^"sd^&1F^"sPel camino^#Fzla zona baj^;"+e^!7~É^%7onivel 20^+*E71,1^(4dOl' Sooty^2&,$"Bgo^2C.^%[g^s_S^%w3^"\P^31u^2\5^;[\^eD/^[Kh^"Ha^3"Y^7HB^1JH.is^!&[C^(')^m!q^QKh^#5'53^QH`^1JH.is^!&[TurnedIn^-+|^a!e^OI@^#"i^##W^M'0^-N!^(,Z53^+"P.^!Upo^&'9Abandon^?#J^)"N^4YA29.64^,2E la Fortale^"#4Mo'grosh^*,[55^,1p^(7nOgros Mo'grosh^%7JDéspotas Mo'grosh^'7*o^!F=Mo'grosh^&-aTo^!F=Mo'grosh^#-Gsolo se encuentran^(.Llas Cuevas. No se recomien^!HDtra^!V<la^#.?del noreste; solo mát^!6b^!~qs 2 otras Mini^!.>^,6>5^!K:mob +^%"l Ogre^;%~^4ka3.57,25.1^5k=73.61,20.23^4Ln68^!1E1.14^4Ln6^!Me28^7k?70.51,23.73^)!-55,3^";C+^%"l Enfor^!;F^9%|^4ka3.57,25.1^5k=73.61,20.23^4Ln68^!1E1.14^4Ln6^!Me28^7k?70.51,23.73^)!-5^!K*^.;)8.6^"G*9,2^26(74.84,25.08^4!8^?!C74.84,25.08^-+;^,%>Bru^%7'$&ZPpFINISHED^3B37,46.20,15^*1jThelsam^%j)^1BU17,47.94,8^4BY24,47.38^a5IJern Cornament^!jT^&E}^5g'^KLb^%~W0^46\I^#L\^!1Zjaz^&3PJern Hornhel^#!6^52534.53,43.72^5B\4.69,43^"lg^aN(Magistrado Narizrom^*%Y5^5A`Mercenari^+KI^!!1te Bluntnose^0>J^+74^(8z5^!A`^18gMercenarios^#(5label^9(!3.938,50.954^a&NThorgrum|r
.fly^!@}forge^!'Ouela^/#3Thorgrum Borrelso^&8<oto^!@}forge^!vV45,11.74^pU,Pico Tor^-%_^##T^0%D^6#:^(!}Stormpik^%I7^.Ay078^.#*35.90,60.17^a%bBailey Mantopétre^!C9bankdeposit 599^!`'Deposita los siguientes objet^":htu banco:^!"g134797:0|t[Elixir de respir^#_bacuática] (Si los tienes)^&!*Bailey^"Tzmantl^72s^-#)67.84,42.50^a%bC^!=dlave Volopiñón|r
.vendor >> |c#bCompra un|r |T133024:0|t[Tub^!;\bronce]^"B0wEste ^"QI^"%P^"SNministro limitado. Omit^!S`e paso si^:!| no^"#\ un^"&*ronzetube^&#SGearcutter Cogspinne^*3>^()w8.00,52.00,^!9Szone^"'jwind City^%(I^%pLTranvía Subterráneo. Toma el tranvía a Vent^#(b^"B0wSube tu^#!@5966^!!5Primeros auxilios]^!Aty^%!@971^!!5Cocina]^"Ati es necesario mi^!A0s esperas el tranví^&QkwNecesitarás tu^!83T135966^!!5Primeros auxilios]^"QNn 80^"TFun^'(<^'Q<4|r << Rogue !Dwarf
]=])
