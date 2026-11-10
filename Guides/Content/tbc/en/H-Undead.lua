-- Tempo Suite · guía de subida de nivel. Licencia: Guides/Content/LICENSE.txt
local _, TS = ...
if TS.Guide.lang == "es" then return end
TS.Guide:Add([=[

#tbc
#group TBC Guide (H)
<< Horde
#name 1-6 Tirisfal Glades
#version 7
#subgroup Horde 1-30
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
.train 3^!=v^!.g^"&B817^!&9Immolate^'&#^(!A^&"\!^#"Q !^I*z^>,0^g/,^q-(^A+I!^#"Q !^!()$#<*H^#;=^1I)^D9q4^":N^`-dArchibald^97k^#!GArchibald Kava^5*&ri^99f68,65.5^`-dDannal^'(M6673^*(@2333^!(/Battle Shou^(,<Dannal Ster^"'i
#optional^%+u^':w^%!)^&+}^'.:^%6U#loo^6F~1.82,61.4^8H#1.11,60.71,3^8-.2.07,60.17,3^8-.2.26,59.21,3^8-.3.28,59.53,3^8-.3.66,60.76,3^8-.3^!3q1.81,3^8-.4.21,63.05,3^8-.3.01,63.01,3^8-.^(!E3^"6l^&CdR^!"ucage Skeleton^,C5for their |c#lR^!"ucage Skull^!+z^%'z^!:I,1^"AiR^!"ucage Skelet^(-o^&"&^4S0^&Cd^&+0^#PA^(I?Wretched^%!)^:I,25^THh^""%^,!1^""%Wretched^#!)^)GP025^E5s2.23^!+)9^9U!$"[EE^)CH5^8C:.isOnQues^"@B^E5s^F32^%E_^fHS^&7v^#FH^%7e^.F:^5D'^@(n.cast 688 ^!#=wCast^##46218^!#)Summon Imp]^#/O^"/>^%`A^/.{^/I"^;.e72,63.9^:.<72,63.9^:V#30.69,63.8^:V#30.90,62.2^>VK3,61^%T}^8.9^!+d41^:VJ1.80^!1v3^:!>2.85^!1"^"[Q^5!92^!">3.5^"\j^5!93.4^"1#^;!j3.75,62.8^;!j3.5^!1#8^"[Q^5!93.55,64.57^:!>3^!+H4.9^#!j^(0G^J.K^(/P364^%/A+^.,y^&/N364,2^",h+^-,b^)Fc^,a0^2`y2^z.\33$"34%33^:"T$#K2T^'W"^<>{^4/p364^%2y<0.0050
.itemcoun^"0+<1^'/S^2"J^)@@2$#V2U^b&1^!)6^0%B^";6^h`O^%`n^%Jj^/Kc !^##s^fMj,^*Jo,^&`o^*Oh^s`\,^*Jo,^&`o^'U-^&VP^fMj,^*Jo^'":Dueste^##E^%.u^&S|^!SG^%<!^0S;^%P`095^(PSSimple Scrol^%e1^"LZ^%P`09^)PTEn^!zIed Scrol^!e1Rogu^'e[3097^(PSHallowed Scrol^!e1^%.u^%P`09^!kS^#PNGlyphic Scrol^!e1^*e`309^![t^%PNainted Scrol^+e1^%P`901^)wkattl^%;p^'D.^'OW+^3Om^iUY^?Pa^#'d+^,OL^@W9^#'W^##o^&'I^7#`^=`m^+jU^#!7^(*M^+jU^#!7^%).^'%&^%'Y^#%B^%'I^5%4^=e2^'%&^%'Y^#%y^%'I^8%i^%!8Dark Cleric ^#'p^)%W^9O<6.02^(%W$#v5,^?5@^#H,^7GJ2^!Vf66.6^7#72^!Vf66.6^:F229.4^![u7^:Ef29.60,64.0^:CM29.67,63.39^<Ee09,61.5^;Do0.97,59^?E=61,58^=Ae^!W857.7^;CM^!D&58.35^:Ab4.32,56.79^.A7^8~>Ragg^!,%^'!8^7ZI^&!: Paws^!(y^&!IDuskbat^)!1Mangy Duskbat^:ZLDuskbat Wings^%(ywTry to avoi^"!+Mangy Duskbats|r if^!D*can due to^"D5being much tougher to kill than^!!*Duskbats|r^+FI76^&F9^,!@^#ElRagg^!,%^#!8^)E~76^&EnDuskbat^%F7angy Duskba^"*s$&paA^)'P901^=d{
#xprate <1.5^*k9$&H&q.xp 3+940 >>Grind to 940+/1400x^)mH/^#<p^"!T8^+!L8^*!=!^#!0 !^#!(^?SGGhoul^+'G>1.49$&_'571^*'t71^>(;7^!ha^&'o77^k'd^O?u5$#"?=^"5EDo NOT go below 1 Silver^'Kb^.?l^IPY^({M^)<h901^.Oj2^"[b^zVI^'GF^#Lp^%G5$"GLb^%GD^"K,^)P#^%Jw^#K463^*OYMarla's Last Wi^(!h^NJg^%&@^EFJ^_%4^&PG
.train 58^"J'^!!.^!hFclass spell^'&9^0L[^)c}21$"F"S2052^!!&^!!.|T135929^!*(Lesser Heal Rank 2]^-!1^!!.^"t607^"t.^"&-Word: Pain]^&#4^0L[^)c}2$"F"S1243^!!&^!!.|T135987^!*(Power Word: Fortitude]^-!1^m%*1$"G';^%!)^m%*^'';^FV[^_"\^*c!^&!n7^,%i61^#{2Corru^!8P^'#b^(Uw^*2;^8Ka^#[N^_#'^'g[^&"31^"0{^'(Z846^!!qFrostbolt^'!b^%\Q^0E8^D1v^_&Neathguard Saltain^)3&xecutor Arr^"%g^'bq^!")^%eJ^"KBing Deathknell^:Q565.62^(Zheathguard Saltain^'a/^!?g^%0NNight Web's Hollow^77O1^!1Y0^'Uq+Executor Arre^,E9^"D[^@!l$")&1^7#c^>"1^8!E^&j`/^&k4^5!k42^!"a^`'zArchibald|r^>:{Archibald Kava^6:I095^*k8^(:;09^!cJ^">n^(*\^"k1^5!k6^![15^`'zDannal^)?J^#s/^%=N^*q~^&-b0^!&_^'-O233^"1~Charg^'4k7^-/c2155^#Bbnd^)1ennal Ster^46|^%"1^#}s^!-Oing^8}e^g!kDannal^)?J^#s/^%=N^*q~^%-b7^-/c2155^#Bbnd^)1ennal Ster^41E^#EF^5"(5^!gj65^_!cDavi^!*Q^'#N^*CO^-yD^&89^,;82090^!"hBackstab]^)"E4^("\vid Trias^,"8^G%v^g!kDavi^!*Q^'#N^*CO^-yD^("\vid Trias^1Ym^9P}2.37,64.37^9J+37,64.37,12^:fv1,64.39,12^:fv9,64.60,12^=ME5.38^<!D7^!!K5^;"<3.13^!T*8^<!o79,63.11^:!D1^!H91.4^;!p1.75,61.96^:!D1.70,6^!%}^9!C1.34,62.44^"!D>>Open^!K&|c#pEquipment Boxes|r on^!K&ground^0j?^*k,d Good^.bB2,^")<^=p~94,57.33^9o294,57.33^<o58^!l003^<o525,55.7^:tZ28.40,56^<uQ27.68,57.1^;vq8.29^!sj^:uO28.25,59.4^:uO28.80^#_(^;!?29,59.4^>vq7^!ta^#!A^.s3^&8b Spid^!qW^)"w80,1,6^"Y;^"nM^&8b Spider^@"e8.2^!sk2^7)u27.86,58.9^;w=8.2^!sk2^:tZ28.42,59.0^:!>^"!t60^<{V27.1^!|)1^;!i7.30,57.9^:!>26^!(o6.42^9!=27.51^!(A^#%0^A#[ clos^%vB cave entrance^-#5^@#"^%#3with nex^5K\26^#%c40,15^6!:26.31^!|(0,3^!a|o inside^!*0cav^";E^;"[6.31^!|(^7!;26^)"3^7!<5.6^!!C55,2^8!=5^#l:33,2^8!=4.18^!jI7,2^8!=3.23,59.91,2^8!=3.8^",J6,2^8!=4^!,y9.54,2^,%L^1%7^-!~^+#c^#{d^4#Dsoftcore^,#/^!#DWebH
.deathskip >> Die^!IDrespawn a^!00^"ajpirit^!W#^!cpor run bac^!79^)Hc^#6VSpirit^!W#^&#6hardcore^,#/^!#D^""\^57(^%N1,^!JSReturn^,!l^1<8^!>=^'Nd^77*^&N1^`h=^#OA^)g>^"Av^%B8^3Nc^%<K^/M{^#(b^!>=^!!&^""\^58q^%L+,^bKW^&Jg^%<z^"JS^%<i^!!&^,J@^&J\^!g2^#JLThe Scarlet Crusade^&!\$#/J)^'OC639^'l#^%qQ^!qW^>uK$"Vt_.collec^"pH15,383,1^(a#/^!qW^QqI^'OC6395^.pS1^"l#
#requires^(&Y^:D!6^!A!8.74^7?(6^!A!8.74,2^71A36.46,69.49,2^71A36.85,70.02^:!H7^!)E9.58^:!H8.05,69.7^;!I7^!fO9.22^:!H8.0^"!|7^:!H8.49,68.28^:!H8.72,67.07^:!H8.59^![S5^:!H8.6^!|!07^:!H7.6^!)C36^<!H9^!Kc38^<!H5^!.D42^?!H66.5^;!I7.45,67.95^<!H9^!&J1^##/^(9'^%0TInitiat^!JA^#g=e^&0Tonverts|r^0J/ir^%Iy^!0PArmban^!Ie^!,DwDon't k^%9#Meven Korgal|r yet^%,GwTry to avoi^!g;e^%0TInitiat^!JAif you can as they have^#,;5843^'i; Armo^"+pw(slows^"wMattack speed)|r^(Z#/^#V-^(8N1^%>L^%0TInitiate^"8@^&0Tonvert^"*6^6!:69,61.67^)9(Samuel|r^#J/hi^"J%^!Iwamuel's Remain^#D(^#+Y6333,1,6395^%>LSamuel Fipp^%P>^48"^"C}^U=b^Q<h^8C}31.17^!*e8^=;`^6:z17^!*e8
>>Click^!P[Marla's Gr^"%O^*PB^(#W^#!Y^!!>^_i`lreth^"#m!^#1:^_i`lreth^(mF^&uF^)v[^#7E63^+`IMarla's Last Wi^(0{+Novice ^"")^7%p^+oj^4%o0^!MA6.05^&<u565^)<iIn Favor of^!{Uness^*!j^%s,^/{S^I}V^(!j^#(:ticky^(A,rletC$"<>Y^!<i^%!K^2<[^&<s^)swThe Red Messenge^''8^1pp$"d;t^,=@^=&B6.50,68.82^)0P^!3Q^.0>^(a*^)#b Document^-Y32^%/Z^)3Q^<"n^&y:^p%n^*F`^0#;^&#P^!jH^##BVital Intellige^!Ql^8#(^GgB^!Sa62.99^7(W4.0^"L?^:[!35.3^!T*55^9T"36.83,5^!<1^8!<37.76,59.3^:\'^)"<^8!<$)=BJ^E)Yxp 5+235^!b}rind to 2350+/2800xp^+,S>1.49$,<,@^K-E125^*,o125^+,_^6%-2^!++77^_9|Calv^"e,^#8a8 >>^#8OA^"aG's Dea^'dSCalvin Montagu^%n/^vIU^%hCto Bri^Th+^"H"subzone 159 >>Travel to Bri^;G<60.59,51.77^_9|Zygan^!B~^&?<3 >>^%?.^A>VZygand^+g`^5"*1.15,52.59^O!c|c#b^#!-|^!PTfMrs. W^!!\s|r|c#b. Buy ^%cn41^"cdWeighted Throwing Axe^)cC^"Nl^%P929007,1,847^!P&^##-Mrs. W^!!\s^"a~Stat 18,QUALITY,<7^"a~Stat 18,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<2.9^+g`^7"*12,53.45^_!cOliv^"Nl^.Bytrash. Sell^"ZOweapon if it give^!ZP enough money^!GGa^"Zz641^!%GStiletto] (4s 01c). You'll come^"uJlate^&[8d^!\-h^"~?ough ye^'N!^"!< Dwor^)#/6^4#:6^@#!3.3$"("T^/&%^%!<^'%`a^%Z|641^!%GStiletto^7iD2494^/#i^"!< Dwor
.money <0.0401^)#/6^4#:6^@#!^/%P#optional^,/}Claws
+|c#wEquip th^%c5^<+d
.use^"+)^)n7^#+(^}*`#optional^,/}Claws
+|c#wEquip th^&c5^."p
.use^!"C^)n7^""B^i!m^)%P^;tg$"n)C32^"%aGladius] (5s 36$"_.'7$"*#>^J+432^"%aGladius^9*N88^F*0536^k%27^.#>^Q&<^-#`^%+o88^++e88^m+Q^'!kMag^8:G97,52.4^b@;in^'j+second floor
.train 14^!Z/Train^"!'812^"p8ireball]
.train 2136^"<jin^"!'807^"p8ire Blast]^(?)in Firesong^E&?1.8^":+3^`[Qustil^!;@rain 3127^"<jin^".G269^!#.Parry^'"|^"!F de Mon^))d^"o[^@@F7^!"40^`iVMario^=%6757^+#o6189^"1uinister Strike^'"|Marion Call^))d^"o[^#"\lock^7"O56,52.6^`cIGina Lang^4%5^!y%bBuy^((#3738^"'primoire of Blood Pact^7>H16321,1,40^!1I^&//^2l%^&"O^%%i63^!9N^G#k9,52.3^PEn^)"_Rupert^'(76^#t:^(%U9^"*&Shadow Bol^!)s^#*n54^-%[26^!!sLife Tap^'%3Rupert Boch^)#{2^H#l9,52.3^PEn^)"_Rupert^'(76^#t:^(%U9^"*&Shadow Bol^()sRupert Boch^:HB1.71^!&s^`m#Innkeeper Renee^(Mf8^(MU^-Q[home >> Set^";>Hearthstone^&O(^'w{/^&0*^#"AInnkeeper Renee
.bindlocation 2119^'w{/^%0*^%%:^:yF61.9^!#k19,6^6T~61^!`32.31,6^6T~61.5^!2S1^`#eBeryl|r upstairs^&Md^%z=^%MQ^1z.^)zF0^(nPGar^!pp^)z&^&0|05^"o"^'0j92^",%Lesser^!Ok Rank 2^',+2^.7:98^")NPower Word: Fortitud^(1eDark Cleric ^!"l^)!W^!<C^",'243^(.#$%;%p12^.7:98^")NPower Word: Fortitud^(1eDark Cleric ^!"l^&,*243^(.#$%l%p^G+'$%>%z^5&C^,%z^1c1^;=F72,8^:#y8,5^!o?8 >>Exi^"d)Inn^C%{59.18,46.49,^!#O^&hhward^!%EKe^!DKisOnQues^"#T^."osticky
#label Kel1^4!859.18,46.49
.cast^&(M|c#wCast^%J*^8(9 |c#w^!B9|c#fKe^!DKisOnQues^"#T^."osticky
#requires Kel1^G"`59.18,46.49
.cast^&,||c#wCast^%J*^;,f |c#w^!B9|c#fKel|^D5`59.18,46.49
>>^!(*and then^",Ofy^!%EKe^!DK^%"\^!#S^(L)Deathguard Ke^B"phs >>^#=+^(o~^.<A,1^&o7^!p\15^'_-$#=-b^!*l^%+9^U*`^%A+^+!5UCHome^)A/^+!5PorttoSilvermoon << !^>A+80^!wc6,2^!}Q^!o2Undercity >> Enter Undercity
.zone^!p\Eversong Woods^B#1^#"-^&!C,66.11,26.81^#!f^!"+^&!C,66.07,37.02^#!f^!"+^&!C,67.74,37.96,2^!./ake^!.nelevator down into^!.n^'!C^.#0^"-B^""m^#"-^&!C,67.74,37.9^`D\Norma^!yn^=C<^(!C^.B\Norman^,'h149^*Y,^@"`^#"-^&!C,66.07,37.02^#!f^!"+^&!C,66.11,26.81,2^!./ake^!.n^&&7^!f-up^#}U^"%`^?"&5.87,1.48,15,0^0)3^(!E5.82,5.44,15,0^0)3^(!E2.76,11.02,12,0^0)3^'!E54.67,11.25^#(Y^()=C^#(J^&!*Orb of Trans^&"Sto ^()=C^>(7^71;^()=C^!!?2.89,31.20^)!Q^()=City,75.63,58.34^)!Q^()=City,73.22,59.9^*'2^+(),56.43,49.91^#(Y^+()^%4o^(!}^)'h^'!,FP^4!n4.37,50.7^`aJGloaming|r
.fp^)"4>> Ge^":f^-%Nflight pat^'W;Skymistress Gloaming
.is^!7lAvailable 846^"nt^4!n0.34,50.7^`d=Jaela|r^&<p847^!QZ^#<_The Dead Sca^'NURanger Jaela^)P}^,!g46.68,49.10,4^*:& Falcon^!s?Square
.is^!7lAvailable 8463
]=])
