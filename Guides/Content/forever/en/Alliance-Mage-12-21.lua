-- Tempo Suite · guía de subida de nivel. Licencia: Guides/Content/LICENSE.txt
local _, TS = ...
if TS.Guide.lang == "es" then return end
local faction = UnitFactionGroup("player")
if faction == "Horde" then return end
TS.Guide:Add([=[

#forever
#disabledungeons
<< Alliance Mage
#name 12-18 Darkshore Mage AoE
#version 1
#group Alliance Mage
#defaultfor none Alliance Mage
#next 18-21 Redridge Mage AoE
]=], [=[
step
#completewith next
.goto 1439/1,533.23,6399.77
.vendor >> You can purchase extremely cheap level 5 food from Laird (fish vendor)
step
>>Go upstairs to the top floor
.goto 1439/1,519.48,6405.89
.target Wizbang Cranktoggle
>>Talk to |c#fWizbang Cranktoggle|r
.accept 983 >>Accept Buzzbox 827
step
>>Jump down to the 1st floor
.goto 1439/1,515.55,6406.32
.home >> Set your Hearthstone to Auberdine
step
.goto 1439/1,497.21,6427.72
.target Barithras Moonshade
>>Talk to |c#fBarithras Moonshade|r
.accept 947 >>A^"!.Cave Mushrooms^1";73.63,6439.07^&!vSentinel Glynda Nal'Shea^,!VSentinel Glynda Nal'Shea^(!34811^'#fThe Red Crystal^0";397.65,6437.76^&!vTharnariun Treetender^,!VTharnariun Treetender^(!32118^'#fPlagued Lands^0";362.93,6434.27^&!vTerenthis^,!VTerenthis^*#u4^'#fHow Big a Threat?^0";543.06,6342.57^&!vGwennyth Bly'Leggon^.!YGwennyth Bly'Leg^!!E^("Q352^("DWashed Ashor^1)2561.40,6343.01
.fp^'); >> Get^!*/^&): flight path^""(^+-cBear
>> Kill Crawlers along^!*/coast
.^%-b 983,1^1"(58.78,6111.57
>> Loot^!*/sea creature
.^%-b 3524,1^""(#sticky^1-d>> Find a Rabid Thistle Bear. Aggro one and use^(%N's Hope in^")Obags (purple orb)
.^%-b^!#e,1^1#E86.51,5988.430
>> Head towards^!*/vicinity furbolg camp
.^%-b 984,1^""(#label^&&;^}#D^*-M21.88,5804.16^A"C543.71,5962.67,150,0^,%Y77.12,6393.66^U&6^3#fReadAndy
>> Save Strider Meat x5 for later
.collect 5469,5,217^3"5540.44,6313.31
.turnin^#0WTurn in^*0I^%'n100^(,4^%0H41^2%a^+(i^D(9^#"V^#-i^%"H^+-Y^;.\^&2B68^(")^>-Y35.8^!5f9.38,40,0
>>Ru^&60Docks^+!i600.70,6425.100^&._Cerellean Whiteclaw^,!ICerellean Whiteclaw^)/N6^(6WFor Love Etern^%1|^3#~Thundr^!/l^"%Vdark^!-O threshers in^%+6^(%71001^&%)^<9_734.32,6479.68,60 >> Run up^%6/dock^!(_n jump in^!%Awater a^"+7intersection^0!n854.8^!)c0.26
>>Click o^&"u turtle head under^!!M^("k468^&"[^*!.^.(W^!#3T^&#"en route bac^!%H^A'[^K(G^#'- ^3'm^/!3^,7d^D73^#'}^#6` ^%'m^+6N^;7Q^'6h38 >> ^%9oleansing of^!!EInfected^0!4^,6.^85h^&)U4 ^(#!^/;+^/;p^';@5^("6^/;+^&-+76^!%:^&>(^"*3 Windweaver^%B5^"**^#4A^,,'332.80,5883.2^,1n338.70,5985.81,0^*1,5,1^*1,5,2^<!m71^B!H5^(-f^/;+^/;p^';@6^'*oA Lost Master^(D(U^#Cy^-5%4^"A[31.65^/?+Elissa Starbreez^-%q^&>SElissa Starbreez^*Ep65^+D#Tower of Althalaxx^1EE45.46,6536^!>v^%,*orbold Steelhand^-+iorbold Steelhand^*A<2^(&iDeep Ocean, Vast Sea^*9{^&0.^,Fq2.62,6580.99^.*O^.&Z^)+A^#&l^%#;^1&\^')[^/&Z^(&v2^*&ie Cliffspring Riv^()>95^(?PBashal'Aran^'"k5^(BHTools^%(wHighbor^%F{^#9t^&,L^&0E>> Swim^-75, killing^(!K^35O^,0h1.75,7052.59^"81^+%T37.60,7076.1^!C'Enter^&Moship by^!!+hole^%3Khull,^"4Hgo^%4V^!23^#!klowe^%Mi^%!lshi^+@)2^&5Arequires^(!K^+)*02.02,7124.2^"81^+)*45.90,7134.68
>> Enter^!!+2nd ship by^!!+hole^%3Khull,^"4Hgo^%4V^!23^#!klowe^%Mi^%!lshi^+@)2^2+*193.29,7082^"LO^"#l^#:o^&#_^):a^(:y^)"s^%:a323^2"/4.60,6959.14^()|23^)!4eached Sea C^%Hk^*".48/1,48.92,6748.85^,+4Asterion^)0B^!)?^'!V^))2^#*9Asterio^)))^)3.^))3^*".48/1,-33.31,6660.^"FP^!24Grellkins.^&H|m^!B&their Earring^)'f955^-'S48/1,48.92,6748.85^,+4Asterion^)0B5^!3.^&!U^))2^#*9Asterio^)))6^)!4^()2^*".48/1,-60.33,6653.4^!FO^!24satyrs.^/#d Seal^*#C6^g#5^!!m^L"A7^9!l^?HS^!!-any type of^"Yetalker^3#efa^+#F100^'+B^=HQ^!!-^/KEs you see. Have at least 50% mana^!K(nuke^"#_bef^"A\ey give you^!KFes (debuff^+L~3^3GV-383.77,7222.89
>>Use^!)>Empty Samp^"3_ub^+P`^)Dl76^E#P+^!N&^!'cmall Egg^""jl^!#|o^#f)^!PYcooking more^"Mi.^"N'ALL^"/H^!W*feat^!D)you get^(Mm^0!Y144.04,6209.82
^*FF^,_T^%F&mountain^)#c481^'G*^"48^&#1^10w5726.433^/:NTysha^!%.bl^/aw^&9yTysha^!%.bl^,aP5^(HGThe Fall^!98meth^1%o^"48anaya^,-`71.67,5693.25^!Iq^"%?Anaya Dawnrunn^!&@he patrols around^"%#iddl^!++^(!p^(-O63,1
.unitscan ANAYA DAWNRUNNER^*#`ghost^':"^+!G47.44,5630.37^"Ok^"!'ghost^.-mrelic^+03^.(U^!-2147.82,5576.23
>> ^*K1tablet^%5iground^*-P3^-4q^!-2166.22,5634.1^!%E^*K1green torch^%Kmgazebo^*-P7^2-B105.84,5771.35
>> ^*K1tablet^%5iground^*-P^'UJhidewindow^(7)ghost^#cg^'!7^0(I^~*5^&2Z^!9)^'B7^7(w^,?+8.30,5677.53
>>Finish^&?U^1/qand getting^*[s^/.b^9[T>>^&dWSea T^!Pw^,PG09.00,5620^!jw^'932^(@{^(8yT^!Pw^"!'>>^&dWSea T^!Pw^,PG82.36,5242.1^'ZS472^(@V^88zhs ^"b.rth^=uM^)U*33^NTy^!SV^%&?^7SH^FT&9^).z^,fV^:Jq5.58^_JL^&Mp2^(Mf^2IP^(z?Buy some Mild Spices^"yb^%J"unti^!2I have enough to^!2C al^#2Iegg^3sn2.97,6557^"8pMake sur^"4mhave 10 point^![/^%2Bor^!1ncant ^"&#/^##Mthe quest^'>'lanndarian Nightsong^->glanndarian Nightsong^*vz7^((MEasy^&*}Living^(&{7^)&mEasy^&*}Living^1"!91^"!g82.30^/'E^9NK^"LG^&,9^3L9^(N7^)#D^4M/^CMe^,4tBlackwood Corrup^3Z,489.35,65^#|n^%>%rchaeologist Holle^-,yArchaeologist Holle^)5&72^*+qe Absent Minded Prospecto^1=O471.66,6439.9^-Dd^&2cGlynda Nal'Shea^)U681^,U(^*<y^/38Glynda Nal'Shea^&!*481^)K[As W^!gVCascade^2(|67.08^%k[^"t'll^(?lW^!gV^!?U^#5Qmoonwel^)E94812,1^"t'll^(?lBowl^%5Smoonwel^!E9^"0Q12347,1,47^!8s^Bhb529.30,6415.93^-)}^">C15 drink^")YTald^%1u^!ZZ^%eT^%gv^+5/600^!Jn424^!!}^apv^%+*^!)[^&&L^3oz^.y#77,6371.39^'10ubber Blump^-0qubber Blump^((,1^+hLFruit^%*k^&_5^9l2^nkE^"5U^&J6^/5F^'*V^!Pq^&J6^14=^'*V^!4J^&J6^04= << Gnom^11S-157.79,6206.77^!Cj^*@cred c^&,3^&,S^!+Y^%!l^/+K^(+f^)Wi^!>&ragments Withi^3FD^(NbsF^nNy^'Df^(Nb;^(Nb Runt^2-H.88^"Pd6^'#i^&On^@PY7^)!o^5S,^#L#76.56,6805.87
>>Equip^"4~new w^"6m^&;&^'/BGrain^"KYe^"(Othe Barre^%[;run south-^!M,toward Den Mother (don't f^!On^"/wbs^!SH^'/f^&Q2^+"b503.63,6732.95,4^"Km^!&:^'!4. Be careful as her cubs can knock^!:#down^!%n2 seconds
>>Grind to 16^!C%try again if you're struggl^!8F^*"a430.27,6662^!n/^)Be9^0B=^'!}Nut^4!l^,"c451.23,6870.06^+/j^&/Q^2"+^"+B^3!k. A mob w^!YYpaw^!"zfron^!+>you,^!C%in betw^!GZ^!cEt^&6i^!b|-^!:#may^":Ato run^,"c520.01,6873.99^+#5^&U>^'YhFilled^(DQ^!5z^%YFinventory nea^"a9campfire.^!I-^""=turn^!A"nearby^&yK friendly.^%',^!13atyr that^""8^!@-^)!ucamp^"H}^%(I^*Q;fire.^!t<t at max range^"&i^!&[be difficult^'+t basket that drops^+LJ after^&I;him^-#S89.22,6879^!*W^)Y8^F5K-659.52,6901.50,3^!boHea^!&1^!mA^![2bo^#WZwaterfal^12Q-704^!0q809.8^!-|Stay^%-pupper par^&76cave. I^!(`res no Death Cap^%;send^%(btop side^#.Idrop^",I^#Ny on^#)Tbelow
>>^!2qfirst blue on^(<Puth^%(b^!!zshould've re^!&.ed^%oNtim^!F>'ve^!`Ae^"%WDeath Ca^*n[47^+~O47^2nJ-658.87,7246.47^,0@Balthule Shadowstrik^*P=^!{"^)>@^0zn^%0PBalthule Shadowstrike^({-^(|o^9zs^%-)ark Strand Fanatic^.VTParch^!2h^-"M84.41,7161^!Fd^(`m^.ly^f%!6^k#37^C"?^'YV^+8?^,.737.04,7540.35^)SF7^?TB^3fz^";Ks^&82Reef Crawlers^/{B^"3ygo ou^%/#r way^"M%^#%<this^"KU - Dont^!*D^!3h 4^"@Ws or^"f!^!(o^)7N^6h/423.72,727^!%!^!g\^,!917.83,7262.19^){|^*?C^){:^({Q^*z[^#{9525^%#Doftcore^%>C^'#(Le^!,4om^!={the^%2Ymurlocs alive,^%7jgonna di^!4<^!(J^"0Eyou^#Qf^(",^1<h7433.800^)#q^*wt^5#Vhardcore^%>C^%#(^0<g7433.800^)#q^*wt^6#Voftcore
.deathskip >> Die^!,}^#,&^!?:^8YW^/OL^1;/^9Tm^IV9^#TE^*P6^CT3^,a8^;`)^Na)9^*,e^@_J^+Q%^>Oz^QPs^)G2^7De^,!U7.21,6427.72^.-<rithra^#+?h^,f44^!yH^&`Kave Mushrooms^(,@^.!i^'2!4^)O;Onu^1N|03.10,6401.96^.Klwanted poster outsid^":dinn^()k40^()\WANTED: Murkdeep!^#"@isQuestC^).J^qP>^%-M^+fQ^3O/^#*:end^(1Hbow^'BF^!Qk543.42^#Na^'ZY^hNL^*!G^=M&^!)_^8MZ^0A_^%&7^*P-^)N~Si^#h6find^!.{Matriarchs^(Ilcomfor^!uE^.:Pelts. They share^%D&^!6,Grizzle^,q".^)9u86^5O: Sire^*O!Matriarch^1A`^%&7^,)=13.37,4818.17^(y\Grizzle^,q"^-:PScalp^,OJ^&Ac^*%m89.14,5002.00^,"IOnu^*(W^!'b^%!<Onu^&"kOnu^('m4^,PsMaster's Glaiv^%/@^<AV79.97,4986.72^6bq^!Fm^#bOiyani^!!G << Human^)M~remain^,6<585.63,5237.37^*5}^BuB^%WN^2%2549.61,4990.6^#|h^%K0^"84^!Iz, stay away^'MWbonfire ^#mfcent^!22 Onc^"'Nclear everything, m^!Fv^#G'en^!,}^%DGmp to summon^*'yI^&'3lucky,^&%4 m^!Qzalready be up about 30 yards of^"*eshor^%7q^"L_(if^!8Hone died on him before)^)&24740^'Ko^"#ecrab^.Ak^!*2Fine Crab Chunk^**(^(@H^='*799.82,4808.12^(&S30^A&E^/'*^-Wothe Oracles do 90 damage lightning bolts^"Sycan hea^!N@w^#SBfull wh^"Owy'r^!JO<55% hp^!,[ t^!., head here has LoS
>>Always l^!>Dyourself an escape route. Tidehun^"(Karen't so bad, but be awar^%><ir low-damage poison ability
>>Tr^!A=sav^!#\r heal potions^!*2later, especially^":7big on^-<5865.32,4678.43^*&`1^?H_>>^(#Wshell^%8~island^&#B^*!.896.76,45^!;*^)&_2^?H_^#&*i^!V9its neck, b^'%p^#*&2^"Fkhidden^&Oter^!bY(you^#P, only nee^!Su^!Fo3^"Fkto^!O`^"CBone)^+!/892.83,4517.3^),J3^(v@^7&D^*!.602.0^!pt8.8^'dE^'tA Remtravel^,/D^'tA Remtravel^(/2^"td^*?'^HtO^,"e>>^!`~^"M5is VERY hard. Do it^"8Qan^"h.player^#98 can.^#ZAr^#YZscort^%IQ^c"Q^%|#31,^!zL^F{s>>Escor^6"LLet^'!z aggro^(0\ (as^"%#^%%2hit^!.`^#klm to aggro him)^#Y?bl^!h>^"gv^"8Qfireballs
>>^&!y is re^!(Vsquishy, so^!f+to take aggro^!/3of^!.`^&13^"h.mobs
>>W^!++roggs^"8Z, polymorph^!%Pone ^!'7n't attack^!6I^!"{nuk^"Dk^"!fone^"1#it^!-%^##>. P^*!A^!/:^"`b^)f1^&g+end AFTER it shoots a^&"b^%`Pp^'%F>>^"5j can't do^)T2^!`b-time, just ^!M0it - i^''Vskill-intensiv^"M&also very^!5a-based^)4G^!%m^1:A^#:G$#E?g^#ZwPlainstriders. Make su^##6^!n@at l^!u11^"7M fea^!'c^&4Z^(mt705^&ai^=@6$"!Bm^4\?herylune
>>Keep^!6(ye^![Ifor^!+VPowers Below. It's a low^!g+rate, free^%,b^%mq5352,1,968^(`&^)KdThe Powers B^!fi^)>"^##Y^+B|33.02,4529.09
>> E^!<1^0@O^"7<^!<P^!*F^(kUaltar^,<p^)e<4^.%M^#\3^%%.E^-&Z0.09,4519.4^'OG^)%/^+Vt^#%-^(1i94^)[V^&%/'s E^!;u^&@&Drop^"@scry^"=<wl^".a^,t+^*pJ^(G,^!FQ^)4@^-FA^'F_^!4E^)ehwi^"'ACamp^1T:16.64,4576.6^!""^*Q!boo^"P{op^%7Ppedestal^*=o^!,{^&%/ doesnt^!|2off^%2zstarted^!7o^"A6^(G,^.4ETwi^"'ACamp^'"~5^)PCRe^!sWto^'YA^-'a^(U)^('W>> Finis^"3%^*8P>> ^!4<you^"<dthe ^!5Wmob leading^%i5^!%T^!%", m^!4k^&ze^"(Sook^!zH^#"jmeat/eggs^#"*ill^&|-^"K<^!%icooking^"1:
>> You^"6.50 cooking^"1:^!*ea^(*6 in^!nTshir^)h>945^4'q^(./P^-[+3.28,4321.68,100^-gb389.79,4836.94,100^-gb71.46,4749.17,100^-gb389.79,4836.94^(,2$"L04^+NJgett^!&/uper un^!N<^"!=^#!Cand^&19s^!lZ^!Iz^!8G^)l,^f5S^83F^=3*^!',^#/;souther^%%nor^.!j^GUj22^"SQ815.55^)n8^*gq^/mT^1s/^,%/^+U<^)TW^:U.^")0^%)T^1)"^ESv7.16^-ZHfood/drink^)Z* if^!,?^%mN^&Hothe Kerloni^"Nj^&.3. If he's n^"%/re,^('5^0mK3.47,4996^)m.Kerlonian Ever^"hZ^+"1Kerlonian Ever^&iE^#/;532^(LKThe Sleeper Has Awaken^&mNisOn^!fj 5321^)Pusmall gray chest^!!= to Kerlonian^,*"3.47,4996^!m.^&#w5321,2^&ftOn^!fj 5321^'dq0/1,152.23,3260^"iiRun^"%F to Ashenvale. Bi^#5:Horn^!zFwake^!P/to^#M+ar^#P&use it on Kerl^"%S^!F4he^"5ts wal^!2)in plac^"3/falls asl^!`G^+"d^%*\^:"J28.01,3305.31^&&*Lila^!u,Moonri^/uBLila^!u,Moonri^+t}^#%8^)5L^8%&^*":89.71,3185.39^')5Delgr^"VQ Purifi^.s`Delgr^"VQ Purifi^*s8967^,pATow^"\hAlthalaxx^-v|^"!|u^"8troa^#+=. Head toward^"%+hrin^!U#Aessina^+"<394.43,2677.6^)t!erysi^-Jv^!4Esi^)T3^"?<^("y^2?+^'~{$"A"Esi^)T3^"?<^("y^2?+.hs >> Hear^#(i^8}<$"4s4^,f;3.06^"pG13^'#s^gp6^!a,^DoA^!bO^8v)^'!+^!a3^8v)^'!+^!\v^:!H^08=70.35,6439.0^'\1^5~{^,"'^A~{^"{:^%!H^E{,986^%Iwthe^"0Epar^&"y^&=}^!.K^!3"log^%Uz +3 stamina cloak. Aband^#B~^"=}^!.(you dont^#V-he cloak anymor^,H4362.93,6434.71^-&?erenthis^)&(86^(!KA Lost^#D-^',G^%!O^'G79^(dk^*!.^1&Q89^!&;506.3^'~LArchaeologist Holle^-(|Archaeologist Holle^)(S^"'u^Cc-^.#i73^1<b489^!&;506.3^'~LArchaeologist Holle^-(|Archaeologist Holle^)7H74^F`B^%#iTurnedIn 73^8Qa^'3.741^#-Gbac^!![the dock. Wai^"OZ^"Hpa^!68Darnassu^!eKarr^.N-555.50,6418.99,3^/H969.03,6579.24,40^.9-741
.zone Teldrassil^!&"a^#bA^.!J^.9-74^'8u38/1,965.80,8781.63,^!.< Go throug^"L.purple portal^.9-74^'8u57/1,2607.74,9642.04^,#WChief^,#oGreywhisk^*63^"#(^C%|^##vChief^,#oGreywhiske^)QJ^(l~^Hhy8/1,841.05,8641.122
.fp Teldrassil >> Ge^"<JTeldrassil F^"M9Path
.fly^'7( >> Fl^!iW^97'^!Ih6,6422.92,5^!'g^!'+Wetland^!76^.&tMenethi^#%\^1)5money <0.08^'!o7/0,-819.67,-3691.42,15^)'f7/0,-807.26,-3716.22,15^)'f7/0,-827.94,-3724.49,15^)'f7/0,-834.55,-3711.29--c:1437,10.760,56.7^!BM^#Ki^"PU8s, Check^!(NBronze Tube^"EGNeal Allen^!?Jbuy^!f.f it'^!z<re. Otherwis^0DM^%\m4371,1,17^&OB^&!n7/0,-782.03,-3793^!{9fly Ironforge >> Fl^!iWIronforg^"'K <<^!"4^9L155/0,-115^!'5-4816.32,0
+Perform a Logou^#l2by jump^!YD^&\No^">`the Gryphon's^!~}^#F&logg^#YD^%p@ack in^#!j^!'!Stormwind City^*&ptra^!pOStormwind City^1&OFlyAndy^'+>3/0,638.8^!#f1.95^-K\a^*"{^#[ihaven't^%u*i^!e)imited supply item^-"5 i^"6&npc^"[{'t^"#1it
.b^!"ytub^"'K << Human^%V+FlyAndy^&!e29/0,409.13,-9100.58^#'#Elwynn Forest^!&p^"oqto Elwyn^%!<^&"+Gnom^'3v^!!`62^!:M-8830.70^%,w^0%l^&!/^0%E << Gnome^-!z^"4[in^*%Hand g^#.)^*-s^*#v06.4,-8812.0^#,|^)#v490.12,-8835.76^!.=^/%l^%.*^,%lf^"-qpat^"Vt << Gnom^'3v^!#n493.08,-8867^!+92^(*k^!#n507.6,-8885.59,1^!j;^!fZdow^!S4^'N2ledge by run^!L,in^#4Nwhite wal^*d0. Run along it^%Df^!aqx^"AM^&%E^&feRun in^#4Nupstairs^&,Iold^!e9 In^'T\^"(S4.00,-9459.11^+0d^!'O14.84,-9477.86^+0d^!'O34.28,-9471.61
.traine^!*FTra^%Aaclass spell^%8;^)'W-1637.62,-^!6o89,12^!0b^!'8Redridge Mountain^!2[^"!d^"gCway ^!tgto Redridge Mountains. Sort^!g-^!A\keybinds en rout^"fy^"a;^)ty^!A\spells^(bF^!l&^&Qv
]=])
TS.Guide:Add([=[

#forever
#disabledungeons
<< Alliance Mage
#name 18-21 Redridge Mage AoE
#version 1
#group Alliance Mage
#defaultfor none Alliance Mage
#next 21-22 Duskwood Mage AoE
]=], [=[
step
#sticky
#completewith Gnolls
+start AoEing needed quest mobs in groups of 3+ that you see.
>>Keep this tutorial open in another tab for the Redridge AoE Section if needed:
step
>>Talk to Guard Parker. He patrols around the crossroads a little
.goto 1429/0,-1902.44,-9609.56
.target Guard Parker
>>Talk to |c#fGuard Parker|r
.accept 244 >>Accept Encroaching Gnolls
step
#sticky
#label Gnolls
.goto 1433/0,-2238.15,-9443.60
>>Talk to |c#fDeputy Feldon|r
.turnin 244 >>Turn in Encroaching Gnolls
.target Deputy^#!f^(#+6^'"|Assessing^!%=Threat^""\^.">4.89,-9435.060
.fp^'&5Mountains >> Get^+&9Mountains flight path^#"\requires^5"F98.28,-9283.90^&!0Marshal Marris^,!}Marshal Marris^)#-0^'"|Blackrock Menace^""\^-">68.54,-9279.27^&!0Foreman Oslow^,!}Foreman Oslow^(#-125^'"|The Lost Too^%"`^-">42.49,-9259.00^&!0Verner Osgood^,!}Verner Osgood^(#-118^+"CPrice of Shoe^#",>>Inside^"'Lown Hall^."&16.00,-9215.85^&!bBailiff Conach^.*DBailiff Conach^**)91^'"CSolomon's Law^3"+21.87,-9218^"(zGo inside^!&Vbuilding^(%Ugistrate Solomon^.%=gistrate Solom^"(Y^#!(1^)#pMessenger to Stormwind^2"+172.5^!!l61.02^'(*ockmaster Baren^-(vockmaster Bare^!(W^#!(127^'"CSelling Fis^#&3^,"%151.53,-9247.12^'!k8^(#8Wanted: Lieutenant Fangor^#*H^*'JInn^/!@8.91,-9235.9^'*#Darcy^-"1arcy^*!m9^(-W Free Lunc^5!F7.1^!+V23.96
.home >> Se^!2er Hearth to Lakeshir^4*H07.32,-9351.6^'0OShaw^-"2Shaw^)!n374^(&(Hilary's Neckl^&*J>>Look^!2.Hilary's Necklace underwater. It'^!2|a brown patch of dirt^/"m4.32,-9386.56,90,0^.!@47.41,-9308.08,90,0^-!@090.96,-9373.82^1!61986.76,-9324.30^2!6246.40^!#p9.92^2!6309.57,-9376.2^3!7397.70,-9363.97^#!6^%9P^!#7,1^#2(^*9Pnex^-""1906.66,-9478.500,0
+AoE^!'9g^!1s in^"7-amp^2/!^!6a^!0-609.83^<68^#4G^"&<^%4:^*&/^26L^&&D3^('pVisi^"2LHerbalis^@3821
.fly^')} >> Fly^0*"^#+A^)!:. Go to^!",weapon trainer^&!u53/0,612.99,-8796.14
.trainer >> Train 1h Swords and Dagger^&;Coftcor^'<i53/0,660.17,-8814.51,3^)&J53/0,638.26,-8342.31
+Go to^!",Au^"=hHouse. Buy a Bronze Tube if its affordable
>>If theres none here ^">"y're too expensive,^!>Ycan also potentially buy one from Billibub^%#|Dwarven District
>>If^!>Ycan't find one, ski^#>H^"!zbronzetub^#)k#hardcor^'<i53/0,660.17,-8814.51,3^)&J53/0,638.26,-8342.31
.vendor >> Check^>#'^!/Q^*%E^"%Kon^#%9's avail^!%*^."4^*!N520.77,-8954.16^-*<ener^"<icus Jonatha^)@;^"6(^%)k^45w^&)Sener^"<icus Jonatha^'?Q12^(0!^95w>>Run^!C?old^"1#^*B\87.73,-9456.79^-0Dmith Argu^!<a^%)z^!9`^%)k^09P^&0Qmith Argus^(9j^(2)Return to^#:;^%(%Run^!(2entinel Hi^)9#6/0,1045.12,-10508.8^'@DGryan Stoutmant^!+(^*&Pryan Stoutmantle^(606^,A)Defias Br^!J%hoo^##e^01\^#G+hs^'7(.hs^'7) >>^173^&'<up^11dhs^'7(^#G+WFFP^-!?37.4^!!+628.5^"D[Westfall^)DAWestfall^)D" << Gnome^".H^&D5^'.8^%D5^-CsWFFP^/3/3.1^!Aw59.4^-0=^.?{^&"i^)/o^.!o^3@B^'%42^'!{Underbelly Scale^())2^(MUA Baying of^*M>^'3zthe Ke^1CP0.56^#C874^BBS^&,'1^G+z^0Bh^&!643^'!+^**z^%#V$"(DZ^'3zthe top floor o^!0}^2?!45.45^!>c1.6^-"<Wiley^!#\^!HC^(!|^!'0^))W^0&}^%!LWi^*!k^(;2^((!^9,v^.Bh5.58^#BO5^'G-^"A@^,!~^"A@^(!\^#Au^%!J^4Af#era/som^,+SMurlocs
>>Gri^#Umfirst 3 items^!3K^&*(Goulash as^!5Ldo ^"Vu^!Wes. Also get enough Chunk^!WNBoar Meat to g^"C. to 50 cooking
>>Tr^!)vfocus heavily o^"3eGoretusks, don't re^!6,worry about spider meat yet
.collect 2296,5,92,1
.collect 1080,5,92,1
.collect 1081,5,92^3=WMurlocs
>>Kill Dragon Whelps. Loo^!0em^%_}ir s^#-w^&Cy12^&![>>^3C(area. Ref^"+4^!=doE video^'_\
>>Deadzon^"K-Po^!*Js dur^%Y8AoE pull so^#%4n't^!#Osho^.Fq211^")=793.71,5^1DE21.94,-9776.63,5^0DE513.8^"BJ4.61,5^1E611^")=793.71,5^1DE21.94,-9776.63,5^0DE513.8^"BJ4.61,5^+C~246^"!q^#Cv246,2^#!W^"1F^'!B^%C(m^"!A^%9yarea. You'll have to single ^#')^!Q3idecallers (^!6Nning bolt + hea^!S=wave)
>>Y^#BL^%!pShorestrik^!!&Charge)^!DlFlesheat^!!&25 damage instant lifesteal on attack chance). Creatively make^!&:s
>>Save 8 F^!`'or lat^(EL^#"k630.63,-9581.16^*'b7^*(n468,8,150^&(V^%,)>>^%6dCo^!@/^!*Tand^"(*^#'i^"B-^&e"is^#!W^"A_'re wait^!3On respawns, then go eas^&*Psome Axes then come back^!Bq^-"u895^"Pi697.86^6)&^/'\#^!,%phase 3-6
>>^&6dhelp$"Z#K^5-Por^-(V^1-saxes. Be careful a^!"H Outrunners Ne^"#W^"f0negades shield bash.^'0,avoid ki^"Z4^"f0negades du^!(;^"-dhigh level. Pull 3 max at a time.^%ly^!Hfis Very high risk, medium rewar^!,Z^&,!all^"(Pxes yet^"HE^!(>a better opportunit^"0'inish it^2%q3226.7^!*B89.5^2023210.46,-9637.19^1/h^,!0^2023210.46,-9637.19^&/@^"(d3014,8^(;h^)[*^%%g grey box^-&[472.1^!Y.66.72^*&:5^0*zF^"!Mof^";E^%5a snouts^2&b267.02,-9596.3^((i^)4}^3S_^(nT7^'fK^+mM^EnE6^)T\^7m)isQuestC^&/(^/0Q98.0^!>_^\k.^%"g^)P:^Opc12^=op^&DW^-@z^(o4^3p*^%@98^(M9The Everstill B^(H8^0G{3^!!g^"G`^Sn`^&DW2^("[^/F=^#5Devel^0"#^-ie^?i8^&DW7^("[^*h[^6iQ^&@95^)j@^!5%^&8o^'DZ^!!F^&JC^,!9$"%ot^%!)^7"+^1%V045.3^!kg45.8^-"YMartie Jainros^!QS^%!)^!cH^%"&^1c<^((Stie Jainrose^(F4^(HIDelive^!>[Daffodil^'L'3^)Kwn Unwel^!34Gue^%c+^#@JBellygrub. Kit^!_*^"30to^#ccAdams^&/Oway^%2>to^!j\^+1qshe tremors (^%9(80 aoe^#90),^!1Mc^!9Js (keep^!":slowed^!!,nova'd if possibl^!?iMake sure^%I:majority^%?&(51%+)
>>This^"I-^!5wERY hard^.ji10.7^!'888^!si^'l!4^40Z^!Z:^!+245.6^'sg^-#c^E%\^!"z^&/F^4"k^-&!31^"l5098.71,6^1BI13^!bH9149.82,6^0B%430^"l5030.51,6^1BI13^!bH9149.82,6^1n-31^"l5098.71,6^1BI13^!bH9149.82,6^0B%^2"\^#)T^"YU^->+Pike^"l{Rivet^)Ko89^*@s89,^+8#4^,@s4^&G:^/`q^#)Tthe nicely stacked group^!NmOrc^*L0^':s^%7Saxes^'inget unlucky after clea^&JSclose groups^);7n^"O5^);"^2D+375.1^!|&28.7^3H+401.83,-9180.95^2H*449^"6A16^!!k^-G`^/C;^>qk2639.97^#!?24,^"-w ^"bdwar^"C>^"TQ^%6!^'=b^!&/S^!TP^1S+^!TK^..c^"BLpoison^!K_do^"E8^"-/^+.cof Cha^!A"(rar^!.-s he has an 8 second-long stu^.[V813.20^![>0.04^8St^*=W^%BmOrc^"J,^&%F^,!M911.11,-9195.0^3"($"[:i^!{G279.2^'+i^+8)^C8z^!>-^)>f^O=z57^F=*^*1<^/gz^=hu6^'63How^!%A^#5-Hi^&gj^-9h58^"J~235^!2a^%9Darc^-a;Darc^)a&^"6c^%"C^26S^29m57.1^!8&23.8^*uVBuy^"H` 15 drink^,(+^-/663.61^!g52.080
>>Ex^#79Inn^!|.wes^!'dn^'d5building^&!bChef Breanna^,!H^)!<^)j_2 >> ^&v5^+e_^&#e92 >> ^'o*^+e_^N/*146^".M225.110
+Cook^!;2^#iuboa^#cbup until^(d\ skill^'1P^"`F^!0p^#e+meat, g^!e~^!,}boars en rout^!NgDark^"qg^0#5171^#\D895.21,9^!/<^!`yDuskwood >> Travel to Duskwood
]=])
