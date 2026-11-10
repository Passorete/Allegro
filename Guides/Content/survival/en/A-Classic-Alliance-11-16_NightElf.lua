-- Tempo Suite · guía de subida de nivel. Licencia: Guides/Content/LICENSE.txt
local _, TS = ...
if TS.Guide.lang == "es" then return end
TS.Guide:Add([=[

#hardcore
#classic
#tbc
<< Alliance
#name 11-13 Darkshore (Night Elf)
#version 1
#group Survival Guide (A)
#subgroup Survival Guide 1-20
#next 13-13 Loch Modan (Night Elf)
#defaultfor NightElf
]=], [=[
step << NightElf
.goto Teldrassil,56.25,92.44
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |c#fNessa Shadowsong|r
.turnin 6344 >> Turn in Nessa Shadowsong
.accept 6341 >> Accept The Bounty of Teldrassil
.target Nessa Shadowsong
step << NightElf
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |c#fVesprystus|r
.goto Teldrassil,58.39,94.01
.turnin 6341 >> Turn in The Bounty of Teldrassil
.accept 6342 >> Accept Flight to Auberdine
.target Vesprystus
step << NightElf
#completewith WashedA
.g^8#&^l#wfly^'!l >> Fly to Darkshor^:!c!^'!Bmap Darkshore^,!:next^##)Darkshore,36.71,44.98,5,0^##)Felwood,19.10,20.63^_#yGwennyth Bly'Leggonde|r
.fp^'!l >> Get the^'!l f^"!upath^&!bGwennyth Bly'Leggonde^0!Kmap Darkshore
#label^(!,oto Felwood,19.10,20.63^_#y^6#b^#)Y352^!,g^#)H^"") A^+&z^;"j^7&T^1"/$"P%~^#)Y352^!,g^#)H^"") A^+&z^T"j^.!~27^!!o^`-mLaird^+,v^!)M^%*!^9)A^!!a^!#'^F,P^|"Y>>|c#bBuy food if neede^!![vendor >>|T133918:0|t[Longjaw Mud Snapper] |c#wis very cheap^!!Z^"!'^!!a^!#'^E,A0,43.78,5^!!Iravel up stairs toward^!!fWizbang Cranktoggle|r^!#'^>"q51,18.97^_"DWizbang Cranktoggl^)#q983^(#aBuzzbox 827^&%8^0!Z^',yWarrior !Rogu^C2:7.12^!#U616^_"?Allyndia^*&>water^+&-^#%6Allyndia^1%*BigThrea^0#n7.04,44.1^`+eShaussiy|r
.hom^!08Set your Hearthstone^3(/Innkeeper Shaussiy^&)|Warrior/Rogue/Paladin^/#m8.250,41.008^_"?Kurdram Stonehammer^!%urain 258^"<6rain Mining, cast Find Minerals
.skill mining,1,1^&"cKurdram Stonehamme^"*(^J"?191,40.93^`-<Delfrum Flintbea^#.grain 2020^#*`in Blacksmithing. This will allow you to make +2 damage sharpening ^!"vs for^"#&weapon which are^"+Wstrong.^."?
.train 2020^!*`his will allow you to make +2 damage weight^!"vs for^"#&weapon which are^"+Wstrong. << ^&&=^"')b^)#a^*&z^/%1^P)<25,41.199^_%tThelgru^-'n^',*a|r |T13470^"1t^"'E Pick^!1Wbfrom|r^!%6Thelgru^.'ncollect 2901,1,9144^(&wThelgru^/&e^1&6844,43.4^a,{Tharnariun Treetend^"'c^#.J2118^(.@Plagued Lands^&&uTharnariun Tr^%!j^39n^">O^-17^%5Q22.24,18.22^`"\erenthi^!E;^&4@^)<VHow Big a ^"14?^'!7erenthi^"D\
#optional^`=cubber Blum^!7:^/6j096^!>,31^&!`11^.J8Family and^!B/Fish^!%2ole^&:M11^/H%Family and^!B/Fish^!%2ole
.itemcount 12238,6^'<<ubber Blump^11KRabidThistl^%5[^(#H5.88,47.01^&Cw^*#H50,53.30^&Cw^(#H5.72,55.84,0
>>Kill |c#ePygmy Tide Crawlers|r^!".|c#eYoung Reef Crawlers|r. Loo^!H'm^!.9thei^!*qlLegs^%+JwYou may^!7` to go in^!"*^"7hfor them^"*T^"!? 983,1
.mob Pygmy Tide Crawler
.mob Young Reef Crawl^4'm^"!'^&;H8.81,26.69
>>Loo^"H'|c#pBeached Sea Creature|r^!.9the |c#lSea Creature Bone^!&9^%!A^!BP,1^&-*Druid^,!Cend^"+HwLevel^!+:6065^!+1Herbalism] to 15. C^#*N5^"+:187^!!GEarthroot]^!"Ya fu^!"Bquest^*0M449,5,6123^#"'^;#O22.39,29.45
>>Discove^""UFurbolg Camp (Run to^!"Ttotem then run away)^*%=^%"(^%-M^;(.8.47,57.92,5^2'@9.79^!S(3,5^2'@8.86,60^!'*^2'@8.47,57.92
.use 7586 ^"!_Use^%1633^"!H^'-|'s Hope^"C=on^"18c#e^!(.^!4jtle Bea^#0N^#"22118,1
.unitscan^"(/^!4jtle Bea^5/t6.53^!'E9,5^'Iq^*!B38,55.96^)!-^*-211,54.6^*!.^+-29,47.35^)!-^2!B$#E,w.xp 12-355^!:jGrind until^!:Sare 3550xp^!&( from l^!(P12 (5250+/8800xp)^CG[13,21.39
>>Click^')w^'Es|r o^"+Oground^&/G^#F&^%5/^)Kl^29Vera/som^i!}^%5{00^)5o^%!L41^9-0^3V~1^'*@$"0VZ^#!/^%U>^%5/^,U/^#5{46^"E-^UU6^<-*1.63,18.15^z;@^##c^%@\^%#P^,@K^&@e3^)@YCleansing of^!'.Infected^P@>$"*?Q^&(P^*#V^0>/^&>D^!US^7>6^%#976^+<5undris Windweave^'Oh^+=p^YQa45,40.50^`Ipalmon^+`"^!5`^!IJs many^#6'3634^!5ySmall Brown Pouches^"5aas^!0(ne^!Vd^"1eBuy^#6'2382^!5ySharp Arrows^#5ar^#6'2384^#:Wavy Shots] << Hunt^("m^"!'^3ao^.+v98,14.4^`!j^0#"^(%7^%#2^'AI^0"~^%#e5^)'ATools^%',Highborn^'*595^)D4Bashal'Aran^(&y^/"~^9;3^2".42.97,45.47,1^19*43.50,45^#c9c#wEnt^#>eMoonkin Cav^!0V^!Y+1897^!"/^#<& th^%;}285^"@&Cenarion Moondust^#'/^'B'Moonkin^"N*|r inside^!"Hcav^![Tsummon^#;KLunaclaw|r^"<315208^,!T^-!142.97,45.47,1^19*43.50,45.97^"<31520^!"`^&8cLunaclaw|r. ^%#a^#37fLunaclaw Spiri^!?_skipgossip^(7)600^!QImob Lunaclaw^'e/unaclaw Spirit$"Giq^'}y^)hWRetur^!DvNessa^0kW^8}2^HzH^+@T36,45.57^`!mCaylais^!&~feath^"*kfly^(|e^({H^)~(^#"eCaylais^!&~feath^()%^&"B^/|j6.25,92.4^`!mNessa Shadowsong^+ns^*:cRetur^!DvNessa^&"gNessa Shadowsong^=}7^('"^)#:5.889,89.456
.zone Darnassus^!!{ak^",Gpurple portal in^"&Snassu^'5y^,+inassus,35.375,8.40^`;8Mathrengyl^!G,walk^*0i6^#?/^&@Zod^"TV^!j+^#cJe^!44^"d}^!b\class spell^'ZVMathrengyl^!G,walk^0#U^%aH^,!0^!'"^_m.rias'ta Bladesing^"%@^%&Unassus,58.72,34^!H_^!cHe^!44^"d}^!b\class s^+#Q^1!w^7#.^\"ZIlyenia^"*Uir^!3K^'0) 11866,1^/!`7.56,46.7^%!A 2567^'!7Throw^'54Ilyenia^"*Uir^/~2$"!"zyell Skys^!(@^4!b65,44.49^!)w^%:# stack of^#3-542^"N0Keen Throwing Knives]^'Qy3107,200^'qtriyell Skys^!(@^/#.Pries^(2j^%,J7.90,82.^a2)Jandr^!z1^I(8Jandr^#y[^*!.^"AN>>^'9[^&8qEnclave^`w{yurna^0"f31.84,16.69,^+a`^%,J7.00,21^M(<Syurn^"yZ^*!.^#>9^+#pst^!*p^,"b40.377,8.5^!Y)^Z#YJocast^"Nq^H&kocast^%M[^03~h^!39^"}{^+}n^0hd^58q88,44.10,8^38K01,43.77,1^%wtvel towar^!WWfCerellean White^"<Q^%Q:dock^4Zv5.743,43.7^a|cCerellean White^%=w^%AP6^)9cFor Love Eterna^(6ferellean White^!;Z^0hd^(3o1439,32.432,43.744,1^!HlTravel^%<Eend^%G[do^"YHn jump^"8o^&_K^AIz3.6^!YV^!;j^*j8Skeletal^!j#Turtl^1itTurtle Remain^+iN4681^:gQ$"ZW;^%U1^4UO^>Tn^/}D^-Z(^5!g^}@f^&SC^%5\40^%S*918^!5=Longjaw Mud Snapper]^0E_^1TQ708^!~131^`1uentinel Glynda Nal'She^!1-^%Ud81^-wVRed Cryst^()SSentinel Glynda Nal'She^"/m^5|;^!MQ^%8E^&We7.70,10.0^`%OAsterion^&QMFollow^!&zroa^!e}^(MS^&QMAvoid killing^!HvWild Grell^)fyVile Sprites|r en-rou^#.3^#V[^"T_^&C?^)TM^&Tg^)_#^1TN^%"M^3'/44.78^!:!1,4^1q&45.43,39.15,4^1q&46.30,39^!2'^1q&47.36^!2J6,4^1q&44.80,36.91,4^1q&46.30,39.01^)m6^A!\^7lNEarrin^!l2^(kT55^%M}^'!\^"M{^(!D^A`~^u#>^'(.^"4Z^:'{6^_'Y5.88,38^!D1^4%776^!&K3^6&#69^!2!3^6&j07^!2!6^)#tDeth'ryll Satyr^2#A^!#*Moonstone Seal^,"z^!DGmob Deth'ryll Saty^Bg&^u!z^'(.6^?("^!Cz^F'T^+5HTysha^4/Ssouth^!*elook^!%0nearb^!gMc#eForeststrider Fledgl^#*,^(%YForeststrider Fledgling^9*LStrider Mea^!\M^%G,5469,5^"#\Foreststrider Fledgli^#SZ^%0pTysha^/%z0.30,59.7^`ey^&1ATysh^"Icbla^"6c^&!Z^);}The Fall of Ameth^+!=^&1ATysh^"Icbla^&p%^*5GTheLay^)%ZCursed^'d's|r,^"*yrithing^'d'^!!<^%0[Wai^!4o^&!*^:0FRelic^-0!8^%*V^-!L^#/j^.!2^#/jai^!4o^&!*^4-'3^!#y8^"#q^+{uThe Lay^+"J^,*i3^:>L^&*"5.6^",C1^.{yAncient Flam^"gg^'*d7^4>L^%%;^"!a^,*)5.98,40.62^.{y^3"S^,*i3,2^4-'1.91,57.92,5^2+u1.81^!*j7^6!<98,62.13^4!<2.92,62.50^4!<^'%q^6!<^@!D^!*j7^6!<98,62.13^4!<2.92,62.50^4!<^*%q^U(K$"d'n^;%%3.2^#7i^?/(^|0V^&4d^*hu^4/>^0.a^"4(Final^43Jnor$#'30^9G;^"4(Fi^!MC^+!/^'5a,6^+Ok^*4)^>H\^<!a^/9n^t;H^"e\^0:G^5>c34,49.70,6^5DJ8,45.24,6^4+D73,45.67,6^4=S34,49.70,6^5DJ8,45.24,6^4+D73,45.67^)#S^#zL^7)b^!{"32^!K@^!"small Eggs|r]^#%LYou will level^&KK71^"zyooking^"zato 10 later us^!*4^=")^&)a6889,10,2178^!l@ll c^"!;,10^%/-Young^!,Pkin^")NRaging^!,Pkin^")N^#"H Oracl^#.V^#"H^4%p2.014,33.796,8^1"y38.717,33.659,10^4D?254^!1355,10^41k216,50.191,10^1"y37.662,49.162,10^4D?254^!135^!bcc#wBe carefu^!,%|c#eThistle^!p5s|^!"0y stu^"Lf^=*Q^:/d^b)p^0&'109,41.170,5^3#p512,41.6^amwGorbold Steelhand|r
+Buy^!(34059^!(*Mild Spices^%)!Us^!{G^#(54059^!(*Mild Spices^"(Land^!gy^-(5^''~^&(Lmake Herb Baked^!'y. Do this until^"gy^#(T has reached^"(m 10^#s[^.'P^%\'orbold Steelhan^9Y3,40^bBlAlanndarian^"ic^%}:^#Af2178^(GOEasy ^%([Living^&2F2178^)2:Easy ^%([Living^-##<^*"o^2!E^+I3oolsT^!2C^<gi9^!ej4.4^'ucThundris Windweave^`{HThundris Windweav^"|n^&2D8^*8Fools^%h8^-:U^"3yend^/"H2.417,43.809,1^2'Q2.417,43.809,0
.zone Wetland^!m-Tak^!%i boat to Menethil Harb^"{Ic#wL^!#-^(%;5966^!%,First Aid]|c#wwhile waiting^&Un^4![|^#U)^""=^%!s,9.49^!N_6^"}M^Z?Ghellei Brondi^!#Kfp^-!S >> Ge^"m.^,!Q flight path^'?phellei Brondi^%U)^5i*^%!s,5.485,64.1^!WI >> Jump of^"#)^-n3and swim^%n;waypoint^))E^%!s,2.433,78.689,-^%dAIronforge,17.089,83.373,-1^#!{Ironforge >>^#+c charac^!4-nstuck self service feature to skip t^("1. ^&:Whav^!!,log^!#4a^"%Vspot^!"ynavigat^!!,the help menu on another^'!S,^"tvscroll down^!!+^(!>. ^"M&o^%{[^&!Pand move. If you can't^&!H^!tut^"M#is ^!oF^&"walong^!!Wmountains ^!"Qstfall
.subzone^!!'809--IF Gates
.subzone^!!'2257--Deeprun Tram^"!p^!!'Elwynn^#4#^"!p^!!'Stormwind City^"!p^!!'^&!i^"!p^!!'Westfall
]=])
TS.Guide:Add([=[

#hardcore
#classic
#tbc
<< Alliance
#name 13-13 Loch Modan (Night Elf)
#version 1
#group Survival Guide (A)
#subgroup Survival Guide 1-20
#next 13-15 Westfall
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
.zone Westfall >> If the website unstuck is not available, swim to Westfall
.zoneskip Ironforge
.subzoneskip 809--IF Gates
.subzoneskip 2257--Deeprun Tram
^('sWestfall,54.28,9.26,5^0#O55.12,14.64^))[^'!66.36,17.81,65^&#NElwynn Forest,23.24,77.^&#1Elwynn Forest >> Run up^!"vshore and make your way to Elwynn Forest. Be careful^!"\to aggro many |c#eMurlocs|r on^!"vcoast as there are a few that patro^C";^/!f^(":^&#t City^)!BElwynn Forest,36.809,72.429,10^8%!69.961,86.583^##/^&#t City >> Run ^)#w^B":^/!f^)#%^/+?5.724,65.401
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |c#fKeldric Boucher|r
.vendor >> |c#bBuy|r |T134830:0|t[Lesser Healing Potion] |c#bif in stock|r
.target Keldric Boucher^U!Z^)#%^/+?7.816,58.33^*.7^/"H3.301,62.103^:,p63.047,65.744,1^''6^/"H6.276,62.135
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |c#fDungar Longdrin^!%gf^)*3>> Get^!+E^,(~fligh^!+#h^&%d^,!0k^v%H61.149,11.568,2^9"?4.0,8.1^%,m^&%= >> Enter^!+E^).J. Take^!+ETra^!/C^(%=^Z%F>>|c#wGet^%+HTram once it arrives. Get off^%+Hother sid^",Alook for^!!5Monty^'+Jmiddle platform|r
>>|c#wCast^#&A6221^!&6Summon Voidwalker^!%ywand^#!K52^#,/Create^!,!thstone^"!*while waiting|r << Warlock^_(i^#!|
.accept 6661 >> Accept^&%)Rat Roundup^&'8^!!|^_&|use 17117 ^"!VUs^!#s^#!K3942^!!@Rat Catcher's Flute^"!*on|^!"%e^%%(Rats|r
.complete 6661,1
.mob^&%)Rat^a#Y^Y(e^#!|
.turnin^&&6Turn in^4&'imer 11,^0&& RP^)&>2^(&1Me Br^!)1, Nipsy^l%n#^%"ywith next^#+a^&"H,77.0^!C1^7+<^'"Hstep^#'7rior^#+a^&"H,70.774,90.279^`!suren^"+Ypike^(&@1680^(&1Tormus^!"c^#"D^%%luren^"+Ypike^),5^&"H,55.491,47.75^`3:Gryth Thurden^#4)^*%W^%3p^'%W^13VGryth Thurden^>%:48.640,42.488^_!c^-"T^((G^%"f^%(4^6"T^."T^"&7ah^."&25.800,75.500,-1^."&24^!KP74.600,-1^."&23.800,71.800,-^Z!dan^!!&^'%WAuctione^!8e>>Buy^!/'following items^!/:a fas^!1B^#%8at Loch Modan^!DEtly
>>This will sav^!D7 time as you won't need to run arou^#57ing^!!0mobs to kill. Skip this ^!&uif you wish to^!Ckbuy any^!"J1343^#0kBoar Intestines]^!"J134027^!0iBear Meat]^!"J134437^"4Hpider Ichor]
.collect 3172,3,418,1
.collect 3173,3,418,1
.collect 3174,3,418,1^&#~^'!W Lympkin^&#~^'!W Redmus^'%!^'!W Buckler^)(~Dun Morogh,53.305,35.112^#H|^!+QDun Morogh^!+Cxit^,+:^_&CRudra Amberstill^(CnRudra Amberstill^0"U6.503,47.923^*G_^("M60.1^!Uk^)L'^("M63.08^!Y5851^&/n314^(/aProtecting^!(MHerd^<27^("M62.^!WP3,14^&>"^("M62.^!Y54,10 >>^&JZis part o^"M|mountai^"-#^/"U62.6,46.1
>>Kill^!6LVagash|r. Loot him^!'"his |c#lFang^&:m^!'fquest is difficult. Find a group^!'"him if^!'>ed^4&m're unable to find a group or solo hi^':nWatch^!#Vvideo below befor^"-Sattemp^!Onk^/##It can be^!!3ed on any clas^+<9314^%<'^""y$"F(e^,&J^#1N^#&4^%1?^_&&8.614,54.643^`KQazan Mogosh^9J_3968^!+MFreshly Baked Bread^&I~^"!q^&?Qrior/Rogue^[!t^'F+2815^!!QIce Cold Milk^2!9!^#8k !Rogu^'/o^)"&^d&NSenator Mehr Stonehallow|r^!G8|c#fForema^!;+nebrow^(;f433^);The Public Servant^&%P+Senator Mehr Stonehallow^3#,71,55.969^&,643^)?8Those Blasted Troggs!^0#,9.084^!Y@30^&%P+Forema^!;+nebrow^-8u/Paladin^#'n^_Seank Drizzlecut|^%>Y^+!p324^!@Z56
.train 2575 >>Train^"W370^"'GMining]^5!9^%'ncast 25^"=4^-LP02^"&w^!.zMinerals]^40770.7,56.^*aK^(!p70.62,52.39^)Om^(!p70.7,56.4^)/sRockjaw Skullthumpers^'%!eRockjaw Bonesnapper^+,g432^%,S+Rockjaw Skullthumpe^),e433^%,S+Rockjaw Bonesnapp^%5G^\%}^0+9^&+B^7+`^&10^#)e^&CP^3)S^7(z^>)=^"1-^#*z^&CP^u*i^3%Y81.2,42.7,4^2#o83.892,39.188^&(|Pilot Hammerfoot^_!cPilot Hammerfoo^!'H^%)l19^,*vLost Pilot^%!hClick^!0i|c#pDwarven Corps^!Ch^.*b9.672,36.17^'7)^#!i^)%v^(!T^'!q7^(!fA^"!O's Reven^'@p^&*BMangeclaw^6;|Cla^!'=^.*b8.97,37.14^))/17,1
.unitscan Mangecla^".U
#som^=#H>>Choo^"V. dagger, us^"[t^!EOr offhand until^!9iget a ^#4%sword << ^+2\$"("}^%&(^!V8^&%wA^"!O's Reven^&Huera^s"k^#cZ^&%Y^%c#64^"cD|c#fCraftsman's D^!%L|^%c.^#%=reward. Equip it in^"%<Off-H^":.^?#l^>+3^J"K^@=984.4,31.1,25^!"Bravel to^(Ln^<=@^'Lm,24.134,18.20^`Q?Gothor Brum^!Sa^&:l|c#wV^"#zand repair^'Aj^(>NGothor Brum^&C>rou^%+V^'Lm,24.76^!#%397^acy^"I;ee^!2&^'\`^&ah^"I;ee^!2&^#[v^&K)0^)-iFilthy Paws^#'vD^"Q5^#-s^&[z's Order yet|^#5A^+#NThelsamarFirst^)-CElder Black Bears^&-.the^"-"thei^!e7l^&PO^!'y^'-@^#I< Boars^&-.the^"-"thei^!e7l^,Pt^!'y^&-@^#{LLurk^!6C^#-,the^"-"thei^!e7l^!P.^"6@^1P#^!5ZM^#I< Boa^!5o^1Oi^!5Z^-#|^5VI^!!&^*"B^#&!Save an^'FF7^!nc|c#l[Chunks of^!!C^"WA^"k.wto^!14for leve^!zj^"FB7^"-LC^"Yd^"-.lat^![7^F*I34.828,49.283,13^"`'^&*a^&%9^#%Mlabel^-%:^.('34.828,49.283^&&fVidra Hear^!nNv^`@kVidra Hear^!nNv^)dM418^+5<^"%6 Blood Sausages^1%M^&%hO
.abandon 1338^!&8^#!1^.+b. ^!U#i^!aLunlock^3,U's Task which^"b8give a free 550xp^%ba^J%y757^!g41^`/iYanni Stouthear^!59^*LPwBuy 1 or 2^%')634^"`*mall Brown Pouches^"&)^1.NYanni Stouthear^#:{^##w^)!>^.#_5.534,48.404^_##Innkeeper^-"8^SLP|c#b. Aim to h^!-Cbout 40$"6S~|c#b. Aim to h^!-Cbout 20^A!E^%S. 40^<S&^8QN^2!t^#4Aline^*"t6.72,41^#>V24,43.19,37.33,45.63,36.77,46.20^!d)9,46.88,32.67,49.71^!d)9,46.88,36.77,46.20,37.33,45.63,37.24,43.19,36.72,41.97^0"{6.72,41.97,1^'C2^)"s7.24,43.19,1^'C2^+!C^&"5^(!,^,!i^%"@^(!,^+)o^&"M^(!,^)!C^("_2^'Om^,!i^#"@^k9nKadre^!`H^!3G^*9-Kadrell^#2lpatrols^!CJroad throug^(7E^*/<6^(/.Rat Catching^'wU33^)GG^9-`^28pKadrell^*:>^+,pBraveSoul$%f75^"&2solo^57iSto^*NL$%W%\^7&2^![EGea^*#3Tunnel Rat^:"uE^!#f^*MQ6^%!8Tunnel^!'9Scout^"!6Tunnel^!'9Vermin^.!2Forager^.!2Geomancer^.!2Digger^.!2Surveyo^,"c^"9,^'+l^B;q5.50,1^!TU2^!@JEnte^!!n Silv^!,_ream^!"D^+"b^"9,^'"C^10;93,22.55
>>Open^&V~^!"Cs' League Crate^3"#^!!g^!"Cs' Ge^!-L^%t;^"V{^!"Cs' League Crates|r^%q%f^!~vall^%-`ou^!!y^!"D^&NzY^!~?ll be ^%s8do^"sO^"t0at a highe^#A[^-~Dsk^"M}for n^"dy^'wW07,1^8)Y$%y-Q << ^%iu^#:'^/%*42.867,9.885^_5+Nillen Ande^#9@^)Vv^)!-^!9@^!9hsells^%@y476^&\IHeavy Spiked Mace^%\.^"H3is a limited supply item^(\kec^!!5see if it's avail^!(cand buy^![l^"(6can. I^"(6can't afford it, then grind money from^!)&nearby^//&^(aw^!A)enough^&(zD^&(Wickly as another player may purcha^"b0before^!(5do^(EA^(!,^&L(^/V%5.05,30.19^1;D26.06,43.44^4<{71,16.84^4<{71,16.84,5^3;E5.48^!!?2^4!9^)"J^3!8^)"+^4!8^?!C5.48^!!?2^Y53^"#lEnsu^##,^!#|1^'FK89^!'ELinen Cloth^"')for^"clupcoming^%)G clas^#.Y^"HV^#)F^"#m^,%8|c#wcan spawn^)/7^'!-. ^"&T^!ckWorld Map^(+8location^24U^%)}2589,10,1644,1,1^()J$"_4A^44_Delivery^.S+^!4D$#<h97,18.4^lH0^+d{^"it^#dC^%if^)d5^;dm^!!&^-S*Delivery^3f07,18.4^lH0^1#D^%L3^%#)^)!-^/Kt^'L:^)aG^.`B^A"q$#C:[^?7d^0.g9,10.7,9^3.#0.9,10.6,9^3.l8.6,15.4,9^3.#0.5,26.6,9^3.#3.4,30.3^5!99.4,33.3^5"!$"F"J3.4,30.3^5!99.4,33.3^5"!^%"J^I>J^.!28.0,34.9^5!97.1,39.8^5"!9.8^!DA^5"!7.7,25.3^9"!22^7!;8.0,34.9^5!9$"N"n^5CE^.!21.9,16^6&D28.0,2^7&i33.8,40.5^5!96.2^"&p^4!89.0,32.1^5!91.9,16^6&D28.0,2^7&i33.8,40.5^5!96.2^"&p^4!89.0,32.1^5!91.9,16.4^8O7$()h~^8g~^%:0^#hv^%9}^*hg^#8f^q|h^6}(^/#)^,}6^":.^#{h^%9}^;{W^/#)$""y"^">`Buy a^#E#5237^"pPlint^!>PTinde^#Lgalong ^!@M1^#E#543^"p!Simple Woo^!sTw. Buy any|r^PvZ^%2b4470^)Hk4471,1^<}*^1/s938,50.95^`|3Thorgrum Borrelso^!Dofp^(%E>> Ge^"\m^'%Dflight path^&&>Thorgrum Borrelso^&D(^-052.071,73.127^2(&Cobbleflint^k)kCobbleflin^!~#^#?U224^(?IIn Defense of^!(CKing's Land^5%-23.233,73.67^`UWCap^!=0Rugelfuss|r i^"ffbunk^(ENCap^!=0Rugelfuss^'"e6^!Ho^#"QThe Trogg Threa^#'e^AhF29.9,68.2,4^30v0.76,69^'gvTravel to Stonespl^!!\ Valley^5",7.01,48.7^2Ua27.68,56.83^46935,71.5^2VD31.54,74.96^46935,71.5^5TQ31.54,74.96,4^30v3.88,76.58,4^20v27.01,48.74,4^5:/68,56.83^4!C^p"a^)ID^+%W^!&vs|^"Po|c#e^+%W^!UF^:I+Teet^'`l$",YP^'V4224^&C5^+%W^!&v^(V5224,2^#:f^+%W^#UF^&V3267^&C5^+%W^!&v^#:f^+%W^#UF^FV"+^+%W^=""^c9O^8/s^<0y^>1<^"7p^#/L^%7c^A/>^#U"^!""T^=.w^7-J^q.S^&7t^#-(^(7c^0,s$"93Nly Ironforge >> Fly to Ironforge^=8*^!(iries^`7"Harick Boulderdru^&o!b^*<?468^#;,oldering Wan^!;Eb. Equ^"wHwhen^!+vare 15^%nFare^!n0lready|^%O@Ironforge,23.141,15.922^')(520^!K-^#%&Ardwyn Caile^"7k^!(iries^`7"Toldren Deepir^"!(^!"<Ironforge,25.204^!Os49
.traine^!8LTrain^"+A^"+*spell^'\pToldren Deepir^#7l << Rogu^%DT^'""51.494,15.33^`:tFenthwick^!)h^G!dFenthwick^!!& << Rogu^%DT^'""61.170,89.539^_#"Buliwyf^"7shan^"fq^!!V19^"D(^!!V1h^!vC^'!@Buliwyf^"7shand^!!& << Hunte^/"+69.865,82.886^_#"Regnus Thundergranit^"Dt^G!d^2!i^&#!Warrio^0"o5.907,88.40^a%Uilban Tosslespanne^"LW^G!KBilban Tosslespann^#Sj << Warrio^0"o$"-%c^"hV^!!@2^G#CWarrio^0"o2.551,88.69^`%UKelomir^!"'^%#"^)t3bBuy^#1o3046^!1dRock Hamm^#Mdb^#1,can afford i^)8l^#!(^!"'^&"A^."-74.40,51.10,3^'?e^'"&74.40,51.10,^!U5^!=kte^!>'^!.%run Tra^#2"^[9enty|r o^"Elmiddle platform^(8inty^&EB6661^(E6Deepru^"QtRoundup^#50use 17117^#t-Use the^#1o3942^!1d^&Qqer's Flute^"=7on^"S{eDeepru^!Qt^+yE666^!L*mob^!.%ru^!Qt^f9n^!%6^-#v^#;|^%#\^%;l^1#K.timer 11,^0#K RP^)#g2^(#WMe Brother, Nips^#Iu^1K5zone^"tawind City^!*2ak^!"|^!&&^#J0rmwind^#&>Level^!,=^%8496^"'vFirst Aid^#U'nd^&"v71^!"jCooking^,S~ while waiting^%DJ^(&&c#wYou will^!Su^!,=^%8496^"'vFirst Aid^""Nto be 80^!DJa^"C2 at level 24^"C,^!26 !Dwarf^d!jNipsy|r^'7aget of^"C}Tram^#cW^%!2^!#_s^%+/ce^!,4^%*}^(A~^%&h^&|i^b&U^",5^'%[^c!zGrimand Elmor^)a,Grimand Elmor^%80^&%[Classic,51^!_V12.091^&&q353^4|4^&~B^c!zFuren Longbear^"0>^#8Luren Longbeard^#,\^&%[Classic,58.091,16.552^)||^*`<^)#1Ord^(7kDrui^6!d20.898,55.491^_"tSheldras Moontre^M:lSheldras Moontre^':#Druid
#ah^-!c^!&A,53.612,59.76^`G-Auctio^!J{Jax^!AD>>I^"3[don't plan to take^!)t606^"cfHerbalism] as a primary profession, buy 5^!)t418^"d=Earthroot]^#)Jfuture^")D
>>Buy^!'Sfollowing items^!)Jfas^!25^"!(s at Westfall shortly
>>This^"0!sav^"V~time as^!"uw^!"n^!/yto run around l^"0b^!!4mobs to kill. Skip this ^!%K^#9Twish to not^!"(any^!#s^!0n^"5dStringy Vul^!!ZMeat]^!#s13388^"i3Murloc Eye]^!#s13599^"!vGoretusk Snout]^!#s^!!|^""QOkra]^!#s13434^"0iGoretusk Liver]^!#s13279^"i3Flask of Oil]^(T.449,5,6123^)hS729,3,3^!H\^%Hi730,3,3^!H\^%Hi731,3,3^!H\^%Hi732,3,3^!H\^%Hi723,8,22^)hS814,5,103^)H[^,#/^&%L!$"E%C$&8)c$"T%-^65j5.724,65.40^`4<Keldric B^!w.^!K[^&G;^!Fj^'G.4830^"fsesser Heal^!fJotion^&Fkin sto^#S)^&FHdric B^!w.^"4t^54d66.277,62.137^_(sDungar^!5udrin^!S(fp^()4^(tb^,9Q^1tIDungar^!5udrink
]=])
