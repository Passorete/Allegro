-- Tempo Suite · guía de subida de nivel. Licencia: Guides/Content/LICENSE.txt
local _, TS = ...
if TS.Guide.lang == "es" then return end
TS.Guide:Add([=[

#tbc
#group TBC Survival Guide (H)
<< Horde
#name 1-6 Tirisfal Glades
#version 7
#subgroup TBC Survival Guide 1-30
#defaultfor Scourge
#next 6-10 Eversong Woods
]=], [=[
step << !Undead
#completewith next
+|c#wYou have selected a guide meant for Undead. It is recommended you choose the same starter zone that you start in|r
step
#completewith Zombies
.destroy 6948 >> Destroy the |T134414:0|t[Hearthstone] in your bags, as it's no longer needed
step
#completewith next
.goto Tirisfal Glades,30.04,72.78,8,0
.goto Tirisfal Glades,30.27,72.78,8,0
.goto Tirisfal Glades,30.22,71.65,10 >> Run up out of the crypt toward |c#fMordo|r
step
.goto Tirisfal Glades,30.22,71.65
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to^*"6.accept 363 >> Accept Rude Awakening
.target^!'Mrtaker ^!"1^!"* << Warrior/Warlock/Priest/Mage^,%.Vendor^7"%70,69.28,0 << Warrior/Warlock^4"%29.92,70.30,40^9#(70,69.28,40^6#(29.18,68.94,40,0 << Priest/Mage^4"%29.10,67.66,40,0 << Priest/Mage^7"%19,65.32,40,0 << Priest/Mage^"'|Kill |c#eYoung Scavengers|r an^!"7eDuskbats|r. Loot them until^!&h^!'p60 copper worth of v^!&U items (including^"+\armor)|r << ^u"15^0!4^!&U items (including^"+\armor)|r^'"<^p"-1^0!4^!&U items (including^"+\armor)|r^2&+mob ^,!{
.mob ^#!\
.money >0.01^.'1^7&tTraining1^5"g2.22,65.64,^!,0Go insid^"-,building^&'1^*"4label^<,M2.2^!)?44^_.UJoshua|r
>>|c#bBuy|r^!1s279^"1jRefreshing Spring Water] |c#bfrom him|r
.^##V>>^#,M Trash
.collect 159,10,383,1^&-AJoshua Kien^&!*^%,s^""-sticky
#label Piercing^_.UVenya^'%AfSarvis^&#2^!"~^\.TSarvis^('M^%-i1470 >>^#-WPiercing^!!7Veil^)"G^6/T98,66.41,^#/0^&){turnin^%3ZTurn in^.3J^&3b4^(3UThe Mindless Ones^7/U84,66.20,^!0p^#%.^!"c Marthand^&%0Shadow^#'y ^"!V^3#y^4'Z1.35,66.21,10,0^_"<Elreth^)3f76^(3UThe Damned^7/U86,66.05^&%0Shadow^#'y ^"!V^&%0Novice Elreth
.xp <2,^')@^"#frequires P^#*D^7'd^!%{06^_#QIsabella|r
.train 1459^!'#rain^!,45932^!,+Arcane Inte^!+:]^&![Isabella^-%6^C-c0.81^"'E^_#QKayla^*+Z^++J^#!YKayla Smithe^(/D^*/8^<'i1,66.3^`-0Maximillion|r
.train 3^!=v^!.g^"&B817^!&9Immolate^'&#^(!A^&"\!^#"Q !^I*z^>,0^g/,^q-(^A+I!^#"Q !^!()$#<*H^#;=^1I)^D9q4^":N^`-dArchibald^97k^#!GArchibald Kava^5*&rior^%+u^@:w68,65.5^`-dDannal^'(M6673^*(@2333^!(/Battle Shou^(,<Dannal Ster^.7#^).<^%6U#loo^6F~1.82,61.4^8H#1.11,60.71,3^8,|2.07,60.17,3^8,|2.26,59.21,3^8,|3.28,59.53,3^8,|3.66,60.76,3^8,|3^!3b1.81,3^8,|4.21,63.05,3^8,|3.01,63.01,3^8,|^(!E3^"6[^&CQR^!"Pcage Skeleton^,C&for their |c#lR^!"Pcage Skull^!+i^%'i^!::,1^"AWR^!"Pcage Skelet^(-`^&"&^4Q~^&CQ^&*~^#P2^(I0Wretched^%!)^:Hz25^THV^""%^,!1^""%Wretched^#!)^)GA025^E5c2.23^!*d9^9Tn$"[E6^)C95^8C+.isOnQues^"@3^E5c^F3"^%EL^fHC^&7f^#F9^%7S^.F+^5Ct^@(n.cast 688 ^!#=wCast^##46218^!#)Summon Imp]^#_#^"1<^%`2^/.{^/Ho^;.e72,63.9^:.<72,63.9^:Up30.69,63.8^:Up30.90,62.2^>V<3,61^%Tl^8.9^!+d41^:V;1.80^!1v3^:!>2.85^!1"^"[B^5!92^!">3.5^"\Y^5!93.4^"1#^;!j3.75,62.8^;!j3.5^!1#8^"[B^5!93.55,64.57^:!>3^!+H4.9^#!j^(0G^J.K^(/P364^%/A+^.,y^&/N364,2^",h+^-,b^)FP^,`~^2`h2^z.\33$"34%33^:"T$#K2T^'Vo^<>j^4/p364^%2y<0.0050
.itemcoun^"0+<1^'/S^2"J^)@12$#V2U^b&1^!)6^0%B^";6^h`@^%`_^%JY^/KP !^##s^fMY,^*J`,^&``^*OV^s`K,^*J`,^&``^'T{^&VA^fMY,^*J`^'":Dueste^##E^%.u^&Sk^!S8^%<!^0S,^%PM095^(PCSimple Scrol^%e!^!LI^&PN09^)PDEn^!z:ed Scrol^!e!Rogu^'eJ3097^(PCHallowed Scrol^!e!^%.u^%PM09^!kC^#P?Glyphic Scrol^!e!^*eM309^![d^%P?ainted Scrol^+e!^%PM901^)wZattl^%;p^'D.^'OG+^3O\^iUH^?PN^#'d+^,O=^@W*^#'W^##o^&'I^7#`^=`\^+jE^#!7^(*M^+jE^#!7^%).^'%&^%'Y^#%B^%'I^5%4^=e"^'%&^%'Y^#%y^%'I^8%i^%!8Dark Cleric ^#'p^)%W^9O<6.02^(%W$#v5,^?5@^#H,^7GJ2^!Vf66.6^7#72^!Vf66.6^:F229.4^![P7^:Ef29.60,64.0^:CM29.67,63.39^<Ee09,61.5^;Do0.97,59^?E=61,58^=Ae^!W857.7^;CM^!D&58.35^:Ab4.32,56.79^.A7^8~/Ragg^!,%^'!8^7ZI^&!: Paws^!(y^&!IDuskbat^)!1Mangy Duskbat^:ZLDuskbat Wings^%(ywTry to avoi^"!+Mangy Duskbats|r if^!D*can due to^"D5being much tougher to kill than^!!*Duskbats|r^+FI76^&F9^,!@^#ElRagg^!,%^#!8^)E~76^&EnDuskbat^%F7angy Duskba^"*s$&paA^)'P901^=d{
#optional$&K&u.xp 3+940 >>Grind to 940+/1400x^)m9/^#<pxp 3+980 >^(!T8^*!G!^#!: !^#!2^FSD^T9y5$#"9<^"/DDo NOT go below 1 Silver^'Ea^.9k^IJW^(t=^)6g901^.Ii2^"Mg^zIN^'Aq^#G<^%A`$"GG.^%Ao^"ET^)JK^%EB^#E_63^*J'Marla's Last Wi^("o^NE3^%'G^E@v^`zm^%Jq^%z"58^"DN^!yn^!Z{class spell^'Fs^0A1^)UO2^'{W^E@v^p#;2052^'"@|T135929^!+BLesser Heal Rank 2]^2"K^"mu07^"ml^"'GWord: Pain]^F"%^N!S^p#;1243^'"@|T135987^!+BPower Word: Fortitude]^2"K^"mu07^"ml^"'GWord: Pain]^E"%1^O!T$"!*K^i"D^Ey=^'P+^_%+^*[n^&#;7^,'661^#u"Corru^!:!^'"&^(Og^*3g^?N_^_%+^'ZK^&#;1^",G^'#*846^!"<Frostbolt^'#*^%!W^"5;^D3=^_'veathguard Saltain^)4Ixecutor Arr^"'/^'[[^!#L^%`6^"F.ing Deathknell^:K~65.62^(TPeathguard Saltain^'Yw^!:`^%1vNight Web's Hollow^78w1^!3"0^'O[+Executor Arre^'"q^!:5/^&_{^58u42,65.6^`">Archibald|r^>6?^&!M Kava^6<!095^*f1^(;o09^!\C^"@D^(,3^;"\6^!U*5^`"5Dannal^):G^#fL^%8K^*f>^&(_0^!#q^'(L233^",{Charg^'/h7^-*`2155^#=_nd^),bnnal Ster^41y^%"a^#p4^!(Ling^8p'6^!U*5^`"5Dannal^):G^#fL^%8K^2%=^a#W^'2+^#F:^5"I5^!b!65^a")vi^!(;^'!8^*>F^-k_^&30^,6/2090^!#ABackstab]^)#!4^(#7vid Trias^+)f^H"`5^!b!65^a")vi^!(;^'!8^*>F^-k_^(#7vid Tri^##6^;Qk2.37,64.37^9Jt37,64.37,12^:a'1,64.39,12^:a'9,64.60,12^=N35.38,12^9N379,64.57,12^9N313^!Mp8,12^9Jt79,63.11,12^:Mg6^!ME9,12^9Mg75,61.96,12^9Mg70,6^!"U12^9Mg34,62.44,12^!37Open^!Ek|c#pEquipment Boxes|r o^"!>ground^0d@^*e-d Good^.ZC2,^",k^=k!94,57.33^9i394,57.33^<i68^!f103^<i625,55.7^:gI28.40,56^<hB27.68,57.1^;ib8.29^!fY^:h@28.25,59.4^:h@28.80^#VQ^;i529,59.4^>ib7^!gN3^4f*^&<G Spid^!kJ^)'F80,1,6^"Yk^"!'^&<G Spider^@'5^""d8.2^7-D27.86,58.9^;p1^""d8.2^>%E2,59.0^;%E7^!)y0^<mN27.1^!n!1^;p17.30,57.9^;%E6^!&D6.42^<#z51^!%v^#!d^.!2^&<G Spid^"kjclos^%i; cave entrance^)'F80^%b4^"!'^4'A^%!;with nex^5L-26^#)240,15^9"|31^!tw0,3^!bJo inside^&!O^@'16.31^!tw^:"}31^!tw0^9c\25^!tN9.55,2^8"P5^#ft33,2^8"P4.18^!e'7,2^8"P3.23,59.91,2^8"P3.8^"*'6,2^8"P4^!*P9.54,2^,")^1!oinside^&!O^,!=^#t\^A'{^'IQ^74i^%I!,^!HKReturn to^)IG^#&B^!;o^'IQ^74i^&I!^`b~^#J2^)b!^"?H^%?j^3IP^%:!^/Hj^#&B^!;o^!!TWebH^76T^%Gm,^bK)^&Iu^%:K^"HK^%:<^1H>^&HT^!aq^#HEThe Scarlet Crusade^&#g$#/M`^'K"639^'dl^%j>^!jC^>m8$"VlH.collec^"i515,383,1^(Vl/^!jC^Qj6^'K"^!%J^-o51^"%G
#requires^(*3^:Ea6^!Ba8.74^7@g6^!Ba8.74,2^73%36.46,69.49,2^73%36.85,70.02,2^73%37^!')9.58,2^73%38.05,69.79,2^73%37^!_;9.22,2^73%38.03,68^!0*^73%38.49,68.28,2^73%38.72,67.07,2^73%38.59^!Y-5,2^73%38.6^!si^<!t7.6^!,z36^<&!9^!M43^;">^!Be65.4^;#5^!%`66.5^=#`45,67.9^;!G6.9^!"o16^"!F^(4P^%-zInitiat^!En^#_ye^&-zonverts|r^0EZir^%EE^!-vArmban^!E3^%wUn't k^%4MMeven Korgal|r yet^&wYTry to avoi^!_ve^%-zInitiat^!Enif you can as they have^#)`5843^'ah Armo^")6w(slows^"n|attack speed)^"w6^#39/^#WC^(9v1^%?t^-"5^"9g^,#b^:g>6.69,61.67^*%/amuel^&#Nhi^"#B^!#6amuel's Remain^#EK^#.w6333,1,6395^%?tSamuel Fipp^%QU^E?J31.17^!'|8^=8h^68217^!'|8
>>Click^!K|^%yAGr^"!h^*Kc^(9y6395^%Jv^\0N^%{q << !^#.O^\0N^&!w^%l(^&s{^)u1^#:p63^+ao^%#5Last Wi^(4E+Novice ^"!w^7#h^+m1^4#g^(~n^%:C565^):9In Favor of^!s0ness^)u1^&jq^/s.^Iu1^(u1^"%isticky^(>YrletC$"<<+^!:9^%:b^2:-^&:B^)k_The Red Messenger^9?l$"e?;^,9[^=#(6.50,68.82^),m^!/n^.,Y^(YK^)!D Document^-QU2^%+v^)/n^:*d^(od^p"P^*B{The Red Messenge^(qc8^!j[^#(%Vital Intellige^!S/^8'f^:?=^!T#62.99^7,94.0^"La^:[@35.3^!TH55^9TA36.83,5^!8;^8T@37.76,59.3^:U93^!T#62.99^9TA$)=>U^E)Yxp 5+235^!_Nrind to 2350+/2800xp^:.p8.2^!++77^_.ECalv^"U.^#-,8 >>^#,{A^"PI's Dea^'TUCalvin Montagu^%_9^0<Wsubzone 159 >>Travel to Bri^;;f60.59,51.77^_.EZygan^*tE^!-#^%-G^A,sZygand^ByV61.15,52.59^O#*|c#b^#"O|^!CCfMrs. W^!#%s|r|c#b. Buy ^%S\41^"SPWeighted Throwing Axe^)S3er^)C-29007,1,847^!Bq^#!kMrs. W^!#%s^"PlStat 18,QUALITY,<7^"PlStat 18,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<2.9^C!Q0.12,53.4^`|,Oliver^274trash. Sell^"E>weapon if it give^!E? enough ^"}4for a^"Eg641^!E\Stiletto] (4s 01c). You'll come back late^&K}d^!Lph^"m/^!!lye^'B.^""W Dwor^)%I6^4%U6^@%<3.3$"(#q^/'?^%"W^'&|a^%Kb^/!S^5Z*2494^/&(^""W Dwor
.^"!g<0.0401^)%I6^4%U6^@%<3.3^,#q#optional^,+%Claws
+|c#w^!zs th^%Kc^<&i
.use^",6^)`m^#,5^}+m^P!y^/%"
.use^!#P^)`m^"#O^v"|^;f>$"n*P32^"#}Gladius] (5s 36$"_.>7$"*#V^J+K^.!8^7*g88^F*G536^k%I7^.#V^Q&T^-#`^%+o88^++e88^m+Q^'!kMag^8:G97,52.4^b>bin^'Zzsecond floor
.train 14^!J~Train^"!'812^"aaireball]
.train 2136^"<jin^"!'807^"aaire Blast]^(=Lin Firesong^E&?1.8^":+3^`LCustil^!;@rain 3127^"<jin^".G269^!#.Parry^'"|^"!F de Mon^))d^"bK^@@F7^!"40^`ZGMario^=%6757^+#o6189^"1uinister Strike^'"|Marion Call^))d^"bK^(tb^7"O56,52.6^`S;Gina Lang^4%5^&ua^((#3738^"'primoire of Blood Pact^7>H16321,1,40^!1I^&//^2\s^&"O^%%i63^!9N^G#k9,52.3^PEn^)"_Rupert^'(76^#f,^(%U9^"*&Shadow Bol^!)s^#*n54^-%[26^!!sLife Tap^'%3Rupert Boch^)#{2^H#l9,52.3^PEn^)"_Rupert^'(76^#f,^(%U9^"*&Shadow Bol^()sRupert Boch^:HB1.71^!&s^`_qInnkeeper Renee^(Mf8^(MU^-P%home >> Set^";>Hearthstone^&O(^0jgInnkeeper Renee
.bindlocation 2119^,ik^>j<61.9^!#k19,6^6SD61^!\W2.31,6^6SD61.5^!2S1^`#eBeryl|r upstairs^&Md^%k/^%MQ^1j}^)k80^(aBGar^!cb^)jt^&0|05^"ap^'0j92^",%Lesser Heal Rank 2^'&22^.1A98^")\Power Word: Fortitud^(1q^)pU^!#-^)!w^!<O^&!9^(.0$%;&1^0!498^")\Power Word: Fortitud^(1q^)pU^!#-^)!<^(.0$%p&1^C+'$%>%~^5&G^,%~^1c%^;=:72,8^:#}8,5^!mW8 >>Exit^!9JIn^"p;^>%z59.18,46.49,^!#O^&hUward^!%EKe^!D;isOnQues^"#T^."osticky
#label Kel1^4!859.18,46.49
.cast^&(M|c#wCast^%Iv^8(9 |c#w^!B)|c#fKe^!D;isOnQues^"#T^."osticky^(|IKel1^G"`59.18,46.49
.cast^&,||c#wCast^%Iv^;,f |c#w^!B)|c#fKel|r^C!G59.18,46.49
>>^!(*and then^",Ofy^!%EKe^!D;^&{#5650^(KuDeathguard Ke^B"phs >>^#<w^'nl^/<:,1^&o'skip 15^'\z$#=-b^!*l^%+9^P*`^2!6$"!)e^2!6^!"ZUndercity,65.87,1.48,1^'s.Und^(!A2,5.44^,!0^%!A2.76,11.02,12^)!-^#!A54.67,11.25
.^!utSilvermoon City^!#dake^!!oOrb of Trans^&'Tto Silvermoon City^<!gSilvermoon C^!!>2.89,31.20,20^&!-Silvermoon City,75.63,58.34,20^&!-Silvermoon City,73.22,59.91,20^&!-Eversong Woods,56.43,49.91
.^!utEversong Woods^%!wSilvermoo^%!h^"-7SilvermoonFP^#!+Eversong Woods,54.37,50.7^`Q8Gloaming|r
.fp Silvermoon >> Ge^"(o^-&zflight pat^'P(Skymistress ^%!@
.is^!1iAvailable 846^"h`^4"H0.34^!"-^`\*Jaela^)}u47^!KE^#6ZThe Dead Scar^'J~anger Jaela^)Jh^,"A46.68,49.10,4^*4" Falcon^!l,Square
.is^!1iAvailable 8463
]=])
