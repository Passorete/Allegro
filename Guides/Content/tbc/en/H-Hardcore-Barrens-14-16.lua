-- Tempo Suite · guía de subida de nivel. Licencia: Guides/Content/LICENSE.txt
local _, TS = ...
if TS.Guide.lang == "es" then return end
TS.Guide:Add([=[

#tbc
#version 7
#group TBC Survival Guide (H)
<< Horde
#name 14-16 The Barrens
#version 7
#subgroup TBC Survival Guide 1-30
#next 16-18 Ghostlands
]=], [=[
step << BloodElf/Undead
#completewith next
.goto Orgrimmar,48.97,92.84,50,0
.zone Orgrimmar >> Enter Orgrimmar
step << BloodElf/Undead
.goto Orgrimmar,45.12,63.89
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |c#fDoras|r
.fp Orgrimmar >>Get the Orgrimmar flight path
.target Doras
step << BloodElf/Undead
#completewith next
.goto Orgrimmar,48.97,92.84,50,0
.zone Durotar >> Exit Orgrimmar
step << BloodElf/Undead
#completewith next
.subzone 362 >>Travel to Razor Hill
step << BloodElf/Undead
.goto Durotar,50.8,43.6^_&1Takrin|r
.accept 840 >>Accept Conscript of^!%/Horde^&#pTakrin Pathseeke^=&j^&!25.94,74.40^_&1Vornal|r
>>|c#wThis is a low level quest that rewards 10x|r |T134712:0|t[Really Sticky Glue] |c#w(10 second instant root on enemy). This is extremely valuable when in dangerous situations, it could save your life!|r
>>|c#wSkip this ^!!Pif you do not wish to get it^)'/18^'&~A Solvent Spirit^&&ZMaster ^"%%^7)Dloop^-&&9.64,73.84,0^-&&9.64,73.84,6^!)k^+&#8.11,77.30,6^!)k^+&#7.27,79.38,6^!)k^-&#66,80.47,6^!)k^+&#3.8,83.14,60,0
>>Kill |c#ePygmy Surf Crawlers|r and |c#eSurf Crawlers|r. Loo^!++m for their |c#lMucus^!!VKill |c#eMakrura Shellhides|r and |c#eMakrura Clackers|r. Loo^!++m for their |c#lEye^!+A^%)* 818,2
.mob +Pygmy Surf Crawler
.mob +Surf Craw^!!4^*!Z1^#!1^."S^#!1^,"5
.isOnQ^!*N818$"E,4^L(Bturnin^#'hTur^!)'^D'W.isQuestC^(!Y^O0OThe Barrens,62.26,1^!%P^!,u ^'.WFar Watch Post^"/\skip The Barren^70P^"%'The Barrens,62.27,19.38^_&EKarg^!%\^&#~^!"4^%#n^52`^&2u2^(2jrossroads^'2aion^&#SKargal Battlesc^F54CrossRoads1^(4b80^*4Qthe Crossroad^"!Z^0!?51.93,30.32^_&EGazrog^)-j69^'-ZRaptor Thieves^&#SGazrog^!!Y^0!?51.44,30.15^_&EHelbrim^("d149^(&ZWharfm^"*ODizzywig^(&g^(3dFungal Spor^("<Apothecary Helbrim^8"+50,30.87^_!cThork^)"d71^'"SDisrup^"<}Attacks^&"b5041^'"SSupplies^%.s^)%#^&8Lhork^6"+^!)F31.93^_!cTonga^)"d7^(8sThe Forgotten Pool^'";Tonga Runetotem^&%y^"%e/^%%n^4#/4,31.01^_"lSergr^!"&^&-1^!@T^%-"^5,F^&'<4^'!sPlainstrider Menac^'>HSergra Darkthorn^"#4#label^++G$"d*g << Orc/Troll^3#/62,29.8^`(\Zargh^(-56386^!5*^#&SReturn^00y^%"W^!!1^#%I^*1J^#+'The^%*w^)<P^(%z^::qBeak^,:M44^%9YGreater^*%|^"9=Fleeting^*%|^#%Io^!&9al^15b^(;MWater S^!D)s|r,^!;*Thornweav^+<5Hunt^!:t^)9i71^&9Y^!F<mane Water S^"D)^(9h71^&:<^!F<mane^!*1nweav^+9k71,3^#9=^!F<mane Hunt^#D&^1"65.70,27.30
.use 4926 >>^":m|c#pChen's Empty Keg|r from^!'iground^!#Wstar^"1'^!HE^#=UIf it's^!=5up you'll^#=) later^"#Fllect^!!J,1,819^(Ef9 >> ^%8K^,!7^&)NShaman
#s^!Gs^%+JFireTar2^1!q4.97,25.23^#MV^/!o4.2,24.60^#MV^/!o3.57,25.51^%%.a^!#S^3#-|r o^!&Ke^2"Y^/&ea^!&JFire Tar^*#F1525^%#6^5#-mob^"LC^."S^)+N^/'4^0!p3.63,24.50,25^&B}^-%J6^!%:4^)!-^,%J81,25.19^)!-^,(d^!!/.61^)!-^,(d86,26.3^*!.^,(d83,27.15^)!-^,(d41,27.41^)!-^,%J50,26^"%c^&!*^,%J05,26.11^)!-^-%(1^!%`4^)!-^:!D$#5+'^A1Zevery^#*Tptor|r^!IJsee^72qHead^,"T69^%"BSunscale Lashtail^"!>Sunscale Screech^%!)^#(}^)1n^!2T^*Py^,#W71,29.19^5#c3^!&n28,8^6+F23,28.41,8^:+F9.58,8^4+F2.91,32.90,8^4+F1.31,32.91,8^4+F0^!>H1.05,8^4+F0^!%79.77,8^4+F0.9^!&G72,8^4+F2^#,M^8"N^(%U^!!9$"L94^0!4^~?y4^(>s^2>6^&>J5^+A&Zhevra^<>"^0!4^sDM^%>~^!CK^%:1^9C?87^(L%The^%!>ion En^FHg^';#,2^4(%5.78,20.0^w:wWait^&Hzrespawn i^*9y^c9S^6.6KreenigSnarlsnou^1Tz56.75^!489^67`9^%4;7^"7`^('V^'.KGeomanc^+0#^'.KDefen^"'A^*.f2^0/WGe^#!p^,!D^/4{^%!O^B41^%-/^"&?^&E}'^"Nyy Crat^!bp^#?ut has multiple ^"%Eloc^"i!^*!F5041,1^*2;^B#-8.69,27.08^)"-^##- ^'#&^&-3hi^"-'his^!,yTus^!(M^*!B^#4I^##- ^(#&^?40^;"w^="Q$"*".^U(3^58-8.38^!%L1,3^6)i4^!"658,3^4)i8.38^!%L1^5"O4^!"658^!"/$"/'5^48,8.9^!?S37^5"O3^!CH38^8)k^"<g46^8)k63,23.88^8)k06,23.8^7)l8^!MQ3.98^6)k7^!:A4.2^7!;6.87^!%|5^6!:6.74^##>^5!97.25,25^9"O7.52^!E\^7J97.65,25.0^7!;8^!C34^9!=^(#B$"f/L^)J~^4*:^"Jz^#m2$"M@*^V#*an^""E^"=0^B"9oov^-w!4^&N}^"=0 Runn^#!( << Tauren^%#'^/&6$"woO^-#.^+l{allofFire3^%2~^+"b^"&6^%u#3^!(#57.78^"p9^%u%^*pVward^%u%^)uS1525^!!&^)#*requires^,":^67!^0"%,1^',9^("%63,58.15,8^&,8^("%63,58.15,8^&,8^)"%7^!,#8,8^&,8^("%85^!362,8^&,8^&"%7.24,58.13,8^&,8^&"%7.86,58.18,8^&,8^&"%8.05^!!t9,8^&,8^&"%8.93^!-64,8^&,8^&"%^!Fe57^!I-^&,8^&"%9.16,58.56,1^*wVhe path up^!#Jmountain^%!Q^!Aeelf|^/(&^#fp^)"Krequires^;":8.52^!,#^ak3^""f^%+F1525^)+;all of^!b*^'vh5^!F/^%*fall of^!b*^'G4elf Joola^'p5^2*;^1(-^!%g58.58
.cast 8898 ^"8hUse the|r |T134732:0|t[^!_lSapta]^"F76636^-"a^/%<^!#E22^%-~^#91eMinor Manifest^!8E of^!b*^.>T^"_sGlowing Emb^%c0^'_\6^%-(Minor Manifest^!8E of^!b*^-"a^/%<^!#E22
>>Click^&92Brazi^"`Jn^(Ed^&+G15^!F/^&+8all of^!b*^'vh527^4'=^D4PFireEnd$"u6%^)[K$"#3o.dungeon RFC^4)ZFireEnd^3LP86,19.9^`ptKran^*1F1527^6!B^#-+^"!O Fiss^3)O$#ZSO^4IF6^!B-31.66,10^,>H^*#5^:Zw^Y9?$#28V^%*sRatchetE^!k'^2#568,36.23
.sub^!<M392^*<A Ratchet^)<(84^";u^3#668,36.2^`5qGazlowe|r^'!T8^(/0Southsea Freebooter^'\AGazlow^".v^F&/09,37.16^_"tBrago^!QCfp Ratchet >> Ge^"'[Ratchet flight^!79^&).Brago^#\3^_bGputtervalve^#K'^#5|fWanted Pos^#~4^%%N94^(%Damophlange^3&b98^!?52^'%P9^(fwWANTED: Baron Longshore^3&b5^!#>47^'faputtervalv^'4lUndead Warrio^4'`24,37.4^P)k|c#b^#!.|^!*qfIronzar|r|c#b. Buy a^#8z5353^!8mEspadon] |c#b^!-lhim^),w2024,1,89^#*Sney <0.6397^&!zIronz^!A~temStat 16,QUALITY,<7
.itemStat 16,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<12.^'Ak^,%Q^52+^!&E^'&?+|c#wEqui^!C%^9##wwhen^!7yare level 16|r^"472024^"!bcoun^%"L^n!|.xp >16^#Y-^0%V^52+^!&E^'&?+|c#wEqui^!C%^5##^"472024^"!bcoun^%"L^n!|.xp <16^#Y-^!03roll$"L%K147^!%/Gnarled Staff^9*Z30,1,850^**45544^|*"1.9^4"b^\%t147^!%/Gnarled Staff^&%"30^+#t30^l#c1.9^&"bOrc$"K"P2394^!%(Bearded Axe^:0Y5^1'D30^#*t^f#J8^2"_^[%l2394^!%(Bearded Axe^'+!5^,*s^!04^j#N8^-Z`$"J"N3046^!%(Rock Hammer^:'\^!EH^,'86286$"+5t^,"b^[%w^&!*Rock Hammer^C3a6^,#s^!O\$""3!^,"b^[%w^&!*Rock Hammer^'%!$"*#N^+5T^:h=$"h4~^,<&$"/3!^<Q;$"w1ARogu^4F*$"/D}4^">/Scimita^;.~7^0%g381^#2!^c!u8.^/.C^%!)Rogue^`>t4^">/Scimita^();^#!c^&))7^k!~8.^'b?Rogu^4F*$"&'b second^C&V^!Wjyour off-hand^.&/2^>%z7^4",7^`%:ski^7Y~^:#4 second^:&Vwi^!2#r off-hand^(1m^<"L7^4",7^H!o^6_v38.39^_UMDrohn^)\j^!b?^&\V^-b1^&ST21^(\+^-b1^'Udewmaster Droh^#[f^2(305,39.41^_UMInnkeeper Wiley|r^"c2bBuy^%5T918^!"_Longjaw Mud Snappers^.,:^!c1bBuy^%>E79^"5IMelon Juic^.@g << Mage/Warlock/Priest/^"0</Druid/Paladin^!'q133918^!"_Longjaw Mud Snappers^""Nare extremely cheap, buy as many as^!=vwant|r
.home >>Set^")@Hearthstone^(bh << !BloodElf !^"P{
.vendor >> Vendor Trash^(hY592,20^%+p^%,"1205,10^"+p^J!}^&*f^+#L
.bindloc^"sE392 << !BloodElf !^"P{^*b[87^1`U^,*-.destroy 5088 >>^!!&De^!f@^(;P735^!!@Control^!clole Operating Manual^"!'^!"*^!)?bags, as^%hi longer needed^#zI^E*F^(g,^&fyBrigands^#cO|c#e^&fyCannone^!ll^)lA8^!.mmob +^&fyBrigand^)lA87,2^"l1+^&fyCannone^(k}^:0E^!fySea^)!-Tazan^.{4his^!lNS^!'"l^%)SwHe patrols up^!cMdow^"yEhil^!j`^'zg963,1
.unitscan Taza^+iY^,!;#loo^2+N4.21,47.14,0^3f757,49.14,0^4h@4,49.72,0^1+M4.21,47.14,50,0^3f757,49.14,50,0^4h@^%"0^!!<^(%{^,h*^6%iHead^)%Ecan be f^!v>in one^%p8camp^,'I^",3^&#c^-h*^)#P^&&'^9#53^!!j^4!;4.40,44.09^8!d62,46.26^6!=4.23^!!j0^"!=$"d(+^2!\70,44.32^8!=^"!D07^8!<18,44.47$"H,(^2!6^su2^%8k^!t0^%8\^4t#^#8j^!nG^%8\^6n;^&nO0^'86The Missing Shipment^3sk^2![35,38.45^`9Yizzywig^(#n14^!|t^&#.harf^%=fizzywig^(#=^)~S^3"P^&"h^(~%^:"PWharf^%=fizzywig$":&#^!|t^%#.^F"P$#0t?^-bU$"Vy#FlyToXroads1$#Uv5FlyToXroads1$'psG^@(%$';wf^?(%$'Py,^?!C$#By*^?!C$%gu8$">6Q$&Avb^,*n$"Ly(^A@f$%jv*^,!0$"Ky&$"!&F^fu*^#_V^*&F^+&U^"&AT^!N5s3^3SJ09,37.16^_O(Bragok|r
.fly Cross^!&@ >> Fly ^##GCross^!&@^(q;agok
.subzoneskip 380
.is^!p"C^&bS4^";J^,#Anext^%`mevery^!`fRaptor|^!(P see^#`Wthe^"(Uthei^!)C^!fb^,c(69^%bsSunscale Lashtail^"bESunscale Screech^#b.^6eC55^!{%7.8^3hO48.33,36.75^2a255^!{%7.82,8^3a353.84,38.52,8^3a352.63,38.07,8^3a349.4^!"h20,8^3a348.33,36.75,8^"ciFinish killing^!`fZhevras^&`Zthe^"(Uthei^!)ClHoove^,c(4^!?{mob Zhevra Runn^'&"^!*O^,*/^\)[Thork^'iBfSergra^(\45041^)d!upplies^%![^+(M^#\/7^-\'Disru^!,\ En^((D+Thork^1#>1.50,30.87^'\24^)cOThe^#!-^'\24^)\'^((iConscri^!,\^'>Q^&`5903^'`)Prowlers^%l7^#"D^&(B+Sergra Darkthor^1;z52.23,31.00^&,nHunte^1Dh51.67,29.9^Pb'^/5`Bar^!gHvendor ^!lBbBuy^&Ld82^"2.harp Arrows^"4s^!-F^"La8^"LWHeavy Shots^/:[^%.Par^#eW^+-sRegtharDeathgate1^)l|Plainstrid^!o7^7(zKidney^,(V21^%nUGreater Plainstrider^"(BFlee^!|sPlainstrider
.max^%F4$"l-z^!('RegtharDeathgate1^1)c5.35,28.41^_-l^#!F|r^'lB5^(o.Kolkar Lead^"on^"&P^#!F ^&!?^1#?Barak
>>C^#:F|c#lLaden Mushroom^!vPr^!zOThe Forgotten Pools^*.O8^#H:^1!55.06,22.54
>>Dive underw^!#~to^!)n|c#pBubb^!/,Fissur^!jB^'"970^#H:^(~#a^1+V42.82,23.52^,{Dak Kodoban^D{*Be careful a^!sOeBarak Kodobane|r's melee hits deal a LOT of damage^!3"he is protected by a^!!Z^#&lWrangler|r. They can net^"S:nd shoot at^!)h^!,aranged distanc^,#:^%@7b^""w^&!N$"!*?^"!oThis quest does not have to be ^%#5d now$"%8t41.6^!"V4^47a1.6^!"V4^6{g41.30,24.31^5{?40.52,22.88^5{?41.00,21.19^5!940.32,20.69^"!9^()FSavannah^&5t^91ZClaw^!+\^"8vlTusk^+/7903,1^,13^%#Javannah^%5t^<"v4.55^!)M3^2!644.55^!)M3,4^3!745.09,22.04,4^3!745.43,22.93,4^3!744.97,24.03,4^";5$")+z^s-t^%=)^!33^%<y^-3'^&3;1^'31Verog^!0lDervish^K2u^!<oRoads3^&FW 380 >> Travel^0F}^4"551.44,30.1^P:k^)!8Helbr^#8q^%=(8 >> ^%<yFungal Spore^'2vApothecary Helbrim^5"65^"NU1.0^`!o^.?0^"<A^%<y^6<4^%3;81^'31Echeyakee^&#;^.Ag^)65^*&P^2"u6,31.9^aE~ong^)!l87^"&9^(C5^.)N^%!577 >> ^#!(The Stagnant Oasi^'#<Tong^!FCetote^7"~1.93,30.32^_"UGazro^!?t^%#b69^(![^"2' Thieve^'!832^)!-Stolen Silve^'>gGazrog^0L>6^"\U^,&cSamophlange^)-_^""K^;M,^gAP^-6Gytheclaw^6#z5.80,17.03
>>Use^"<eT13422^"e~Horn of^'(!] to summon^!!&^&'~^!7O^&!*^&'~^.;C|c#l^&'~'s Hide^&7OIf^!!&^&'~|r^!7<n't spawn after usin^!-4^#E6422^"e~Horn of^'(!]|c#w ^"Zn didn't ge^!37 tag ^!nMit did spawn,^!Y' this step^+6v8^&2E^('~use 10327^#!L^&W}^;GS.abandon^#.=^5#g^""Y^Z#D^J"cabandon^'!h, then return^!Bwown^!9)^#)Iit again|^#mz^"`*5100,<^65>^u/q^U.C^(`/5100,<^65>$"S&C^M)T^"48^).~^2%s40,11.65
>>Click on^&IJControl^!VCol^!Ee^%0I94^)YU^(.}^'V+^(Ko^).~^7%y33,11.57
>>Click^&IJValv^'+D^'Ga! Two mobs will^*('^!Dbhut of^"5-Valv^+Ee900,2^9%z9,11.4^!<hlick^&IJValv^'+DOne mob will^*('^!Dbhut of^"5-Valv^+Ee900,3^8%z40,11.4^!<h^2"M^+!Y^9+p^.&t^?&_^"%s^;&3^)5l^B%d84,10^"!(^&(STinkerer Sniggles|r i^"&abuilding^4M~^#&K Key^,!\^&'gTinkerer Sniggle^7>U^0&v^?&_90^*aL^2&*2^8%o^5mZ^)Jz$"DWcob Ornery^*!1^"!v^<n54.3,12.^3KT54.3,12.3,9^4lV4.6,16.7,9^4JA2.6,15.1,9^,MW$"N;u#sticky^,"gEnterRFC^'F=243^!?KNow^#*2ould be looking^!"*a group to Ragefire Chasm
.dungeon RFC^&e-Druid^,"gDruidTrainB1
.cast 1896^!?|Cast Teleport: Moonglade
.^&w;^(!,xp <16^#.k^(!t^,<+^&!,,52^"Q.^"2G^Z8WLogana^#Mlrain 783^#L)in^"~[class spells << wotlk
.tra^!3M25^#L)in^"~[class spells^!l>BC^&7KLoganaa^!%Boldown item,6948,>0
.xp <16,1
.xp >1^%O"^(!t^,<+^&!,,52^"Q.^"2G^Z8WLogana^#Mlra^!3M3^"JFrain^"~[class spell^'E'Loganaa^!%Boldown item,6948,>0
.xp <^!#H^!#M2^%4d^(#?^":H^+(O$"0#*6756^j!n2^%4d << !Undead !BloodElf^/H0u^"vl1
.hs >>Hearth^")4tchet^":\6948^6!>bindloca^!s:392^(#F!Undead !BloodElf^/H0u^"vl1^(S.9^!s[^&QyRatchet^2!><^'p|!Undead !BloodElf^(:Ju^&"/^.2-62.98,37.2^`P1Sputterv^%:m^&6C2^)Q`^16.14^!+y^#5oZiz Fizzik^'%fSputtervalv^"5\^3!B^/2.63.09,37.6^`DHB^!79fuzz^(C\959^'5sTrouble a^"F(Dock^'%fCrane Operator B^!79fuzz^8!G^/2.62.37,37.6^`P1Mebok^)Ic65^'#)^#V/Hor^([z10^!V<^##&Deepmoss Spider Egg^'"gMebok Mizzyrix^F)e^&Fb^"(&^9%F16^_!cBragok|r
.fly^(af >>Fly to^)af^&|Eragok^&)-^!3k38^'(M^""6/^4)O^&Fb^"(&^-b)^'(zt^Eah$"qW=^)MT^?'E^}fM^"Pb^%!o^(Ml^&C0^((uThe Angry^(=H^(-)^3dT^-}6rensEnd
.destroy^"M\^#ULDestroy^?Tq |c#was^!<_no longer need it|^"nw^?%7^'/42^3#050^!"t4^_"mDevra^&&,^#/z^'+l^#!(^&%U^"!6^,+E9^"P#^1"l$"f4}^%h5^F3+^-"h$#+2G^-"h$#+2G^.+_^-=)^1+3$#-7g^%#8/^"#?^8--$".+0Orgrimmar >> ^#)pOrgrimmar^(HjOrgrimma^'/~^#)V^%!)^;+_^),{$".5"^<#N^,:H^0#/^040^!Y8.skill firstaid,4^!P+|c#wC^!W6^#3M3685^!3BLinen Bandages^"3,until^"Guskill is 40 ^![tghe^!H1skill firstaid,<1^+`S^&#&,34.18,84.5^YzU|^!T9fArn^!!+^"3\S^*nW if^%l3 not have enough^#3M2889^!3BLinen Cloth^"3,to reach 40 skill^'H0327^(H"|T133688^"3Beavy Linen Bandage]^'}srn^!:=kill firstaid,<1^%`S^@'(5^6&_^6!h^8&/5$#T%n5^1"34^'!{Journeyman First Aid^=!J4^)M%Priest^.Q|^(%<5.59,87.80^a%'Ur'kyo^(Y"1^#:s^<U,Ur'kyo^:Z\^#"6^~"%Ur'kyo^'#897^!'q^=U-Ur'kyo^(W)^%">Shaman^9"08.82,36.4^`6~Kardri^!c>^#W|019^AU1Kardris Dreamseeker^:Z\Shama^%B_^(!|8.82,36.^s#<91^9cz^@""^)!MRogu^%z0^'!443.05,53.7^Y,*^"A*henthu^(*/676^!G8^<"9Shenthul^&!Jski^/,F43.05,53.7^Y,*^"A*henthu^(*/676^!G8^5"9^#9*237^(8}Zando'Zan^'@(h^B#;2.72,52.95^_"g^"!5zan^(Fj^#!C^%FU^"!5zan^(!L8^(tkWrenix of^.Hd^"!5za^"L- << Warlock^8*W48.62,46.95^`@2irket^'!z145^9i:^'>Nirket^:(UWarlock^/#(8.62,46.95^`@2^-#/01^(5l^D"m^B"87.54,46.7^`!eKurgul|r and buy^"9B73^"9:Grimoire of Sacrifice]
.collect 16351,1,89^!"B^%,Nurgul^T"I7.54,46.7^`!eKurgul|r and buy^"9B73^"9:Grimoire of Firebolt (Rank 3)]
.collect 16316,1,89^!"B^%,Nurgul^0,4Warrior^8+879.91,31.3^`FbGre^"Mm^"'n28^B)tGrezz^#zos^>)Erior^.#I79.91,31.3^`FbGre^"Mm^%9O9^BsNGrezz^#zos^1'7Hunter^8+866.05,18.5^`L(Orm^"HH^#'n379^B)t^!![ Grimsho^;&>^#"p$"."_264^B9&^!![ Grimsho^8#)^0"_34,14.8^`5tXao'tsu^('%4557^,!Epet^-!1Xao'tsu^0#(Troll^#"q/Orc^#"q/^4>o81.52,19.6^Y>J^!#=Hanashi^(#1^!ge^""{Sta^!kJ^#"bHanashi
.money <0.10^'n/Tauren^5%B^e!i^!#=Hanashi^*&=^&:tBo^(hPHanashi^,"F^#+{/Tauren^%+|^#W.^6+|^e!i^!#=Hanashi^((S97^&:tTwo-Handed Axes^&#/^!ge^""{Sta^!kJ^#"bHanashi^=%J81.17,18.69^O!\|c#b^+J3Zendo'jian|r|c#b. Buy a^#O&5490^!5cReinforced Bow^!Nfbfrom him|r^'5<3026,1,3281,1^('b3588
.itemStat 18,QUALITY,<7
.itemStat 18,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<7.4^'>5endo'ji^!@V^%"N,3^70:^+SMFoodandWater2
+|c#wEqu^!OM^%Qw5490^!5cReinforced Bow]
.use 3026
.itemcount 302^!.(itemStat 18,QUALITY,<7
.itemStat 18,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<7.4^4Pk1.74,37.8^`-HThra^!UU^"V`This is a prerequisite quest for^#6Ure Chasm. ^4VWo^!V=wish to do^"t:^%Dg5726^'DYHidden Enemi^()@Thrall
.dungeon RFC^7Z\^!{tDurot^!bCLeave^)b7dungeon RFC^)")Durotar,53.08,9.19
>>Kill |c#eB^!E+g Blade|r mobs^!o'kull Rock ^"YN|c#lLieutenant's Insignia|r drops^#VaThis is a prerequisite quest for^#6Ure Chasm. ^4VWo^!V=wish to do^"t:.^%%* 57^#"~sOnQuest 5726
.dungeon RFC$"%")^&(s^%L"^#'P^%Ko^-'B^''Y7^F'Lis^!"@C^)"U^1'%^7V~^i!m^&(s^('Z7^F'Lis^!"@TurnedIn^E";49.6,50.^`lgNeeru^"BL^"%N^('[^!N5^#'ISlaying^!pzBeas^'K3Neeru^"BLlade^@"6^}#.^))m7,1^!e!pgossip^7!`^*)Z7^@!D$"")'^!6Z^>'y8^['Q7^:&o^#wCOrgPickups^.!2$""&>^N#M^)*v^2"k^*38EnterRFC
.destroy 14544 ^"13Destroy^#7{4417^#l?^01O^"l/as^!0Bno longer need^#0,^/"h^""HEnterRFC^."852.77,48.97
.sub^!3%2437,^!iEEnter^!)!RFC Instance portal. Zone in^0"j^"13If possible,^"lWparty members share^!)!following^"0ss^8m%nobody has thes^#0t^!by^'!+^(Y{Searching^!0lthe Lost S^!Ycl^)!-3^'!VTesting a^"'ky's Strength^C9K^(81^&6fTroggs^#V>|c#e^&6f^"j*^!!i^)-03^"@/b +^&6fTrogg^+-23,2
.mob +^&6f^%j*^*,S3^3#;^Z\Vau^!uK^'+%2^(*v^G!K4^'!VRe^"+%^"/!^+!9^%[Aaur^!KGtotem^,,U2^:)i^_\Z^##e^k##^.-d^2"&^"+a^"'-^#&n$"s'B#^!=4res^#'.^#&n^,'VBazzalanandJergosh^)'BSear^&>7 Culti^!)%^&'%Sear^&>7^%`hs|r. Loot them^&#;|c#lS^!Oh^!aahadow^'''lIncantations ^!Fgthe Net^#|f^)%45,1^+%65^%%'^2"W^"%%^2"5^,#j5^2+T^&"cTaragaman^!!0Hungerer^&!|hi^"!nhis^!!FHear^-B66^#L=b Taragaman^!!0Hungerer^+#j61^7&h^;"z^%"z^("@^#"m^!!0Invok^"!'^)%48^&%M^%"z^+%68^&%'^#"m^!!0Invo^!u=^*#h8^2+T$"_"c$"?(y$"0AK^&1M^"yg^%1>^GB/^/=*^2&,$"3?98^B>!^(y;^O=I^1*/$"3BO^N!b^)4&^1*/$"9&k^!!c^>")30^>!a^5%#^)4&^1*/$"2#C^!#:^5#_^T&_^.I<BarrensEnd^&bK^#hD!Rogue/BloodElf !Rogue
.hs >>^!3P^!VyTranquillien
.bindloc^!.z 348^!1L^#Daskip 3488^&bKBloodElf Rogue^%hERogue
.hs >>^!3P^!VySilvermoon City
.bindloc^!.z 348^"Li^"D`skip 3487^&bK!^#hD!BloodElf^,7dZeptoUC2^,Z545.54,12.14^.ZkExit^(ZQ^%bJ!^#hD!BloodElf^%2QZeptoUC2^-Z50.8,13.8,40 >>Go u^!ag Zeppelin Tower^#"ITirisfal Glades >>Tak^"IB^&!/to Tirisfal Glades^""I^!#FTirisfal Glades^F#=Portto^'#y^%!ZTirisfal Glades,61.80,65.06,20,0^#"IUndercity^'JSUnderc^!#k^&#JUndercity^F#=Portto^'#y^#!YUndercity,62.0,11.3,18^*!<stairs here^?"*Portto^'#y^#!YUndercity,54.9,11.3^#"I^,#y >>Us^"IB|c#pOrb of^!&.s^%#b|^'"+^#%2^!!V^,#y,79.70,52.16^_.yZelani^'O+Make sure you've ^!nYed^#S56058^!S*Pick Lock^"Qkfor a^#fZlat^":e^#0D1037^!PQ^#06A Discreet Inquiry^%n[6^#7{^<}WZelanis^#{%6^(zz^&"h^%"q^2i#^!!5Eversong Woods,56.43,49.91^#")Eversong Woods^%)9^)"M^&%G^,!0^(zz^&"h^%"q^#!7Eversong Woods,54.37,50.7^`|LGloaming|r
.fly^*2; >> Fly^/2>^#%>Skymistress Gloaming^("cGhostland^'-/^91V$"E#f^:1V$"""'Gloaming|r
.fly^*2; >> Fly^/2>^#%>Skymistress Gloaming^("cGhostlands
]=])
