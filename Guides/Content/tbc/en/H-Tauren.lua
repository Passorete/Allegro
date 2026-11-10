-- Tempo Suite · guía de subida de nivel. Licencia: Guides/Content/LICENSE.txt
local _, TS = ...
if TS.Guide.lang == "es" then return end
TS.Guide:Add([=[

#tbc
#version 7
#group TBC Guide (H)
<< Horde
#name 1-6 Mulgore
#version 7
#subgroup Horde 1-30
#defaultfor Tauren
#next 6-10 Mulgore
]=], [=[
step << !Tauren
#completewith next
.goto Mulgore,44.92,77.12
+|c#wYou have selected a guide meant for Tauren. This zone will NOT work well for you due to missing one of the main questlines that are gated for Tauren only. It is recommended you choose the same starter zone that you start in|r
step
.goto Mulgore,44.92,77.12
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |c#fGrull|r
.accept 747 >>Accept The Hunt Begins
.target Grull Hawkwind
step
.goto Mulgore,44.18,76.07
>>|Tinterface/worldmap/chatbu^="nChief^&!k^)"E52^'"7A Humble Task^&!{Chief^+!k << Warrior/Shama^A'd6.05,75.32,30,0^"'2Kill |c#ePlainstriders|r. Loot them until^!#c^!'(10 copper worth of vendor items (including your armor)|r << Warrior/Shaman
.mob Plainstrider
.money >0.01^!!b << Warrior/Shaman^-![5.30,76.5^`#2Kawnie|r
.vendor >> Vendor Trash^&!{Kawnie Softbreeze
.^8#)^/(O02,76.14^_"DHarutt|r
.train 6673 >>Train |T132333:0|t[Battle Shout]^&!=Harutt Thunderhorn^&"{^5"h01,75.95^_"DMeela|r
.train 8017 >>Train |T136086:0|t[Rockbiter Weapon]^&!=Meela Daw^&#3^!(T^0&C>>^A%gfor their |c#lMeat|r and |c#lFeath^!%P
.^%&B 747,1
.^%&B^!!12^0*3^0.I50.03,81.16^a/zeatmother^*-?turnin^#-,Turn in^-,|^&-23^=-(Greatmother^:.T50.22,81.37
>>^%!p^!!JWater Pitcher|r on^!0j^!2+behi^"!Lf^)->^%!) 753,^"'h
#loo^..F7.36,83.05,0^,%H50.23,79.38,50,0^,%H51^!'B8.68,50,0^,%H50.8^!+o68,50,0^-%H8.43^!0"8,50^/!@7.1^"/74^2!C5.77,80.39^2!C5.56,82.39^2!C^("P^!!B$"[)'^t5{^%&847,1^(&.^,4j << Druid^'&:^!4w^%&+^,4j^!9LDruid^&%q3091^'%eSimple Note^*-U^#%o309^(2|Etched^&!HHunte^*!9^(+cRune-Inscribed^&!H^%1A^'!64^'!+Verdant^&!H^+!n750^'!+^&"'Continue^J:V^s57>>|c#bBuy|r^#2)84^!/qLight Shots] |c#bfrom ^"*H<<^!"#e^!%Zllect 2516,1000,750,1 <<^!"#e^S4?isQuestAvailable 750$"5:=^&2a^!8\^<2O5^(('ites^%D'Earth^"1e^=?,^37m4.07,77.4^P!w|c#b^#!?|^!,GfMarjak|r|c#b. Buy a^#%+5139^!#}Short Staff^)#kim^",*^##I132,1^"#:^%:4<0.0102
.itemStat 16,QUALITY,<7
.itemStat 16,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<1.9^'6(arjak Keenblade^-7w#optional^,5dRitesoftheEarth^"1e^">"Equip the^#%+5139^!#}Short Staff]
.use^!#d^"#,coun^%#e^m#D^@;fMountain Couga^;2aPelt^,2)^%#Yb Mountain Couga^%;hlabel^4!k^,&W2.58,92.18^_(tSeer Graytongu^&+6wGrind mobs^&6may^*("5^('p^7'>^&'S^(G=Rit^!J&Strengt^')lSeer Graytongu^""8^3624.60,90.86^/9C3.21,89.26^29F4.64,91.5^3:M5.82,90.52^29F6.35,91.4^#9(^,!08.05,91.83^29F9.25,90.6^29G50.98,90.37^29F9.10,89.50^49F06,88.6^5:.06,89.8^39G4.60,90.86^.9'$"%&Nxprate <1.5^3!7^"9P7.9^/;t^)!=6^2&k92,87.84,6^2&H67,86.83,6^2%e65,85.87,6^3AN1,83.71,6^0%e2^!#G1.53,6^2AN87,79.58,6^2AN6^!2G39,6^2AN9^!@u16,6^2%e3^!K`33,6^2&H^"@v82,6^2%"4^!IQ30,6^2&k80,78.21,6^3'/4,80.41,6^3#_3,82.15,6^2#<09,83.89,6^0#<3.90,86.08,6^!#<xp 3+11^!>v ^"/cto 1150+/1400xp^5CZ^%(W>1.49$(F(J^"):025^+)1025^<(}^)_<^"FB^+:#^!EgT^!6b^#hL^")-^Ka*2 silv^5`L|^!_O^7_`2^&<K!^#H!^%HO^0:#^!;h^")-^La* silv^5`L|^!_O^=_`^%8Y^!EgT^!6b2^/!e^zJH^!/-^.Ng^(Kt^%<*8^,L,^"aOboar$"DKk^eI53376^4HE67,76.6^`=wBrav^!c{^%Le376^';}Break Sharptusk!^&;aBrave Windf^"Q=$"9c3^"(?^#UP^%(3^(UB^%f'10^!(7^)g~7^!G`Charge]^%f'77^!a}^'g~155^"eeend^:g\^(I}^'+\$"0"4^"(?^#UP^%(3^(UB^%f'77^!a}^'g~155^"eeend^Bg\^%OT^-"+26,75.70^_!nLank^"f*^"(?^#U"^%(3^(Tp^%f'1978^+#B20^"W=Serpent Sting^'#(^!!T Farshot^&"g^#ZL^.519^!lo3^`/)ar^,#y4^(!?^)Z`^%!)8921 >> ^)kl9^"k_Moonfir^!'+^#-Aart Mistrunn^()8^5S#73^!%i^`*jRaven^#)=^(*!1519^')nCall of^"HH^+GqRaven^-)=$".m.^&&N^)[d^0ci^'sL4^+*t602^"%k^!"\ Shock^?qv^0A'55.99,85.4^/Ma52.70^!kF^2L\54.19,79^4K{55.73,80.2^3k!6.48,8^!>"^1KS5.63^!;,^2MA56^!;N5.5^2Ky55.80,87.71^2KT6.72^!MF^2K557^!@.9.2^2K557.69,86.7^2K557.31,85^4i755.99^#&6^-O_^(9v^9O;Flanks^(n#Snou^-Ny80,2^)Nt8^&Nf^'9v^1ZWBristlebackBelts^-!59^!E`3.33,3^#3mvel through^!Uscav^%T~^*=\DirtyMap^)OYBristleback Quil^!9o^9O;B^0N{^!m[mob Bristleback Quilbo^#NL^)\w^*=\DirtyMap^)OYBristlebac^!6'man^:O<Salve^+Nw1519^%NeBristlebac^!6'ma^"0/^,%z60.54,81.04,3^/LP62.35,81.27,3^/LP62.49,78.78,3^/LP64.71,77.67^)";^"hW^&;{ Thornmantle|r inside^!%Fbig hut^#!vhi^"!khis^!!`Hea^+z,3376^%!@^"hW^&;{ Thornmantl^2%>^!CF^+%y63.24,8^!+s40 >>Ente^!!g C^'%@^"Au^&"C^+%y63.24,82^"5Z^'zkT13426^"cv|c#lDirt-stained Map|r]^%_<ground. Use it to star^"zhquest^'fK4851,1,781^(@-^(peAttack on Camp Narache^"ii485^"H'^6)f^-hA$",)5^##5^.,3^12N63.93,78.34^/'"3.81^!C55,4^/.762^!GT6.91,4^/.761.3^!&i22,4^/.76^!bv78.89,4^/.762.53^!P32,4^/.764.2^!1v01,4^/.76^!Ng78.13,4^/.763.93,78.34,4^--t$"8*v^3&`86,80.1^2&?7^!.Z18^4"q86,79.97^4#50^!Up60^2"q6.05,77.8^3"s5^!"Y7.10^4"q5^!J"2^3&"^!7680.1^;"O^~'~^=e/62.27,82.03^2"n8,80.08^4#U31^!Uo^3#z3^#J%18^4#y^#!@^3%t1.34^!%z^3&71.7^!)w9^5!929^#a=^1!70.82,80.8^3*4^!""81.9^3&71^#\.3^3*T^("E^"!7xp 5+87^+dH880+/2800x^"W\^%Amxp ^+[/level 5^((+^61ohs >> He^!?hto^0.u6948^""q^eU4,^)O8^%9yf^'~V^!W[^#"y^eU4^*":^"":Seer^6"/^%%@^%[p^![;^)[c^1[++^,Zs^+&.^)\k^&G*^"VI^%Fw^6V<+^/V"^+&.^)WL^%G*^#H}^%Fw^*Hm^)H=^&I'2^([:^*Hm^)H=^#F'+^.HT^AJB^)H=^%[p^!5V^%Fw^55I^&[p7^,z;^+yV^%5a63^+yg^3z,^%#>^">f^7&s18,76.07$"bbo^:;3Callof^"Np^#9NRock^-E@^"3~0.15^"E& ^%D}oward^!!3rock^@;4#requires Rock
.cast 8202 >>|c#wUs^!?L|r^"<{743^)LEapta]^#*B635^;NM5^"3~0.1^ZN%^!Bzc#fManifestation^(T4^#*e^2+2^)*n^(A_^3UuMinor Manifestation^'Up$"<WM^&+@^!Y1^2+2$"QUg^!SN33^-ST52^!"HHealing Wav^(WlShikrik^)b!1^<S0$"2eH^"ck1^%Q(^&cZ1^#!u^!eC's Mar^!Z9^""104^!a\^(c\18^!!tArcane Shot^5c;^2h(^#eD#optional^/&B^qe,^""104^!a\^(c\18^!!tArcane Shot^5c;^*!L$"4c"^!#"46^!51^')=1^#ik^!Pqs^&&O517^!51^()=0^"beWrath^7g/^2%d^#{A^5%C^s!w^!#"517^!51^()=0^"beWrath^7g/^2"E$"0n+^"#012^!51^(#"^#O2Parry^&&O634^!cE^')=10^"l4^#ku Clap^Yna^8+t$"?#Q^A!Y^"#z^,#g38.51^!F:^`#JAntu^*l&65^(zAA Task Unfinished^&!\Antur Fallow
]=])
TS.Guide:Add([=[

#tbc
#version 7
#group TBC Guide (H)
<< Horde
#name 6-10 Mulgore
#version 7
#subgroup Horde 1-30
#defaultfor Tauren
#next 10-12 Eversong Woods << !Shaman
#next 10-13 Mulgore << Shaman
]=], [=[
step
#softcore
#completewith BloodhoofHome
.deathskip >> Die and respawn at the |c#fSpirit Healer|r
step
#hardcore
#completewith BloodhoofHome
.subzone 222 >> Run to Bloodhoof Village
step
#softcore
.goto Mulgore,48.2,53.4
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |c#fAhab|r
.accept 11129 >>Accept Kyle's Gone Missing!
.target Ahab Wheathoof
step
#softcore
.goto Mulgore,46.97,57.07
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |c#fMaur|r
.accept 766 >>Accept Mazzranache
.target Maur Raincalle^%&qxprate <1.5 << !Shaman^(&k^,"c7.35,62.01^_"FRuul^)!_43^'!MDangers of^!'-Windfury^&!8Ruul Eagletalon^#"txprate <1.5^-"d7.51,60.16^_"FBaine|r
.turnin 763 >>Turn in Rites of^!'-Earthmothe^(!\45^'!MSharing^!'-Land^(![7^'!MRite ^!&!sion^'![4^(!NDwarven Digging^&!8Baine^'&*^#"txprate >1.49$"b%D^`"4 << ^#'_^;!Klabel^-,J^-)[63,61.09^_%*Innkeeper Kauth^(#>1656^(#0A Task Unfinished
.home >>Set your Hearthstone^3,(^%!KInnkeeper Kauth
.isQuestAvailable 771
.bindlocation 222^!%:^'%`/Druid^-#}5.66,58.60^a/Nhnott|r
.vendor >> Vendor trash. Sell^""0weapon if it gives you enough money for a |T135145:0|t[Walking Stick] (5s 04c). You'll come back later if you don't have enough yet^(.@hnott Roughwound
.itemStat 16,QUALITY,<7
.itemStat 16,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<4.2^!%:^'%`/Druid^-#}5.66,58.60^O#a|c#b^##+|r^#.phnott|r|c#b. Buy a|r^:%i|c#bfrom him|r
.collect 2495,1,761,1^:#f^"%u<0.0504^v#GWarrior$#!'i3053^"%`ooden Mallet] (7s 1$"f%B9$"!&A^J(v^5#,^8(,3^L'k701^k!o9^&&AHunte^0&250,58.4^`<!Kenna^!0;^s-*611^!&7Ornate Blunderbuss] (4s 1^b1e^""( Hawkseye^)#o8^4#|8^@#b3.0^~#8^/&l^%"(^0.L611^!&7Ornate Blunderbuss^8&%509^.%b^""( Hawkseye^)%;41^*-,8^4#|8^@#b3.0^~#8^7%W
>>|c#bBuy^#%12384^!%&Light Shot^.#k^)!}^'#U16,1000,750,1^)!}^4#>^26a#optional^,KwWell
+|c#wEquip the^;5.
.use^!4O^""Zcoun^%4P$"!3t#optional^,KwWell
+|c#wEquip the^;-/
.use^!,P^""Zcoun^%,Q^~+u^P&F^8+J^#"A509^*"7^!*p^q*:^7M9$"TO/^.G_76,57.53^_0zZarlman^*FW7^,FH^1Ef71^7Eu^##:^#!{ Two-Moons^<%y$"_Y1^.Y@71,59.32^_"`Harke^!!t^&#_^(!<Swoop^!(+^)N5Harken^!Qatotem^&(3Tauren^/YA53,60.4^a>{ul^+S-8^'!;Poison Wa^)-!Mull Th^!-2hor^0Y9^*[B^5_E$"dZzsticky^1-q^!4%wGe^"bfitems^!;<^(*C a^";Nquest throughou^"bfzo^"SW^%-o 766,1
.^%-o 766,2
.^%-o 766,3
.^%-o 766,4^-"m^+-pAmbercorns
>>Kill |c#ePrairie Wolves|r. Loo^!bfm^!;<thei^!44lPaws^!4(Kill |c#eAdult Plainstriders|r.^3!fT134028^!36|c#lTender S^"!+ Meat|r]^!hj|c#lTalons^+#;48,1
.mob +^(!yf^'94330^!<c^!,5^+#+48,2
.mob +^/!7^&"P!^H"G^3!7^3!fT134028^!36|c#lTender S^"!+ Meat|r]^'94330^!<c^!,5,1
.mob ^/!7^*W`^("2#loo^-+N50.36,66.49,0^2+M64.44,15,0^,'>50.36,66.49,15,0^,'>51.92,63.85,15,0^/!@13,71.06^!!&
>>C^##7^#nLp^'"T^%?owThey can be found ^!-h^!*:trees on^!*:ground^+'"71,^"</^,%\next^)%A^!0#s|r^)*E^#!9^7([Quill^,'#^"BOmob Wiry^"0%^""~^!0#^.)F^3"G82,66.66^1!e82,66.66,60^1!B06,63^!`'0^/!B2.79^!,}6,60^/!B3.98,61.68,60^/!B5.67,62.77,60^/!B6.46,64.93,60^/!B6.02,67.7^5!{02,69.65^2!62.33,70.0^3!W0.40,70.24^1!648.60,69.4^2!745^!"&9.70^1!648.58,67.3^#!W^_.}^!%f$#M.4$#[#a$#D*>$"N3V^67e^!.V^!G3^!%P>> Fi^"&5fKyle|r. Use^"/t^D&ato feed him^#/\He runs clockwise in circles a^!/)^/lU^*,.^&#Junitscan^!FC^!">Frenzied$"5D#^%H~^!B_^%Ho^,BOimer 8,^)BO RP^'@T54^'@GW^!A;^!!-Cleans^)D@^2B:^;#&^/6'Well Stones|r^%!:^!@2ell^,5(1^/3:^!8'^!?I^.)<68,66.28^#!a^#"A^&S+39^"Oh^!A;^!!-Cleansing Totem^!Tnwa^"5|We^"Bm^'"\54^#"N^%"=^""z^/"135,65.78^1/535,65.78,1^2/670,65.59,1^6/65.94,1^0-*4^!/;6.40,1^"+`^c#2^*Gw^,#HGnolls$"SE;^*Gw^%"=Gnoll^4=j3.5,73.^2,#3,72.^2/6^#!V9^9!P9^"&!Go^"jkand forth betwee^"A5two camps. ^':%alemane Tann^!1F,^"9~alemane Skinn^!1F^%8<ePalemane Poach^!1F^##jBe careful of^"dFeSnagglespear^"dFw(Level 9 rare). He's too difficult to kill.|r^(-gSnagglespea^+8,^!aJ^"7ualemane Tann^"cQ^&7B5^&78Palemane Skinn^"cQ^&7B5,3^%7walemane Poach^&D0^*%!KyleFed$#:/c^/Ul63,61.49^_4-Jhawna^1kH81^"i/Ice Cold Milk^)j~er^"jn^*iv^-kE396^""kFreshly Baked Bread^)j~er^"jn^&z9^3tJ^'7n117^!-w749^"jG^*iv^&7m4541,10,749^"jG^&z9^#2/Jhawna Oatwi^+vm25
.isQuestAvailable 756^!!&^)0c^)*>^d4,^%'WfBai^"+2^%3>^!8L^%9,^38@^&8U^(gm^(7{^"5O^&#(+^.8"^7:A^&!*45^(9/Sharing^!(.Land^&#(+^!!2^'(g^/'y51,60.1^6"E>^!'a$"-:A^!8L^%9,^38@^&8U^(gm^(7{^"5O^?8,^&C{^)"3^.'w51,60.16^_"(^.([^C&u^-&I^-u,^,!~6.80,60.8^`)PVira^!#Vrain 3273 >>Train^"<A966^",5irst Aid]^)*8^'|KVira Young^&iK^/+*^-E~66,58.6^a%Aahnott|^6+\. Sell your weapon if it give^"7venough ^"*6for a^9v[ (5s 04c). You'll come^"5%l^!E"if^!!vdon't have^%!qyet^(tu^!"Y Roughwound^v|s^{#j|c#b^#"i^"9+^'"\|c#b. Buy a^;}Q^(1mim^"4s^#~w^!|y^"0W^(tu^!"Y Roughwou^+00504$"!|s$"~#[3053^"&5ooden Mallet] (7s 1$"f)c9$"!#6^J&j3053^"&5ooden Mallet^:&"3^L%`701^k%*9^&#6Hun^!SW^-%P50,58.47^_)[Kennah^w0u611^!#,Ornate Bl^!6`buss] (4s 1^b/WKennah Hawkseye^)!d8^4!o8^@!T3.0^)!-^!SW^-%P50,58.47^e%8Kennah^2,C611^!#,^1%d^6)k5^!a4^#)H^')&414$"2#j^*3V#optional^,J+Clawsx
+|c#wEquip^*VT^22%^"Ip2495^"#6coun^%1P$"!0t#optional^,J+Clawsx
+|c#wEquip^(VT^4*(^"Ip2493^"#6coun^%)Q^~(u^<#5|c#w+^.&&^8(h^#"A509^*"7^!(/^q'U^*B|^!C*^"&Y^%WEVisio^.G.7.76,57.53^_.7Zarlman^&TNDo not follow^!ACwolf that spaw^"oP^%Ac71^(AVRite ^!Nwsion^'Ct72^'CgRite ^!Nwsion^&'pZarlman Two-Moons^'C/^"&Y^,EZ^#WDVisio^.G.$"m%7^>!{^3087.81^!s3^`TzYaw^'Ek5116 >> ^"EW^!3,class spells^&!}Yaw^!GNpmane
.xp <8^(g#^2@58.48,59.64^_%-Genni^(El5186^&E[^!3,class spell^'#&^"!N Runet^"OE^-"h^4>.9.52,60.5^!l;^Z:,rang^'!H284^A#@Kra^!1Zone^"S'^-"h^#(I^/e/^!"<1^`LINar^!46^"!D8044^A#@Narm Skychaser^+"j^)-w^"(3^%`P^#k5^/f-47.3,56.9^/e27.3,56.9,3^0e39.4,63^3!>50.^!'+2^2!<6.^")5^#!<$#Hf@8.2,53.^`)/Ahab^(,D^!dM^(,6Kyle's Gone Missing!^&"dAhab Wheat^&Pc^3l)5.14,60.65^/kH1^!;k9.23,5^2kI0^!ZB24^2!8^(!b^1!77.47,61.26^2!89.65,62.40^#!8line^3!L3.0^!ZB24^*!d57.47,61.26^!';5,62^c`|ori^'2nHe patrols alo^#[1eastern road|r^'5-49^)_Oe Ravaged Caravan^(%5Morin Cloudstalk^3l[^#9L$"Ttw^3"o^&w8Swoops|r^)"'^#&i. Loo^!!zm^!"Dthei^!F~lQuill^!8F^(!61^%tqWiry Sw^!(~mob Swoop^.g\^*"onext
>>^&w8S^""~^)vbCougars|r. Loo^!!zm^!"Dthei^!F~l^!"b^+!n5^!!_^"syrairie S^#"~^(!75^!!K^!syFlatland Couga^#"y^/~84,48.17
>>Click^&})Sealed Supply Crat^+cY^))d^2#K^&ed1^;#V^-g[^"/0^#"b^2)"8.1,48.6^/-58.1,48.6,6^0-64.5,40.1,6^23Y4,50.7,6^"~j$"a&!^9@G^0!4^!9.23.36^1-552,23.36,6^2-V51,19.08,6^2-z21,18.67,6^0-62.99,17.34,6^0-61.00,18.40,6^24:84,20.74,6^24:8^!#,69^4!852,26.1^5!Z72,28^"2:^19o79,29.3^5"?24,30.0^3"?4.21,30.43^2!|6.15,30.35^4#%77,30.4^3"b8.79,28^"?%^.!560.56,25.8^#"b^0-_^o-5^!%=Taloned^,,E^H#|5.06,32.48^1"\06,32.4^3"b3.84,40^"u?^/!33.19,45.1^5*"45,48.8^3*"9.04,52.7^2's59.12,58.0^3's^!)?44.8^#'0^"5KFinish gett^%v-^25=^14b^*+cWolf Alpha^5+e^*+cWolf Alpha^/4L^2+9^.4;^!+9Elder Plains^">C^#+;Adult Plains^">C^.4,^"+:^+"F^"+:^("Q+^("e^<"8^(A.^;0Z$'@/{.xp 9+3485 >> Grind to 3485+/6500x^"([^7_\softcore^,>6Th^!a!horn
.deathskip >> Die^!8Wre^!WH a^"@v|c#fSpirit Healer|^%Au^5_Zhardcore^,>6Th^!a!horn
.subzone 222^#N!vel^"kfto^/Ic^.a~^(_Z^-%7$"bV9^*_\^%:CMazz^";L^/9297,57.0^`n(Maur^)As6^!ZP^#A`^(2(^(w5ur Raincaller
.isQuestC^(/a^4ls^8%F$"m~M^4l# (5s 0^bs9$"!{S^'jV^+li^8%F^[&V^/vV^&%h^0v;^4#c^8~j5^!uG^!oC^B~@504$""qV^8!<$"m&V^4oy (7s 1$"f*9^'uD$"&#Q^J'3^4!8^9&F3^L&)70$""v8^:#H50,58.4^`4wKennah^w1f^8{g (4s 1^b0HKennah Hawkseye^q{,^F!J50,58.4^P4w^/%(Kennah^2-(^8{g^7*>509^.)~^.%&^')T41^*1d$"3#f8^!|>6^f"EMoora^!/G^&*-516,1000^")|^)z/^%)soorat Long^"H%^"#Wcount 2512,<800^("{^?4\^(Fp^5>bCleanse
+|c#wEquip the^;2{^"ml2495^"#Wc^""q^!83$"/7V^a"2^40K^&!23^#!(^""q^!/v$"./<^b"2^8(2^#!2509^#!(^#"q0^!qi^o&}^7K.^7Je^-+z9^!/N73^_3|Haran^8;J^#K\pai^'*EHarant Ironbrac^"Iu^6K.^.Y+71,59.32^_3|Harken^*F51^(F'^!T<^!#Ping^&*DHarken Windtotem^1EP^"Gc^)i,^4K,^.Y+53,60^csZull^)#G5^)L;^('h T^""gtimer 8,^('h Totem RP^(oq8^)oe^&'f ^"*+^)##Mull^*'i^"%n^([*^!M`^)'h^+/z^:2?8.38^!aP5^_!dNar^!4+^"Nb8044^ANUNarm Skychaser^+N"^'/u^,[:^."!38^!aP5^_!dNar^!4+^#oo2984^'oeCall of Fire^##Ler >>^Q#<10^("b^?L_8.4^!",64^_"%Gennia^)U`8^!'f^<#;Gennia Rune^#)b^-"g^ADD^!`260.58^`@,rang^'#N2^!!-^>#=Kra^!4Vonehoof^/"i$#7Vy^80s6.63,61.0^`&"Innkeeper Kauth|r^"ndbBuy^#7V281^"<OIce Cold Mil^.SZ^.=[^!ncbBuy^%:+968^!7JFreshly Baked Bread^-A~^)&U^/48T^!4%<< !^%>F^%>e1179,10,746^">L^*=V^&>f4541,10,746^">L^%&P^%!QInnkeeper Kauth^)A:25^&1HAvailable 74^"[8^*!.^75kBurial^dnd^-tB^-sy^,s1^Q">^.{M throughou^!4Qgore^o{<^D7H^/4/^%>*^,(+4.4^!wP36^#!hUse^*By39^!%p^24q^"55^!%Uw^#icWe^"5|^'!15^L(L31.27^!nZ7^){PBael'dun Diggers|r^!:7|c#eBael'dun Appraiser^7{?T134707^!#@|c#lProspector's Picks|r^#CU470^!n\|c#wSmash^(#O4707^!#@|c#lProspector's Picks|r^)"}^"K<pForge^%-'wBe careful as^7!S cast^%#K92^"#ALesser^!o[^""}(Ranged Cast:^!o[s^!!2selves ^!S_nearby mob below 50% health^"Sabout 75 health)^)K/4702,5^!*@7^+'k4^&|C^,!l^"%l^/!M^<'V^0y*34.08,43.71^.qe34.08,43.71,4^/qf32.98,42.96,4^/qf31.72,43^!!a^/!331^!!a2.09^1!531.12,40.87^1!531.74,40.3^5!V44,41.17^1!533.57,41.30^1!533.82,40.2^2!634.48,41.2^3!V4.50,42.29^"!5^((|Windfury^!C| Witche^)(`Windfury Harpie^7(>c#lTalon^,,7^"U"^",!ndfury^!C| Witc^!/wb^!C|fury Harpy^I-Znext^,!033.37,36.52,50 >> Ente^!(- cave just north of^"0"^,#P^=)b^!1>^#34^.&m72,36.0^`<;Wiserunn^!}c^&H072^(H%Rite ^!|Jsion^'GB73^'BFRite of Wisdom^&6:Seer Wiserunn^>)d^4PfSacred^#34.destroy 4823^%-UDelet^'-D12^#V"ter of^!!8Seer^"\Nw^!7h^!;8bags, as it's no longer needed^>}a^*!tSacred$"m5)^,"yKeep an eye out^!"H|c#eGhost Howl^&+nhi^"+bhis^"%A35^"?V|c#lDemon Scarred Cloak|r]. Use it to star^"7Mquest^64*Ghost Howl|r is difficult due to being level 12^*20854,1,770^('/0^)Nce Demon Scarred Cloak^#50854
.unitscan Ghost Howl^I!M^!*4$"::W^!*y^!+Ned^(9@^=)0^++t^*.g59.85,25.6^`Z}Rain^!Lm^(P+83^(-(A^#(&^&.p^#,hLore^#C_Rain^"Lm^Z#NBristle^!oYInterlop^!9`^("-83^&1=Bristle^!oYInterlop^?76^!!&Riteof^%,p^*.g61.45,21.01^Y.Kthe^!-mAncestral Spiri^!\>^&-W3^0-L^%,p^&%B5^'&KJourney into^%Db Bluff^&&2^-!g^O=+^('U^.8o^('U,35^.8o61.14,22.93,35^.8o61.77,22.49,35^.8o62.18,22.05,35^.8o62.32,20.89,35^.8o61.62,19.50,35^.8o60.44,19.50,35^.8o60.16^!"U6,35^.8o60.41,21.96,35^.8o6^!:i22.88,35^+8L$")%0$"*."^#(k^",j^%(\$"%,[$"T5}^3'352,23.36^1&p52,23.36,6^/?-57.51,19.08,6^/?-55.21,18.67,6^/?-52.99,17.34,6^/?-51.00,18.40^1!549.84,20.7^2!649.8^!"B69^1!5^"bD26.10^1!549.72,28.1^2!650.79,29.3^5!V24,30.0^3!V4.21,30.43^1!556.15,30.35^1!557.77,30.4^3!z8.79,28^"bB^.!260.56,25.8^#!z^063$"F5h^0"z5^!002.48^1(w06^!LI^3#b3.8^!Lg8^2&n53.1^!WZ1^5)>45,48.8^3)>9.04,52.7^2'259.12,58.0^3'2^!(\44.8^#&K^c+Zmob +Prairie Wolf Alpha^"!k+Prairie Stalk^%Oi+Prairie Wolf Alpha^/*tmob +Flatland Couga^-+)3^"!k+Elder Plainstrid^%Oi+Adult Plainstrid^"`w^**K^!!j+^+!e^!!j+^(!,+^((w^EJ\^</q$'@/2.xp 9+302^!UPGrind to 3020+/6500xp^&l!C^(/[^&l!C^((y$(1(5^#)+7^-)"7^=(m$(0(4^%(q0^-(h0^:(T$(8/+44^,(o44^((\^%~t!Druid^,M0Bloodhoof^"N7s1
.hs >>Hearth to Bloodho^!jsllage^"bI6948
.bindlocation 222,1
.subzoneskip 222^&~uDruid
#sofcore^,M0Bloodhoof^"N7s1
.deathskip >> Die^!ofrespawn ^#}-|c#f^"V#^!wW^!k7^%~tDruid
#hardcore^,M0Bloodhoof^"N7s1^-#w7.33,57.17,1^"/dTravel ^!Ovto Bloodho^!jsllage
.subzoneskip 222^&~uDruid^-#w6.97,57.07^_O+Mau^*q-66^(U#^(F/^&TeMau^"TOcaller^P.G^."#75,60.24^_!fSkorn^*`.0^(U#^6hY^%p6korn Whitecloud
.isOn^!.C 770^&"3Tauren^*.-^_!fBaine|r,^"U@uul|r,^"!)ull^'v_fHarken^)`.46^(U#Dwarve^"}&ing^&Te+Baine^'"W^/#/51^"aB^(!z^)[yDangers^-zv^'!NRuul Eagletalo^.&Z7^!/#2.02^'!z58^*%C^!e0horn Cleans^"!Qimer 8,^#e2horn Cleansing RP^'eV59^'eIWildmane Totem << ^%&a^%!LMull^%e3hor^.&Z8.54,60.38^('p1^(!l^!I! Hunt^*!Q^""%^!zn^"[@^,!48.71,59.32^7;3^5#K^%z;^.*6^t#3^%)/^")6$&,(|^+"Q^%%L^%"B>1.49^u!z$#y):$"y.&^3&1$&"+u^b-5^&Ho^*&4^/(#3^!w#^!eL^Z=W^,#e5^)#Q^)!9^!-G^'<K^-(4^&BI$"*9H$#D+1$"2./^|%W^&#H^"#N^'!+$"}#-^&%b^C'h^&-@^\%A^/*9^@'w^/'N^7`\^(V3^42M^EVQ^*Kq^!pFTeeth
.destroy 4702 >> |c#wDe^!&sthe|r |T134707:0|t[Prospector's Picks] |c#wfrom your bags, as they're no longer needed^(L2Hunter^-"!5.50,58.4^PJ,|c#b^#!-|^!w#fKennah|r^"qybBuy|r |T132384:0|t[Heavy Shots] |c#bfrom him|r <<^!'d^"o2llect 2519,1000,6061,1^)!E^#'E^""+ Hawkseye^&#A^3N*8.38^!zG^`,ENarm|r^&@22984^'@&Call of Fire
.trainer >>Train^"#nclass spells^&'GNarm Skychase^'#B^#Uh$"}P? << Warrio^.#3^!Z<60.58^_(\Krang^!#,^&%} ^=%sKrang Stone^!0m^;*F7.81,55.6^`DeYaw^(&H60^!-k^#&6Taming^!0*Beast^I&"Yaw Sharpman^''a^2%68.4^!':6^`TlGennia^!#,^&%} ^6%s^#&D5928^'&9Heeding^!0*Call^&"cGennia Rune^+-9Available 592^'9v^#a|^&2&$",#W 8924^@%>^.!Q^%!)^#'"^1k!39^!-37.43^/h,2.87,54.88,5^0h-0.73^!&d0,5^/e[39^!-37.43,5^!e:use 15914^%1NUse^!"<^%.q16^".g^#%YRod^"0von an^"//eAdult Plainstrider^"//wat max range|^!.9^#)3^".#
.mob Adult Plainstrid^(+9$"+'"^#0W^#,E^&Dg^.,6^&,L87^:,A^9+Z^8&O49.49,42.27^/%e7.18,50.15^2%h6.65,47.22^2%h8.18,45.27^2%h9.49,42.27^,%&5^Q#q^##8Prairie Stalk^A"~87^%"SPrairie Stalk$"6":^&(%^!'K^A's^(/[^l'?7.25,41.3^0,.7.25,41.33,8^0%<5.41,40.29,8^2w657,44.40,8^*#z6^Z#j^!@5^0"y^#o3-cast it immediately i^!Bay knock you down^%;awIf you fail^"o3un out of^%'@Rod Charges, abandon^!'9quest, then pick it up again^!D7come^!m\^-"d8^%)E^!#<$">).^*T?^8'Y^(bV^!3+^I'.!^%&[^)K&^.&063,6^ca5Jhawn^!3=vendor ^.AP815^!#`Ice Cold Milk^)A,^!)o^&@'/^#76vendor ^-AP3968^!#`Freshly Baked Brea^"#N^#A'^!)o^);U^#&|Innkeeper Grosk
.money <0.05^&!*^"#" Oatwin^!uW^,:m765^-F(^9%0^sw=^#&'8^*>8he^#'b's Wa^'NA^.ui^,F'^1,M55.1^!ZC65^2+G0,59.2^%6y^++C3.^!FT.24^11/55.1^!ZC6^21s57.47,61.26^11/59.6^!Mo4^%7;line^*+?0,59.23,53.^!FT.24,55.1^!ZC65^+",^'!f^`I1ori^'/<He patrols alo^#+\eastern road^*`d1^!Al^(},Ravaged Caravan^'nS6^!<\^(%JVenture Co^'nS6^!6O^#%JSupervisor Fizsprocket
.unitscan Morin Clouds^,5&^&PS$#`#d$#"(7^A%6^3m>^*WV^*%C^*!u61.51^!8+9,20^"E6vel to^,%z. Mi^(1P^3m>^*WVnext
>>Kill^!6I^'%t. Workers^'`7e^'%t.^(%Os^*4:764^%4)+^'%t. Work^"Sy^&Mp4,2^"4'+^'%t^)""^<#0softcore^%a7^8%!4.95,43.33
>>Run into^!&Smin^"<#hu^"&Tright/east side. ^&"U^3+E|r. Loot him for his |c#lClipboar^!&B^(!@5^&9}^3+D^;#/hardcore^%a7^8%!4.95,43.33
>>Run into^!&Smin^"<#hu^"&Tright/east side. ^&"U^3+E|r. Loot him for his |c#lClipboard^&&oBe very careful! It is easy too overpull in this^'"kescape is difficult^n%J^00N61.3^!IP5^/0161.3^!IP55,2^/0160.10^!?D4,2^0019.50,48.21,2^0019.68,48.85,2^/0160.14,49.14,2^/0162.01^!i34,2^/0161.89^!?D4,25,0$#')N$&?6c^!8(^)27^(!W^(d[5^)n=^Z7L^1?2^6sL^()~Flatland Prowl^!)a^#/+the^"/!thei^!N4lClaw^+)98^'[LFlatland Prowl^/T.^*!.^05l.^!Mv15^!U`Tame a^*U#Wolf^"s?^&#,This will allow^!M<to ^!a6^%Gg27^"FeBite Rank 2]^+TAWolf^"s?^:!>^#0T^(s>^2,s6.34,67.01^/*C7.19,63.7^2_a66.34,67.01^1&/63.86,66.31^1&/61.81,65.5^2VS61.61^!2A^2!663.58^!o6^3!V5.5^!+'3^2_567.62,59.0^#,2^('e^/#ds|r^"43e area^7'C^!#%^+/:59^-[E^0#Z^,&J^82|$"a"e61.61^!2A^2!663.58^!o6^3!V5.5^!+'3^2_5^.&w$"k,"^'?N^0,5deathskip >> Di^%\%spawn a^!&0^"Oypirit Healer^(~v^2*E^'<b^0,5^*!.46.5,55.5,150^#o|vel^!Z7 to Bloodhoof Villag^6B2^1Py8.53,60^c0zull^*DB9^(4~Wildmane T^"uu^&OV0^'VVWildmane Cleansing^'~*ull Thunderhorn^/Nh^&uE^+#JCampTFP
.^%bf^"5#A^#be^<?G^&N_^&uE^+#JCampTFP
.^%bf^"5JA^#be^-5<step^,#KCampTFP^-(*9.6^!!|,10^!'izone^!5=Barrens^("y^#HBBarrens^'Nh^)y0The Barrens^!e05,59.15^_!uOmus^![zfp Camp Taurajo >> Ge^"%3^*!9flight path^&'/^!!E^*'!^/a<854^,|N$"E"I^*!9flight path
.fly^%'! Bluff >>Fly^""l^!&| Bluff^&'/^!!E^*'!^!#,^!+E^#&~ Bluff^2|i32^##j^'%U^"6"^%#S^+|M^%"I^!&| Bluff,45.83,64.7^``I^'auPal^!!Ahome >>Set^!p` Hearthstone^7#y^+!=
.bindlocation 1638^9#0^;"M78.1,28.6^_"#Hamuul Runetotem^)e[86^+eK^%)|Oases^&#fArch^""J Hamuul Runet^!-Z^+"Q^\""Tura^!n"^0"B76.7,27.3^&.!592^)l:Heed^%k[Call^&-U5922^'-HMoonglade^&#fTurak Runet^"-ZisOn^!&|^!"(^A&g^&"8^g#;^U!a^+#I^7Cz89^!3A|c#wCast^#8W575^"8LTeleport:^'!I]^(*?^'!H^1&f^&!H,56.21,30.6^`(yDendrit^!}>^'".2^(""^(!H^&!a3^(3@Great Bear ^"6q^&!?Dendrit^!|{rblaz^'5=^3#I39.2,27.^Z2H^%<q^.!W^*CL5930,1^&!E^0!Wskipgossi^'{K^v%f^%!)$":#I^!!f^%"'^0!W^'!o^(&@B^#;L^3-S^8!<^1%f^!!5BearForm
.h^!;_^"3a^0!ncooldown item,6948,>0
.use 6948^03*,1^663^9!=^)Az^&#`44.29^!4w7^_#HBunthe^!yE^16{ ^:6eBunthen Plains^"{)cooldown item,6948,<^#;q^06-^,!=^"5J^!!5BearForm$"+-U^'"V^)/!^4(m^#)'600^)(zody^!Hz^!'b^Z2"^1;(7.00,49.82^`!wa^!Effly^-=L^##g^)=3^'2"al
.sub^&"w37^53b^(>T2^#\z86^"'01571^%+FUse^%JE857^!+/Cenarion Lunardust] |c#w^"Hk|^!ONpMoonkin Stone^!Jn^&P5Lunaclaw|r as he ^!Hqs. ^-,{Lunaclaw^&,_ afterwards^'h8^&n&^,!zcasts^%"m152^"1,hrash^""G(Charges 2 extra attacks e^!n+10 seconds)^&PkSteer clear of^'"?e^%B6eads^"";w^(Vn^*2Q6002^%V0^%!G^&#u^,!G^22#Tauren^3D[9,5^b>&Kirge Sternhor^!+"^%=(5^!He^"'CJourne^!%*^!:Trossroad^'<_Kirge Stern^&JQ^2&d^##f 38^(w&no^"-Zward^!#?Crossroa^&!-Make sure^!WHstay o^"&/road. Otherwise^!WHmay aggro high level mobs^#UE^0%(52.26,31.9^a.mong^!&&^#-~^"Bv^)hq^*Bd^(*G^%"m7^(:NThe Forgotten Pool^'"=Tonga^0,v^6%.51.5,30.8^`,&hor^).&^""f^%-n^?"VThork^""#^/%'51.44,30^bJ7Helbri^*IE48^'%dFungal Spor^)Hzpothecary Helbri^"%,^4#y0,30.3^b<[v^#4Gfp^,(c^)OU^+(b^2QhDevrak^1Q>48,870^8"+21,29.0^`!dJaha^)*66361^'%dA Bundle of Hid^(HzJahan Hawkwing^6)C>>Collect^!efLaden Mushroom^!vHroun^"(d^-%S^".SKeep maximum distance from^!2nKolkar^#2[as^!."l^#k} m^%!G. They are^#-k12-14^+sm48,1^5#s45.06,22.54
>>Dive ^!2gwater^(4spBubbling Fissur^!Aq^'si70,1^#!{^(jm^*1C5.2,23.3^&g}^*1C5.2,23.3,4^'g~^*1C5.2,22.0,4^'g~^,1C6,22.5,4^'g~^*1C3.9,24.4,4^"lT^W!\^".SKeep maximum distance from^!2nKolkar^/2[. Th^G&|^5k[ZamahPickup^_k=^6j?ZamahPickup^-5#^-i\^,/@$"73O^!1_^)20^.1K^&1g7^+1[Stagnant Oasi^!1t^#eM^91;^3*c99,29.89^iZtBoorand^@b=^05W^'!+Boorand^*Hk^*KL38^#1(^#G{^*&E$"*57^")%Wait^%z( RP to finish^+t;starts a 45-minute timed ques^!Q&^%#P^!3~^%#C^-3pimer 7,^*3p RP^(<F3^(/d^'3V^!&E^>3c#sticky^.jpuldronStirrer
+|c#wYou^!(9on a timed quest, don't go afk. It^"{4get turned in^%/G5-10 ^"#es^"Fk pick-up|r^)bD853$"19J^##K^#5n^%#>^05`^'5v^(L!Rid^8h%^#7M^2p|^+!b$",9D^MkF^%7M^8NI^5iZ6,55.^`.sAhanu^+%}^)SM^4%5^'%J^()[Tal^!+3Wind^!%6r Master^')>hanu^@}Y^+!237.8,59.^`#(Eyah^);z74^(H?Prepar^",vfor Ceremony^&!iEyahn Eagletalo^'{&^8o_0.93,62.7^`1EAnsekhw^"0[rain 19^!|)^!!-Two-Handed Mac^)E`^#!9
.money <0.10^"2d << Warrior/Hun^!%~$"4"?227^"M,^!TVav^)E`^#!9
.money <0.10^%2d^CY-28.14,32.97^+<+^)"828.5^!sO95,^!UD^(}{the^#O} Ris^"9/en^!>5he pools of visi^#"Q^'vn^3*I^)"822.82,20.8^`Hj^!51^*Mu3^)1W^@5;^"51^0%0EndGuide^"4=Equip^%WwT135145^"\#^#"6 ^#"/]^"\D5340
.itemStat 16,QUALITY,<7
.itemStat 16,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<10.1
.itemcount 534^%CV^>tw47^!c;221^_!c^-bN^#al^&b7^Ga[^3cT0.4,29^aV2Rahauro^)zh7^)zYSearching^&=*Lost Satche^(|s72^)2>esting an Enemy's Streng^(OIRahauro
.dungeon RFC^-1g$"*fs^'2{^)'o^823^'2H^(00Return to^"M4^*e;^%%/!^E1\60.0,51.^`l3Cair^!cK^%"l775^0Tkin^6:d^"!H Bloodhoo^'oz$"`"din^68S776^)=*te^!/Lthe Earthmoth^(7o^"!H Bloodhoo^'oz^,"d>1.49$"I"Min^6:d^"!H Bloodhoo^'oz^%"e$#F&*^*5E^!E\TurnIn^1~D^+ei^K~"380,1^,tE^#Ly^*!.$"Av?^)b5^%th^0efal^*Bc^&DE^6zm^*tC^#Ly^*!.^"7Z^!E\TurnI^4g=^p`u^'"=^)k~^5(H^0eC^7&FZeptoUC1^";*Abandon any leftover^"N:^"c`have^#Zp^=&F^&Z?9^!7q^&>8R^!5Pt^6*V^'"063.09,37.1^`6uBrago^%h<R^!5Pt^)h&R^!5Pt^2ggBrago^"Jp^=&F^!Z<Durotar^'q8to Durota^"Zo^0"YZeptoUC1^#"9Durotar,50.8,13.8,40 >>Go u^!:} Zeppelin Tower^#"3Tirisfal Glades >>Take^!#&Zeppeli^!'dTirisfal Gla^!QK^'*:irisfal Glade^"ah^(GD
#optional
.a^#&l1505 >>^%&mVeteran Uzze^!mB^%T71505^-GI
#optional
.a^#&l149^!o}^#&lPath of Defense^)T;1498^-GI^%%Firisfal Glades,61.85,52.5^`(pAusti^"/5rainer^#D6in^"[gclass spel^(`*1818 >> ^%;lpeak ^!"<Dilling^)L%ustil de Mon^0mA1498^-GI^7#l71,52.0^`+,^'c>Rene^!7G^#cu ^5cmBrill^0cGRenee^,2p2119^-!1^4#l58.19^"b=^`W&^%!j^(.+^%"*^%-u^3!w^'"19^("&Ulag^"g{leav^(!dDeathguard^)!l^B!F^4#l59.16,48.5^!Dhc#wClick o^"pIskull o^"pIg^!ca. ^!fp^!cvsummon^"pQeUlag.^#pQKill h^"~/^&p%1819,1
.mob^0"O^(+,8$"O%f^!"\^%#+^/"N^&"h2^!P7^/(|Cole^)kP^:"5C^%p#18^0%f^#.Y^#!ZClassQ^8'{2^!mL^`[t^##2^*%)^!#J^0*&^-#2^##2 Farthing^+&_2^=>@PorttoSilvermoo^&7B^00Z0,6^"|N^!WY^!3fUndercity >> E^!ViUndercity^(3'Undercity^<5QPorttoSilvermoo^%7BUndercity,62.0,11.3,^!*,^'4%stairs here^54gPorttoSilvermoo^%7BUndercity,54.9,11.3^#3hSilvermoon City >>Us^"3H|c#pOrb of Trans^%+l^(8@Paladi^%7BSilvermoon City,91.19,36.94,-^%4D^1!F4,38.10,-^`WZIthelis|r o^!-7fOssel^#'t^&5H^65>^%2)theli^'B@Ossela^%_J^&7V^#"w^&[!]=])
TS.Guide:Add([=[

#tbc
#version 7
#group TBC Guide (H)
<< Horde
#name 10-13 Mulgore
#version 7
#subgroup Horde 1-30
#defaultfor Tauren Shaman
#next 13-18 The Barrens
]=], [=[
step
#xprate <1.5
.goto Thunder Bluff,60.0,51.7
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |c#fCairne|r
.accept 776 >>Accept Rites of the Earthmother
.isQuestTurnedIn 775
step
#xprate <1.5
.goto Thunder Bluff,37.8,59.4
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |c#fEyahn|r
.accept 744 >>Accept Preparation for Ceremony
.target Eyahn Eagletalon
step
#xprate <1.5
#sticky
#completewith ThunderBluff
>>Keep an eye out for |c#eGhost Howl|r. Loot him for his |T134358:0|t[|c#lDemon Scarred Cloak|r]. Use it to start^!&Mquest
.collect 4854,1,770^(&o0^'#VThe ^0!H
.use 4854
.unitscan ^'!~^1"vloop^#%qMulgore,31.7,28.2,0^#%qMulgore,30.2,19.5,0^#%qMulgore,31.7,28.2,40,0^#%qMulgore,30.2,19.5,40,0
>>Kill^!"&Windfury Sorceresses^&!sthe^"!gthei^!"'lAzure Feathers|r
>>Kill^!"&Windfury Matriarchs^&!sthe^"!gthei^!"'lBronze Feathers|r
.^%"V 744,1
.mob +Windfury Sorceress
.^%"V 744,2
.mob +Windfury Matriarch^1"v^*"VArrachea^)#:Flatland Prowl^!"J^7"uClaw^+"H861^%"7Flatland Prowl^",8On^!,2 861^!!J << Tauren Shaman^1+y^%%E42.5,13.8^"'&5416 >>|c#wUse the|r^!(T5139^!(JWildmane Cleansing Totem] |c#wa^"'wWell^+"G60,1^2&babel^&!*^2&L52.6,12^0&052.6,12.2,9^/%O48.6,16.1,9^/%O51.8,33.8,9^/%O56.2,32.9,9^,%2Arra'Chea|r (Big black kodo). ^!#7and l^.(fc#lHorn^!*@|c#wHe patrols clockwise around northern^%"&^+%)76,1^(,}^!!\^!#P^C,e43.78,10.96^/"l3.78,10.96^1"139.62,13.35^1"137.12,16.84^2"o4.57,17.3^#!p^."i70,20.85^.!o$"4'u^9(Inext
.zone^+1h >> Travel bac^!0s^*1g^D2%^s:%turnin^#9%Turn in^88t^#6J^"95 Bloodhoo^E!I^q7vturnin^#6wTurn in^f6i^1!561.3,80.9^_7lMelor|r
.turnin 861 >>Turn in^!3bHunter's Way^&3y86^(3lSergra Darkthorn^&#>^!!i Stone^!&8^%>QC^()~^1)Foptional$"+"n^1!5Sergra Darkthorn^&#>^!!i Stone^!&8^.>Q^A)IWildManeTurnIn
.sub^!(|222 >>^#(dto^'&> Village^6#%^&+%6.75,60.2^`%`Sk^".5^''#0^,!S^29V^#%B^!!Z Whitecloud^)/V770^,8|^:"j8.53,60.40^`&Zu^"7C^%!O^!%d^%!B^/7n^'%Dull^%&u^!%H^%8{^@8j8.3^!+e15^_"?Narm^!!Train 547^#.hin your class spells^&%DNarm Skychaser
.xp <12^#71 << Druid^:"j8.4^!+e6^`"@Gennia^'#/893^!3&^<"zGennia Runetotem^0"GWarrior^:"/9.52,60.58^_!cKrang^'#/7384^A#!Krang^)+B^."E^".O^:"/7.81,55.6^`,iYaw^'#/14281^A#!Yaw Sharpmane^0"G^".O^:"/5.50,58.4^P9v|c#b^#"O|^!<6fKennah^%@7bBuy^#D(2384^!CzHeavy Shots^!CYbfrom him|r^(!H^&L02519,1000,764,1^(!H^&%*ennah Hawkseye
.itemcount 764,<80^"-Z^53;^#B~^,0S^C?255.14,60.6^/J651.50,59.23,5^0AL3.00^"/J,5^0AL5.14,60.65,5^0AL7.47,61.26,5^0AL9.65,62.40,5^!=4line^)Ad50,59.23,^*"S^)"2^)!n^'!K^`2sori^2F.along^!>Zeastern road^)Uy6^(UjThe Venture Co.^'Qn65^(7[upervisor Fizsprocket^(E=Morin Cloudstalker^>6mFizsprocket^,!_61.51,47.29,2^!1|^&6)The Venture Co. Min^15k^0A.^(BbVenture Co. Work^!BE^!FK|c#eVenture Co. Superviso^-Md6^'MOVenture Co.^#!t^,!C^%Sv^(!,^(!Q^2[}oftcore^%*m^8#F4.95,43.33
>>Run into^!&:mine^!!ihu^"&;right/east side^#LG|c#e^3%C^3Zz^!G|ipboar^!&*^(!A5^%!5^4%C^0"Thardcore^%*m^8#F4.95,43.33
>>Run into^!&:mine^!!ihu^"&;right/east side^#LG|c#e^3%C^3Zz^!G|ipboard^&&TBe very careful! It is easy too overpull in this^'"kescape is difficult^c%?^00H61.35,47.5^/0+61.35,47.55,2^/0+60.10^!6+4,2^00+9.50,48.21,2^00+9.68,48.85,2^/0+60.14,49.14,2^/0+62.01^!Nt4,2^/0+61.89^!6+4,25^+Nd$"k),$#m&o.xp 11+7150 >> Grind to 7150+/8700xp^1!5$&76C^&Km^)WG^.9`^&Km5^(Kc^v97^"\e^%P!378^(\Ito Camp^!M/ajo^8Vee Barrens,44.45^eJPOmus^!GLfly Crossroads >>Fly^%7dCrossroad^'BNOmusa^*K5.cooldown item,6948,<0,1^&P#skip 38^,?">1.49^2\u^0S[47.00,49.82^_";Ta^!S,^5#e^0#ETal^"dw^!"W^(%l^4"~^5"c^*"9Hides^%W?hs >> Hearth^1#M^0"|>0^"n56948
.bindloc^"`J38^8"f^"8JHides^%W?^.%q51^!.c9.0^`%SJaha^)UN63^*(.Return to Jaha^'Y?Jahan^!EUwing^""N^/%s^"*430.8^`cjThork^)as71^'EbDisrup^"tMAttacks^&En5041^*Ebplies^%l<^2'fhork^8"+62,30.9^`/[Darsok^).pis ^#tNtop^%hftowe^+at7^'EbHarpy Raider^''ZDarsok Swiftdagg^2-)^0"%2.23,31.0^`/[^"aW^*df^)Z&^/aW^%an^!fi^#E_Plainstrider Menace^'c{^.![^)qN^#+0$"+#&^D!H^'c{^-![^7&Y93,30.3^`.eGazro^!YK^&#{9^'!>Raptor Thieve^([:azro^")%^)a:^0/:use 4926 >>^"C"|c#pChen's Empty Keg|r ^!SDthe g^"viand star^"%8quest^#%FIf it's not up you'll get it lat^"*|^%Z)4926,1,819^'#<19 >> ^##-^-"'^-"d^0%H5.86,19.9^`0LKran^"3y^#(n29^!a9^%(aCall of Fire^&#<152^(&.Call of Fir^'%lKranal Fiss^A"d^!%GDurotar,36.74,57^"|6^&<dDurotar,36.63,58.15,8^&<dDurotar,36.63,58.15,8^&<dDurotar,36.77,58.98,8^&<dDurotar,36.85,58.32,8^&<dDurotar,37^!;y8.13,8^&<dDurotar^!t_6,58.18,8^/!?8.0^!A_79^1!A8.93,57.54^1!A9.19,57.90^1!A9.1^!!*56,1^!Du^%>2h^!@Lh up^"Oaountai^!56^!3jelf^)NL^#N; to^!(0f^#%.^!O`ountain,^!(Hpath is^"NAnarrow. You could die if you fa^!m|^-#i^"6uCallofFire2^-!=8.52^!",3^`4Ielf^(%p^#%=^=%\^(YI^2%/Telf Joolam^.hb^/&|61.4,21.1^_#5Uzze^!9c^&"F0^)EQVeteran Uzzek^'"#498^(2#ath of Defens^'![Uzze^"8K^*n\^(JC^(&q34,28.^(KH^)&q1,30.76,4^0*)9.34,28.25,4^0*)9.11,26.46,4^0*)9.39,25.05,4^/*)40.00,24.06,4^/*)42.51,24.29,40^+OvLightning^"<p^&Utthe^"Uhthei^!hteScale^+O/1498^%N{Lightning^!<p^@!D^{(1^"&f^%'*^.&V^&)202^)h'un'grim^!(qgaz^-&G]=])
