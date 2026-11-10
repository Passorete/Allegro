-- Tempo Suite · guía de subida de nivel. Licencia: Guides/Content/LICENSE.txt
local _, TS = ...
if TS.Guide.lang == "es" then return end
local faction = UnitFactionGroup("player")
if faction == "Horde" then return end
TS.Guide:Add([=[

#classic
#tbc
<< Alliance Mage
#name 12-18 Darkshore Mage AoE
#version 1
#group Alliance Mage
#defaultfor Alliance Mage
#next 18-21 Redridge Mage AoE
]=], [=[
step
#completewith next
.goto Darkshore,36.77,44.28
.vendor >> You can purchase extremely cheap level 5 food from Laird (fish vendor)
step
>>Go upstairs to the top floor
.goto Darkshore,36.98,44.14
.target Wizbang Cranktoggle
>>Talk to |c#fWizbang Cranktoggle|r
.accept 983 >>Accept Buzzbox 827
step
>>Jump down to the 1st floor
.goto Darkshore,37.04,44.13
.home >> Set your Hearthstone to Auberdine
step
.goto Darkshore,37.32,43.64
.target Barithras Moonshade
>>Talk to |c#fBarithras Moonshade|r
.accept 947 >>A^"!.Cave Mushrooms^6";68,43.38^&!vSentinel Glynda Nal'Shea^,!VSentinel Glynda Nal'Shea^(!34811^'#fThe Red Crystal^4";8.84,43.41^&!vTharnariun Treetender^,!VTharnariun Treetender^(!32118^'#fPlagued Lands^4";9.37,43.49^&!vTerenthis^,!VTerenthis^*#u4^'#fHow Big a Threat?^4";6.62,45.59^&!vGwennyth Bly'Leggon^.!YGwennyth Bly'Leg^!!E^("Q352^("DWashed A^!!t^6"(34^!!h8
.fp^'); >> Get^!*/^&): flight path^""(^+-cBear
>> Kill Crawlers along^!*/coast
.^%-b 983,1^6"(38,50.88
>> Loot^!*/sea creature
.^%-b 3524,1^""(#sticky^1-d>> Find a Rabid Thistle Bear. Aggro one and use^(%N's Hope in^")Obags (purple orb)
.^%-b^!#e,1^6#E01,53.70
>> Head towards^!*/vicinity furbolg camp
.^%-b 984,1^""(#label^&&:^}#C^/+m47,57.92^E"B6.61,54.29,150,0^1%W10,44.42^U&5^3#eReadAndy
>> Save Strider Meat x5 for later
.collect 5469,5,217^7"46.66,46.26
.turnin^#0VTurn in^*0H^%'m100^(,3^%0G41^7%`^&(c^D(8^#"V^#-h^%"H^+-W^;.[^&2A68^(")^C-W73,44.06,40,0
>>Ru^&6/Docks^/!i5.7^!1[70^&.\Cerellean Whiteclaw^,!ICerellean Whiteclaw^)/M6^(6VFor Love Etern^%1{^3#~Thundr^!/k^"%Vd^%!a threshers in^%+5^(%71001^&%)^@9\3.70,42.45,60 >> Run up^%6.dock^!(_n jump in^!%Awater a^"+6intersection^4!n1.8^!)d33
>>Click o^&"z turtle head under^!!Q^("o468^&"a^.!2^*(V^!#7T^&#'en route bac^!%L^A'`^K(J^#'0 ^3'p^3!7^(7b^D75^#("^#6b ^%'p^+6P^;7T^'6j38 >> ^%9qleansing of^!!IInfected^4!8^(6,^85j^&)Y4 >> ^%'p^/;4^/;{^';I5^("A^/;4^&-576^!%E^&>1^"*> Windweaver^%B>^"*5^#4K^0,19.83,56.11^1!t74^!4t6,0^*165,1^*165,2^=!z8^B!T5^(-p^/;4^/;{^';I6^'*|A Lost Master^(D1U^#D%^25.^!#l55^/?4Elissa Starbreez^-%~^&>_Elissa Starbreez^*@%65^+D/Tower of Althalaxx^6+&11,41.16^',9orbold Steelhand^-+worbold Steelhand^)!-82^(&wDeep Ocean, Vast Sea^*:*^&0;^1F~9,40.13^.*`^.&i^)+N^#&{^%#H^1&k^')j^/&i^(''2^*&we Cliffspring Riv^()K95^(?_Bashal'Aran^'!+5^(BTTools^%)(Highbor^%G)^#:#^&,[^&0S>> Swim^-7A, killing^(!U^35Z^0'F93,29.33^"89^0'F23,28.79
>> Enter^&Mwship by^!!4hole^%3Uhull,^"4Qgo^%4b^!2<^#!ulowe^%Mp^%!vshi^+@12^&5Jrequires^(!U^-%`40.30,27.69^"89^0)363,27.45
>> Enter^!!42nd ship by^!!4hole^%3Uhull,^"4Qgo^%4b^!2<^#!ulowe^%Mp^%!vshi^+@12^5+341.96,28^"LW^"#v^#:y^&#h^):i^(;#^)"}^%:i323^7"24,31.4^'@z4723^)!7eached Sea C^%Hm^("1Felwood,27.70,10.0^-+9Asterion^)0F^!)C^'!Z^))6^#*=Asterio^))-^)32^))7^("1Felwood,29.13,12.34^&2<Grellkins.^&H~m^!B)their Earring^)'j955^+'WFelwood,27.70,10.0^-+9Asterion^)0F5^!32^&!Y^))6^#*=Asterio^))-6^)!7^()6^("1Felwood,29.60,12.5^'C@satyrs.^&H~^&#a Seal^*#I6^f#;^!!u^L"H7^9!t^?HV^!!6any type of^"Ygtalker^'!+^)#afa^+#L100^'+F^=HU^!!6^/KHs you see. Have at least 50% mana^!K+nuke^"#ebef^"Abey give you^!KIes (debuff^+M"3^6GZ50.77,25.43
>>Use^!)AEmpty Samp^"-mub^+Jm^)D}76^E#i+^!N4^!'ymall Egg^"##l^!%4o^#f6^!!*cooking more^"My.^"N5ALL^"/W^!W7feat^!D8you get^(M}^3-s7^!9!8.63
^*FV^,_d^%F5mountain^)#z481^'G9^"4G^&#F^31*59.73^/:aTysha^!%Cbl^/b(^&:+Tysha^!%Cbl^,aa5^(HWThe Fall^!9Gmeth^1&)^"4Ganaya^/-n2.29,60.46^!J#^"%UAnaya Dawnrunner. She patrols around^"%Giddl^!+L^("9^(-t63,1
.unitscan ANAYA DAWNRUNNER^*%(ghost^':>^0!o66,61.9^"P*^"!Kghost^..2relic^+0P^,({^&-U5^!k50.6^!.A^*KLtablet^%6(g^!!&^*-u3^+50^&-U5.66,39.11
>> ^*KLgreen torch^%L-gazebo^*-u7^4-f6.71,35.5^!%l^*KLtablet^%6(g^!!&^*-u^'Uhhidewindow^(7Dghost^#d%^'7C^4!v^y#Z^&3s^!:8^'CG^7*4^1OQ3,60.82
>>Finish^&@h^11,and getting^*_&^//z^9\f>>^&ehSea T^!S+^1DA14,62.12^):D2^(B.^(:+T^!S+^%H+^&ehSea T^!S+^1QY02,70.79^):D^(Ai^8:,hs ^"c=rth^Aoi^&O@2^NO6^!Mt^%3d^7Mf^FUD9^)0D^,gw^=L47^_Kn^&O32^(!F^2Js^({_Buy some Mild Spices^"{"^%KAunti^!3s have enoug^!"Qcook al^#3segg^8u/^!J066
>>Make sur^"66have 10 point^!\M^%3kor^!38cant ^"#5/^#!Qthe quest^'9Qlanndarian Nightsong^-:6lanndarian Nightsong^*q?7^(#+Easy^&&VLiving^((L^!!@^%%s^0!4^6#P40^PP(^"Mh^&-k^3MW^(OU^)%w^4NL^CO'^,6>Blackwood Corrup^7[I7.44,41.8^'}5Archaeologist Holle^-.JArchaeologist Holle^)6L72^*'He Absent Minded Prospecto^48}37.71^!{g6^H{<^%OT^"zd^*3e^(><^/4g^,!B^'%981^)LwAs W^!htCascade^7*J78^"lu^"u@ll^(A2W^!ht^!@{^#7!moonwel^)FZ4812,^!7@Fill^(A2Bowl^%7"moonwel^!FZ^"2%12347,1,47^!::^Fi~6.83,43.91^-+K^"?h15 drink^"++Tald^%3D^![w^%fq^%i4^,6Y18.10,18.48^cl6^%&W^!%.^&3e^3k7^16;9,44.9^':_Gubber Blump^-28ubber Blump^()O1^+iaFruit^%,3^&`F^9mC^nlW^"6|^&KM^/6l^'+~^!S&^&KM^15c^'+~^!5p^&KM^05c << Gnom^42z47.32,48^#}.^*<0red c^&'a^&(%^!'*^%!?^/&{^('5^)S%^!9Oragments Withi^3Ai^(P(sF^nP=^'F/^(P(;^(P( Runt^4"w4.18,36.2^'&=^&Q4^@Q~7^)#C^3TJ^*MG66,34.98
>>Equip^"6Mnew w^"8>^&<S^'0tGrain^"M!e^"*%the Barre^%\Vrun south-^!NMtoward Den Mother (don't f^!K1^"+Dbs^!Mi^'+4^&LP^.MM2.60^!&H5,45^!E5^!E/Den Mother. Be careful as her cubs can knock^!5Ldown^!':2 seconds
>>Grind to 16^!DGtry again if you're struggl^!9l^-"!1.48^!gL6^+D.9^0Cc^'#GNut^4#8^/"#1.80,33.5^(C{1234^&0z^2#S^",k^3#7. A mob w^!Zqpaw^!%Cfron^!,gyou,^!DGin betw^!H}^!dVt^&81^!d/-^!!&may^";gto run^1"#85,3^!@g^*"9^&Oa^'T+Filled^(@!^!1F^%Shinventory nea^"ZVcampfire.^!DV w^!1Uurn^!<Knearby^&sf friendly.^%(P^!2Uatyr that^"#b^!AK^)#?camp^"J>^%)p^*SQ^"!IStart at max range^"(2^!(&be difficult^'-; basket that drops^+Mk after^&J[him^1"h38,33^!+~^)ZL^I6n54.98,32.79,3^!d#Hea^!'V^"!Qve abo^#Ypwaterfal^43w5^"O34.8^!m7Stay^%/8upper par^&2[cave. I^!#-res no Death Cap^%78end^%#/top side^#)sdrop^"'t^#J< on^#%#below
>>^!.;first blue^!!B^&=-uth^)"B should've re^!'Med^%pStim^!GU've^!aMe^"&{^&"'^)TO47^"Of^%TK47^5oN54.97,2^#"d^)1YBalthule Shadowstrik^*QT^!|(^)?Y^0{t^%1nBalthule Shadowstrike^(|2^(}u^9{y^%.Eark Strand Fanatic^.WfParch^!4(^1"~36,26^!B#^(Z#^,h*^+#j7,2^#"d^)1YBalthule Shadowstrik^*QT66^,CV^Z%A7^C#`^'Zh^+9U^."&3.11^!A"6^)TW7^?US^3h"^"<bs^&9GReef Crawlers^/|A^"51go ou^%0<r way^"N5^#"8this^"Lh - Dont^!+a^!5! 4^"Aks or^"g(^!*/^)8g^9i41.38,24.19,25^0y%51.29,24.53^)u~^*:`^)u<^(uT^*t_^#u;525^%9moftcore^%?U^'%DLe^!-Lom^!?/the^%3pmurlocs alive,^%8~gonna di^!5P^!)g^"1\you^#Ss^(#H^4={20.60^)&2^*yn^5%vhardcore^%?U^%%D^3=z20.60^)&2^*yn^6%voftcore
.deathskip >> Die^!.8^#->^!@K^<Zf^*PU^1<@^9O!^IPI^#NV^*KF^GNC^(bP^;aE^NbE9^*.5^C`j^(S?^>Q:^QS4^)HQ^7F+^.!2^"G<3.64^..krithra^#,nh^,gP4^!z[^&akave Mushrooms^(-orithra^#,nhad^(-N4^)J\Onu^4!87.23,44.2^/iuwanted poster outsid^"60in^'zi4740^("0WANTED: Murkdeep!^#"!isQuestC^)/y^qQ\^%.~^+gn^3PK^#+iend^(2ubow^%Cj^&T,9.10^!+A^(Q?^gOk^*"y^=NB^!+/^8Nz^0=%Murkde^!6;^'KF^)J=Si^#cMfind^!*GMatriarchs^(E.comfor^!o_^.5zelts. They share^%EJ^!"CGrizzle^,s>.^);B86^5P\^!!{^*PB^&!f^:"S^0.360,80.5^)ztGrizzle^,s>^-!BScalp^,Pn^&C-^.1\3.55,7^!Oo^+#~Onu^**-^!)5^%"pOnu^&%@Onu^()@4^,S7Master's Glaiv^2"T^2Bq43.69,76.64^6\%^!B+^#[biyani^!"S << Human^)I7remain^/1`35.97,70.9^*7;^BvK^%Y`^6&P6.52,76.55^".Y^%LB^"9O^!K/, stay away^'Nkbonfire ^#nocent^!3N Onc^"(pclear everything, m^!H.^#H;en^!.<^%E`mp to summon^*):I^&(Qlucky,^&&S m^!T+already be up about 30 yards of^",&^!!1^%H=^!Mo(if^!9gone died on him before)^)'P4740^'M&^"&(crab^.=1^!%ZFine Crab Chunk^*%N^(;m^A!N2.7^!&47^':W4730^A'f^/!Z^-Z"the Oracles do 90 damage lightning bolts^"U-can hea^!OSw^#TTfull wh^"Q-y'r^!Kh<55% hp^!-} t^!/J head here has LoS
>>Always l^!?cyourself an escape route. Tidehun^")laren't so bad, but be awar^%?Yir low-damage poison ability
>>Tr^!BWsav^!%}r heal potions^!"-later, especially^";Tbig on^0=P31^!!33.7^)~[31^A~KThe t^!/J shell^%4Fisland has LoS^/!F1.22,85.5^)J.32^A"&^!'Hi^!WNits neck, b^''5^#+F2^"H,hidden^&Q0er^!cl(you^#QD only nee^!U0^!H03^"H,to^!Pz^"Ddone)^/!31.28,87.39^)"3^(wM^7'h^.!25.72,83.6^'eV^'uN Remtravel^,0h^'uN Remtravel^(0S^"uq^*@F^Lu`5.72,83.6^!0i^'HAis VERY hard. Do it^"3ban^"c+player^#4E can.^#TEr^#S`scort^%JV^c#Z^%|s31,^!{?^F|e>>Escor^6#TLet^'## aggro^(1d (as^"&+^%&9hit^!/f^#lcm to aggro him)^#Z=bl^!i5^"hl^"!Pfireballs
>>^&#" is re^!)_squishy, so^!g"to take aggro^!09of^!/f^&29^"!Hmobs
>>W^!,1roggs^"9c, polymorph^!!'one ^!(>n't attack^!1Z^!Z;nuk^"?{^"!Hone^",3it^!(5hit him. Polymorph^"2Vag^%Yk^)a5^&b/end AFTER it shoots a^&#k^%aPp^'&O>>^"6s can't do^)U6^!!<-time, just ^!N6it - i^'(bskill-intensiv^"N,also very^!6i-based^)5O^!&w^1;I^#;O$#E@p^#[yPlainstriders. Make su^#@S^!iAat l^!o/1^"2\ fea^!!q^&/i^(hv705^&Zp^@A9^|Cn^4_>herylune
>>Keep^!7+ye^!\Hfor^!,[Powers Below. It's a low^!h&rate, free^%-f^%!65352,1,968^(a#^)LfThe Powers B^!gd^!!&^#>~^#%_^0D"30,87.12
>> E^!=4^0AS^"8?^!=T^!+J^(lLaltar^,=t^)f74^%!)^,{?TheryluneE^2D#5^!1D4^(QEerylun^-HP^&!9^(2q94^)\\^&!9's E^!<}^&A-Drop^"A{cry^">Cwl^"/i^,u'^*qF^(H3^!GZ^)5H^-GH^'Gf^!5M^)fjwi^"(ICamp^6Yd55,86.0^/S-boo^"S#op^%8Zpedestal^*>w^!.&^&!9 doesnt^!}*off^%4%started^!8y^"B=^(H3^.5MTwi^"(ICamp^'%)5^)QIRe^!tSto^'SQ^-!t^(O9^(!l>> Finis^".7^*3f>> ^!/Nyou^"7wthe ^!6cmob leading^%j9^!&`^!&,, m^!5u^&{b^")_ook^!{E^##tmeat/eggs^##3ill^&})^"LC^!&scooking^"2C
>> You^"7750 cooking^"2C^!+na^(+? in^#%Kir^)iB945^4(|^(/8P^2\28,91.87,100^0hg38.96,80.07,100^0hg43.82,82.08,100^0hg38.96,80.07^(-;$"L1=^+H[gett^!&>uper un^!NJ^"!K^#!Qand^&1Hs^!lh^!J+^!8W^)l8^f5e^83V^<38^!';^#/Jsouther^%&!or^.!z^KU{1.4^"3A6^)nD^*h"^/mc^1s8^/%>^)UH^)Th^:U<^")?^%)f^1)2^IT(3^-ZKfood/drink^)Z- if^!,D^%mQ^&Huthe Kerloni^"Nn^&.8. If he's n^"%4re,^('9^3#k4.40,76^)m1Kerlonian Ever^"h_^+"5Kerlonian Ever^&iH^#/@532^(LPThe Sleeper Has Awaken^&mQisOn^!fm 5321^)Pzsmall gray chest^!!A to Kerlonian^1pv40,76^!m1^&#}5321,2^&fwOn^!fm 5321^#!<Ashenvale^"|b,36.74
>>Run^"%K to Ashenvale. Bi^#5?Horn^!zEwake^!P3to^#M/ar^#P*use it on Kerlo^!%T^!F9he^"5zs wal^!2.in plac^"34falls asl^!`K^+"e^%*c^="K7.26,35.58^&&,Lila^!u/Moonri^/uELila^!u/Moonri^+u"^#%:^)5Q^8%(^/";19,38.70^&&,Delgr^"VV Purifi^.scDelgr^"VV Purifi^*s;967^,pDTow^"\lAlthalaxx^-v~^"!}u^"8zroa^#+B. Head toward^"%-hrin^!U(Aessina^/"=2.64,51.91^+:'si^-J|^!4Jsi^)T6^"??^("y^2?.^'~{$"A"Esi^)T6^"??^("y^2?..hs >> Hear^#(h^<}<$"0s1^0f=62,45^!~D^np@^!a.^DoD^!bQ^8v+^'!+^!a5^8v+^'!+^!\y^:!H^5|;73,43.3^',g^5~{^,"'^A~{^"{:^%!H^E{,986^%Izthe^"0Dpar^&"w^&>!^!.I^!3"log^%U| +3 stamina cloak. Aband^#C"^">!^!.&you dont^#V/he cloak anymor^0H69.37,43.48^-&>erenthis^)&'86^(!KA Lost^#D/^',F^%!O^'G99^(dm^*!.^6&Q44,41.8^'L)Archaeologist Holle^-(|Archaeologist Holle^)(S^"'u^Cc/^.#i73^4<d37.44,41.8^'L)Archaeologist Holle^-(|Archaeologist Holle^)7G74^F`D^%#iTurnedIn 73^8Qc^'3,741^#-Fbac^!![the dock. Wai^"O\^"Hsa^!67Darnassu^!eMarr^2N/6.4^!,384,3^2Gz3.17,40.17,40^.9/741
.zone Teldrassil^!&'a^#bG^.!N^.9/74^%8wTeldrassil,55.95,89.86,^!.@ Go throug^"L4purple portal^.9/74^%8w^&!F^!k&4,84.4^-~*Chief^,#tGreywhisk^*66^"#,^C&"^##{Chief^,#tGreywhiske^)QP^(m'^Ei!Teldrassil,58.40,94.02
.fp Teldrassil >> Ge^"<MTeldrassil F^"M?Path
.fly^'7' >> Fl^!iZ^=7&2.42,43.75,^!`|^"',Wetland^!75^.&tMenethi^#%[^1)5money <0.08^#!oWetlands,10.4,56.0,15^&'fWetlands,10.1,56.9,15^&'fWetlands,10.6,57.2,15^&'f1437,10.760,56.7^!BL^#Kj^"PW8s, Check^!(NBronze Tube^"EGNeal Allen^!?Hbuy^!f0f it'^!z=re. Otherwis^0DM^%\o4371,1,17^&OD^"!nWetlands,9.49,59^!o|fly Ironforge >> Fl^!iZIronforg^"2E <<^!DK^7F9Iro^"!Q,56.23,46.83,0
+Perform a Logou^#l1by jump^!YC^&\Mo^">Zthe Gryphon's^!~{^#E~logg^#YC^%p?ack in^#"6^!&|Stormwind City^*&mtra^!pNStormwind City^1&LFlyAndy^#!+StormwindClassic,55.21,7.04^-KYa^*#E^#[hhaven't^%u)i^!e(imited supply item^-"` i^"6"npc^"[z't^"#Zit
.b^!#Ctub^'!LHuman^%V*FlyAndy^#!+Elwynn Forest^!'25,50.16^#&~Elwynn Forest^!&m^"opto Elwynn Forest^&!KGnom^%-~Elwynn F^""'26.2^!Hb5^%,t^0&?^&!U^0%y^'!9^,"D^"4Win^*%|and g^#.&^*-o^4%H7.62,59.48^#,y^3%H66.27,62.13^!.:^/&?^%.'^,&?f^"-npat^"Vq^-!9^.%C66.05,65.64,12^&*y^.%C64.97,67.69,1^!j:^!fYdow^!S2^'N.ledge by run^!L'in^#4Kwhite wal^*d/. Run along it^%Db^!apx^"AI^&%C^&fdRun in^#4Kupstairs^&,}old^!e8 In^%TW^+'|42^!"n5.65^)0p^+'|43.81,66.46^)0p^+'|43.25,66.19
.traine^!*sTra^%A\class spell^%88^0(#91.42,73.59,12^!0n^!'_Redridge Mountain^!2W^"!l^"gBway ^!tfto Redridge Mountains. Sort^!g,^!AYkeybinds en rout^"fw^"a9^)tw^!AYspells^(bD^!l%^&Qp
]=])
TS.Guide:Add([=[

#classic
#tbc
<< Alliance Mage
#name 18-21 Redridge Mage AoE
#version 1
#group Alliance Mage
#defaultfor Alliance Mage
#next 21-22 Duskwood Mage AoE
]=], [=[
step
#sticky
#completewith Gnolls
+start AoEing needed quest mobs in groups of 3+ that you see.
>>Keep this tutorial open in another tab for the Redridge AoE Section if needed:
step
>>Talk to Guard Parker. He patrols around the crossroads a little
.goto Elwynn Forest,99.05,72.15
.target Guard Parker
>>Talk to |c#fGuard Parker|r
.accept 244 >>Accept Encroaching Gnolls
step
#sticky
#label Gnolls
.goto Redridge Mountains,30.74,59.99
>>Talk to |c#fDeputy Feldon|r
.turnin 244 >>Turn in Encroaching Gnolls
.target ^*!f^(#+6^'"|Assessing^!%>Threat^""\^9">59,59.40
.fp^0"9 >> Get^+&:^&"/ flight path^#"\requires^?"F3.51,48.96^&!*Marshal Marris^,!vMarshal Marris^)#-0^'"|Blackrock Menace^""\^7">2.14,48.64^&!*Foreman Oslow^,!vForeman Oslow^(#-125^'"|The Lost Too^%"`^9">94,47.24^&!*Verner Osgood^,!v^*!=^)"?18^+"1Price of Shoe^#!v>>Inside^"'Kown Hall^7!o29.72,44.2^'%IBailiff Conach^.*IBailiff Conach^**.91^'"1Solomon's Law^<!u29.99,44.45
>>Go inside^!&Obuilding^(%Hgistrate Solomon^,!0Magistrate Solom^"(W^&";^(#cMessenger to Stormwind^<!u27.72,47.38^'()ockmaster Baren^,!0Dockmaster Bare^!(V^&";7^'"1Selling Fis^#,)^7"I6.75,46.42^'!B8^("uWanted: Lieutenant Fangor^#*A^*'7Inn^:"J09,45.6^'0[Darcy^-!garcy^*!D9^(-\ Free Lunc^#,)^9"I01,44.82
.home >> Se^!2pr Hearth to Lakeshir^=*A29.32,53^))uShaw^-!hShaw^)!E374^(%jHilary's Neckl^&*C>>Look^!29Hilary's Necklace underwater. It'^!3*a brown patch of dirt^:"J80,56.05,90,0^:'y56,50.63,90,0^8!>3.96,55.17,90,0^7!>19.16,51.75,90,0^8.l1.12,54.21,90,0^8.l4.03,55.34,90,0^8.l8.09,54.49,90,0
.^%9a^!"T,1^#2)^*9anex^8!?15.47,62.40,0
+AoE^!&kg^!1t in^"7:amp^=.s15.28,71.47^<6D^#4M^"%h^%4@^*%Y^26Z^&%p3^(-9Visi^"8CHerbalis^G941
.fly^'/P >> Fly^0/T^#0v^)/S. Go to^!"bweapon trainer^#"O^&/OClassic,57.13,57.71
.trainer >> Train 1h Swords and Dagger^&;Moftcor^%<u^&/OClassic^!*#2,59.76,3^'%@^&/OClassic,55.25,7.08
+Go to^!"bAu^"=tHouse. Buy a Bronze Tube if its affordable
>>If theres none here ^">.y're too expensive,^!>fcan also potentially buy one from Billibub^%"eDwarven District
>>If^!>fcan't find one, ski^#DJ^"'Pb^!"ktub^#.~#hard^p%).vendo^!%UCheck^>!L^!.o^*"n^""uon^#"b's avail^!"O.b^!"ktub^*0@^.#M63.99,75.34^-(~ener^"<bcus Jonatha^)@?^"5d^%(L^45T^&(7ener^"<bcus Jonatha^'?V12^(/<^95T>>Run^!CJold^"0D^1Bi41.71,65.55^-/bmith Argu^!BU^%#;^!?G^%#.^0?;^&5m^&!*s^(?Q^(7MRetur^!!l^"?d^,!wSentinel Hi^&>jWestfall,56.33,47.52^'"kryan Stoutmant^!)K^*#fryan Stoutmantle^(5H6^,@vDefias Br^!J.hoo^#!y^00H^#G3hs^'6F.hs^'6G >>^16Q^&%Uup^10Nhs^'6F^#G3WFFP^#!\Westfall,56.55,52^!8(fp Westfall^)D>Westfall^)C} << Gnome^"-%^&-C^',p^%-C^-Co^("P^4FN7^!F6^-5!^.Ef^&'{^)4P^.'#^3F/^')H2^'%DUnderbelly Scale^(';2^(MdA Baying of^*MJ^'2Vthe Ke^=C93^!Bt6^BB5^&*=1^G*3^0BG^&'943^4)=^%!t$"(DA^+%Ktop floor o^!5E^<DN6.47,45.3^-.;Wiley^!%B^!N<^(#J^!+D^)-j^0+4^%"+Wiley^!%B^!N<^(9~^(&>^9+8^9%824^!3&3^&",^"@h^,!n^"@h^(#J^#A=^%#9^4A/#era/som^,)uMurlocs
>>Gri^#V'first 3 items^!1t^&%2Goulash as^!4#do ^"W.^!W|s. Also get enough Chunk^!WgBoar Meat to g^"BZ to 50 cooking
>>Tr^!(<focus heavily o^"8&Goretusks, don't re^!:Tworry about spider meat yet
.collect 2296,5,92,1
.collect 1080,5,92,1
.collect 1081,5,92^3BH^'"cKill Dragon Whelps. Loo^!.om^%_zir s^#+|^&BV122^%BH>>^3A`area. Ref^")2^!;}oE video^'_Y
>>Deadzon^"JKPo^!(Hs dur^%Y.AoE pull so^#"&n't^!!Asho^9F!9.51,84.17,5^=CY60,82.99,5^:C-43.44,71.11,5^;E'$"+"H^&%I246^"&Y^#%G246,2^#&@^"5D^'&,^%%3m^"&+^+%%You'll have to single ^#*n^!Weidecallers (^!4Tning bolt + hea^!Q`wave)
>>Y^#@b^%%3Sh^!:;rikers (Charge)^!C.Flesheaters (25 damage instant lifesteal on attack chance). Creatively make^!#'s
>>Save 8 F^!_nor lat^&Ct^1!c8.82,69.49^*%K7^*&Y468,8,150^&&B^%)q>>^%4iCo^!D,^!.6and^"+h^#+H^"F5^&jlis^#%p^"Eg're wait^!7Dn respawns, then go eas^&.3some Axes then come back^!F{^7"061.04,77.55^6,d^/+=#^!/cphase 3-6^(!.^!+g^#+H^"F5^&jlis^#%p^"Eg're wait^!7Dn respawns, then go eas^&.3some Axes then come back^!F{^7"061.04,77.55^9+Aor^-%{^1+_axes. Be careful as^!!(Outrunners Net^!#G^"eynegades shield bash.^'3wavoid ki^"aV^+!;du^!+a^"!phigh level. Pull 3 max at a time.^%sq^!L|is Very high risk, medium rewar^!0G^&/lall^"".xes yet^"L[^!+da better opportunit^"3qinish it^=)876.28,83.88^<-<75.53,73.36^<-<76.28,83.88^<-<75.53,73.36^&,m^"&&3014,8^(9j^)Z:^%"" grey box^8)21.5^!VP68^*"Q5^0(@Finish of^"9G^%9N snouts^<)|32.07,70.54^38w^>Y174,60.00^4tK^Eu:6^)Z0^7s{isQuestC^&2L^93a3.50^_pu^%tw^)Mp^Wo|3^=o&^&B)^->A^(nE^3o;^%=a8^(JkThe Everstill B^(Kq^:KT8^#K5^Stj^&!t2^(!i^/Ip^#8=evel^:%8^)nV^?n0^&!t7^(!i^*mQ^6nI^&C`5^)o>^!7{^&<1^'!v5^*To^!7{^&<1$",nz^&!t7^(!i^ImQ1.86,46.3^-)LMartie Jainros^!VE^%!f^!gg^%!V^1gY^(+!tie Jainrose^(Iu^(L4Delive^!B8Daffodil^'Ot3^)Ogn Unwel^!6:Gue^%gF^#D)Bellygrub. Kit^!c.^"66to^#h"Adams^&2Oway^%5>to^!oT^+4qshe tremors (^%<:80 aoe^#<B),^!4Mc^!<`s (keep her slowed^!4Mnova'd if possibl^!=*Make sure^%G"majority^%<B(51%+)
>>This^"Fq^!3%ERY hard^:i966,49.3^)8"34^>->21.8^!{53^'`(^-&w^E'q^!&0^&2&^4&"^6!:21.23,36.17,6^=Ev20,39.70,6^;Ev9.61,31.46,6^=Ev20,39.70,6^;FD1.23,36.17,6^=Ev20,39.70,6^;Ev9.61,31.46,60,0^%%h^"VL^-;2Pike^"k4Rivet^)IQ89^*>#89,2^*4g4^,>#4^&JI^/da^#"3the nicely stacked group^!SEOrc^*"'^'=o^%:1axes^'moget unlucky after clea^&N.close groups^)>4n^"Sl^)=}^<=b37.05,45.15^=Km8.28,4^!'q^<K>0.46,40^!:f^,Jn^/FD^Iw349.25^!"E6,^"0- ^"fLwar^"@@^"Q2^%2?^':B^!"1S^!Q1^1Og^!Q,^.*n^"?Npoison^!Njdo^"H7^"/1^+!>of Cha^!Cy(rar^!0/s he has an 8 second-long stu^8a957.23,45.2^(??^.W=^*@1^%EfOrc^"M7^&&m^9Gt74,42.8^)(7^'#-$"m=45^!;>4^4:L^C;7^!:-^):f^W9z^-=y^7?/^*32^/kb^=l\6^'85How^!&F^#7/Hi^&kP^9;w09,45^!o.^%;Larc^-dnDarc^)dV^"8e^%!j^28U^>;}01,44.81^)zFBuy^"KV 15 drink^,)6^70o2.70,44.00
>>Ex^#9;Inn. Go wes^!(on^'gubuilding^&"QChef Breanna^,";Chef Breanna^)hG2 >> ^&t%^+c;^&%I^"!>^'sp^+!/^Z0<26.54,44.90
+Cook^!=5^#mVboa^#g7up until^(h3 skill^'2z^"c|^!29^#h_meat, g^!iQ^!.,boars en rout^!QaDark^"vP^;#z6.50,91.18,9^!0N^!dLDuskwood >> Travel to Duskwood
]=])
