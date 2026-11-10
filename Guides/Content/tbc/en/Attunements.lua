-- Tempo Suite · guía de subida de nivel. Licencia: Guides/Content/LICENSE.txt
local _, TS = ...
if TS.Guide.lang == "es" then return end
TS.Guide:Add([=[

#tbc
#version 7
#group TBC Attunement Guide
#name 1. Karazhan
#guideKind attunement
#title Karazhan
]=], [=[
step
#optional
+|c#wYou must be at least level 68 to begin the Karazhan attunement questline|r
.xp >68,1
step
#label Deadwind1
#completewith Kara1
.goto Deadwind Pass,42.88,34.52
.zone Deadwind Pass >> Travel to Deadwind Pass in Eastern Kingdoms
step
#requires Deadwind1
#completewith Kara1
.subzone 2562 >> Travel to Karazhan
step
.goto Deadwind Pass,47.0,75.6
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |c#fArchmage Alturus|r
.accept 9824 >> Accept Arcane Disturbances
.accept 9825 >> Accept Restless Activity
.targe^!!j^*"4^#%;^*#}PondReading^5#<710,78.267^(#i837 >> Go dow^"'Istairs into^!'HM^!%J's Cellar^#%;^&(%^+#~Reading2
>>Kill^!'H|c#eGhosts|r surrounding^&#J. Loot them for their |c#lGhostly Essence^!"(^%#}^!!I,1
.mob Unliving Caretaker
.mob Damned Soul
.mob^'!:Shade
.mob Wailing Spectre^*&vPondReading^5&G910,78.275
.use 2447^!!u|c#wUse the|r |T134075:0|t[Violet Scrying Crystal] |c#wwhile standing ^"-A|^!%&pUnderg^!%K^!"M^-#k4,2^#*8isOnQues^"(p^3"A3.75,70.74,20,0^6"A9,73.44,20,0^3"A6.84,74.90,25,0^3"A5.84,78.04,15,0^3"A8.74,78.87,10,0^/*`|c#wHead back^!%dway you came from to exi^!%5^-&F. You will shortly enter another entrance^1&Oallar again|r^&&yskip^!&n^&,n^*&%next^3"A8.887,78.88^)*a^0&l^""iset of^D,Q^")M^&+n^1!d54.56,82.09^7%w53.200,90.211^g(vnext ^""U^0'qWell^/'W^&2hoo^30/55.09,74.81^4%J53.20,90.21^7%J88^"!F^8&f1^"(~^4%J55.09,74.81,7^5&>53.20,90.21,7^6&>8.88^"!F^8!F^("@^!!E$#71Y^884^}5iturnin^&4`Turn in^34Mturnin^&41Turn in^14!^'476^(4,Contact^"*@Dalaran^J3k^".j^!.;Alterac Mountain^,=bAlterac Mountain^#!6^"%8Alterac Mountains,15.6,54^j#zCedric^+##^!!s^%"<^3!f^'!~9^(!qKhadgar^/!NCedric^1!5^".j^!.;Shattrath City^+<JShattrath^)<4Shattrath City,54.751,44.322^_#wKhadgar^+##9^)"@Khadga^):u31^(!qEntry In^)B5^%#{^%!@^/993^%+0Terokkar Forest,39.634,73.553^'46378^!!M|c#wFind a group^%,s^!+`ow Labyrinth dungeo^!!ETerokkar Forest. Once^!6Jhave f^!16a group, ^!#D^&3_Shadow Labyrinth|^#3D^*9431
>>|c#wAfter^!6Jkill^!-DMurmur|r, ope^"3{|c#p^#)W^!%Siner|r o^"3{^#18to spa^"3|^"1DeFirst Frag^!DzGuardian|r^--OFirst Frag^!DzGuardian|r^#-!it^%,s^!,hFirst Key Fragment^,,O31^%,>First Frag^!DzGua^!"#$#-*U^"(#^%(>^2's^'(-^!<\^#'{The Second and Third^&!.s^2'_ << !Druid^1*O^!KSNOTE: To ge^!7BArcatraz^!#e^!KI^!%cpurchased fl^!7Ytraining as well as a fl^!7Ymoun^#+B^"%=moon Valley^!;%^!#`riding,2^"26^%)ddowmoon Valley,37.6,56.0,0 << Alliance^6!Q29.2,29.4^"!/Horde^&#fBrunn Flamebeard^)!-^&#fIlsa Blusterbrew^)!-^&#fDama Wildmane << Horde^&#fOlrokk << Hord^#77>>^&QLnow ru^"*'Steamvault^!#|the^&"w. It does not matter which^!"mdo first
>>^!+kinside ei^!?g^#,,^?*J^))v^"):^@)Y^6).^)8k^!(f^#%%^+(Y^!#||c#l^"#v^9(Y2,1^+(I2,2^"(8^#"#^/.'^!!&^+*p$#7-|^"U1^#+W^=+#^'+:^):UT^)EETouch^33V^'Om.is^!0vAvailable 10284^,YMnow ^&!6the Black Morass, however in orde^!#.^"GUthe Black Morass,^')h^&!6the^"Wd Escap^#H2Durnholde by^%!A^!/@he Old Hillsbrad^)7}Caverns of Time^36|6^%9(anaris,57.270,62.872^(K{300^:8M^)!Y^%*N^J7`^)!Y^%6|>>C^5"8^#6cEnsur^"7Yar^(Qabe^!*[|c#fMedivh^!5{^)7Zkilled^#5ZAeon^"A_^)(.6^%H_^\&%Medivh^+%8^*=G^1#>^'#U^!Kl^&abturn^!co^,B\^"!i$#.-1^!!&^'Fkturn^!co^/?z8^,*?^#OIEy^'2"^-?:^!&zTurnedI^!!W7^")BCongratulations!^!TUare^!)4^"fZd^!&,^%72|r
]=])
TS.Guide:Add([=[

#tbc
#version 7
#group TBC Attunement Guide
#name 2. Serpentshrine Cavern
#guideKind attunement
#title Serpentshrine Cavern
]=], [=[
step
#completewith next
.goto Zangarmarsh,50.37,40.90,20,0
.goto Zangarmarsh,49.018,35.631
.subzone 3717 >> |c#wFind a group for HEROIC: Slave Pens in Zangarmarsh. Once you have found a group, zone into the Slave Pens|r
step
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |c#fSkar'this the Heretic|r
.accept 10901 >> Accept The Cudgel of Kar'desh
.target Skar'this the Heretic
step
>>|c#wFind raids for both Gruul the Dragonkiller and Karazhan|r
>>Kill |c#eGruul|r. Loot him for the |c#lEarthen Signet|^*!_Nightbane^6!IBlazing^%!)r
.^%'l^"#6,1
.^%'l^"#6,2^""H^d'W^""BReturn^<#a inside^0&E|r
.turnin^'#6Turn in^Z#&.isQuestTurnedIn^"#6
+|c#wCongratulations! You are now attuned^!!=Serpentshrine Cavern|r
]=])
TS.Guide:Add([=[

#tbc
#version 7
#group TBC Attunement Guide
#name 3. Tempest Keep
#guideKind attunement
#title Tempest Keep
]=], [=[
step
#completewith next
.zone Shadowmoon Valley >> Travel to Shadowmoon Valley
step << Alliance
.goto Shadowmoon Valley,36.368,56.953
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |c#fEarthmender Sophurus|r
.accept 10680 >> Accept The Hand of Gul'dan
.target Earthmender Sophurus
step << Horde
.goto Shadowmoon Valley,28.489,26.573
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |c#fEarthmender Splinthoof|r
.accept 10681 >> Accept The Hand of Gul'dan
.target Earthmender Splinthoof
step
.go^2#?42.190,45.060^k"zTorlok|r
.turnin^'%;Turn in^1!a^+&wturnin^'!qTurn in^1!a^(#L^&!y458^(!kEnraged Spirits of Fire and^"!A^2!ITorlok^#!*use 30094 >>|c#wUse the|r |T135462:0|t[Totem of Spirits] |c#wand kill|r |c#eEnraged Fire Spirits|r and |c#eEnraged^"!A Spirits|r
>>|c#wEnsure you kill them while they are beside the|r |T13546^4"n
.^%-b^"%1,1^7'w5.8,47.6,70,0^6'w51.6,53.8,70,0^7'w7.0,41.6,70,0^7'w5.8,47.6,70,0^6'w51.6,53.8,70,0^7'w7.0,41.6
.mob +^1!}
.^%-b^"%1,2^7'w5.8,47.6,70,0^6'w51.6,53.8,70,0^7'w7.0,41.6,70,0^7'w9.2,36.6^7'w5.8,47.6,70,0^6'w^O%P^4!8^(!n^*#{^()?$"N.(^#+6^%+i^@+(^'+?^*15^0+(Water^>*b#loo^8.#7.6,29.8^8!<50.2,23.8^8!<44.7,34.1^;!?44.6,28^>),^&"8^:!>46.8,23^>(:^&!o^:!>52.4,27.4^#!?^v05^!#&$"4.o80,1^"&|^%#9^!#&$"W&g^+8W^7*I^(*d^):t^0*IAi^F*2li^1?\,59^!'3.2,62.4,63.6,65.0,61.8,64^".(6,58.8,54.8,62.4,62.8^7&`8.8,54^=&g62.4,62^=&g65.0,61^=&g64^".(^<'262.4,6^?'49^!'3.2^~&:Ai$"6+71^-)zAi$"Z)d^*=~^%!)^-'6^&'V513^('IOronok Torn-heart^?<p^5"E3.91^!-<529^_)-Oronok Torn-heart^*(4^##4^%#a^0#&^(#=4^(#1I Was A Lot Of Things...^&"p^/#&^@5q51.8,18.4^;:F1,15.4^9)E5.0,14.2^9)E3.8,17.7^;:F8,18.4,6^<:G1,15.4,6^:)F5.0,14.2,6^:)F3.8,17.7,6^((|462^#(lSt^!Cfn top of the small plants on the ground^!6qus^%'32161^!''^"!?'s Boar Whistle^".0to have a nearby Domesticated Felboars dig out^".!l^("HTuber^'-dIt is very important^!-Pdo NOT^"-Lany Domesticated Felboar^"-dLoot^!!J|c#l^("HTubers|r that appear^-!Mf^!3L^(,`514,1$"O)G^!'A^%'k^7'5^('L5^('@A Lesson Learned^`&z6.5,14.6^9)W7.6,18.6^9)W7.2,21.3^9)W6.5,14^>5E7.6,1^>@'57.2,21.3^<5C8.5,1^&74>>Click^!4%Ravenous Flayer Eggs|^-%[to destroy^!3L^#&}Be aware^%(jelit^!(=c#eRavenous Flayer Matriarch^"':w^!%gpatrols^!%Varea|^-%E5$"Q%4^!)?^%)p^/)3^()J9^,[-Cipher of Damnation - Truth^!.bHistory^,"i9,1
.skipgossip^=)"$"I"M9^-W1Cipher of Damnation - Truth^!.bHistory^))L2^)?_Grom'tor, Son of^#(w^))L27^))>r'tor, Son of^#(w^))L46^()>Borak, Son of^#(w^=)"^8L\576^!KG14^_%a^4"`^+#i^""m^%#Q^A"`2^B'H^%"`'s Charge^&!A^5"`^!!&^<M~5.98,28.7^98#46.1,3^?TN7.6,31.9^AKm6.0^>WZ5,26^%,K>>Kill^!*ECoilskar Nagas|r. ^%2Bm for thei^"9H^&!;Chest Key^"8BOpe^"1!|c#p^&!;Ches^!cIuntil^!8ol^#!(^!84First Fragment^%0N^0%W^-/`22^%Df^&!;Def^!Ak^"Dd^&!;Muckwatcher^"Dd^&!;Myrmidon^"Dd^&!;Siren^"Dd^&!;Sorceress^"Dd^&!;^!Kfkeeper$"V'~^!%j^?*K^0%@^(%v^)B<^80Bhe ^,&uRecover^(:u^:+%^5#M29.617,50.397^_#(^2/%^,"*^!/1^&3k^=/#2^)kGDemonic Crystal Prisons^&+.^3/%^:#S28.005,47.568^)(FPainmistress Gabrissa^&(,her^%'|^"'prystal^!P`Key^.&G^!gqmob Painmistress Gabrissa^;#T$"5&i^*eM^[#misQuestTurnedI^"%T^7Vp29.539,50.5^[P(^#".f^"Nd^!N[^!#H^*v;53^)5;Lohn'goron, Bow^%,p^0N2^"Nd^!N[^!#H^A0t30.2,56^:c232.0,50^:J(27.2,52^:Ef^'!m^:4}^'!E^:4}27.2,52^,4T^##LeIllidari^/42|c#l^>"u^-(n37^%(ZIllidari Dreadbring^%1eIllidari^!(Qlas^&1fIllidari^#!4stalk^%1eIllidari Shocktroo^>0`$")%<^'&k^"#&^%&Y^@"u^(@o^)pi^74'^"!j^/==^3)F^9#),57.5^#HfHead southeast^'a_^4!{ follows you, walk a^#H}his^!Gj^#97he summons^#HFVeneratu^"GoMany^!9\^&/[Veneratu^"GoMany^'/;i^&:&^"P9econd^Q8v4^&j)Veneratu^"GoMany^<)O$"K#)^"(C^?;H^.'y^((M^)H<^;:T^-#q^/:&^K"i47.557,57.178^_4<^1G)^+!/^"G6^%(~^3G)^((M^)0Q^"U'stleheads^"yQg^+ak^2G)^AC?3.7,53.3,55^9AJ2.4,58.3,55^9AJ3^!d#.7^<!@6.1,59.2^"!@^+`|pRotten Arakkoa^2Vg^'V>careful becau^"oKy can damag^"nFupon^!Eding^.*J7^%U+#^%*Fwith next
.zo^"t<ttrath City^!#Yravel ^"!7ttrath^,&6ttrath City,63.944,70.02^`%gTobia^"*(Filth Gorge^-(7^*/-^:"{^'#55^-.IBundl^!V0Bloodt^""v^&"\Tobia^"*(Filth Gorg^%0h^9%k^+'a >> Return^#%6^+'a^"!'$"K,,^"!s^)-{^5!a^'!~7^*!qo Catch A^)"<^A)W^0%j^5'i8.959,57.495
.cast 370^&ik^+vH365^"h{^3!a^#u~^"':end^%0ebridge^!"\imer 78,To Catch A^)"< RP^%oq616^<',^+"Y^"oo616 ^(7LEnvoy Icarius|r when he becomes attackable^57-tormrage Missiv^!!E^),"7^&62Envoy Icarius$"Q',^"#w^&%I^2!6^*%'^)[5^!2i^'"mShuff^((F^W/J9.6,60^:@F^!\(66^:Fp44.4,67^:Fp^!\(7^;!?^'!E^?\E66^=EU44.4,67^=EU^!\(70^0[*Eclipsi^!=q^7ZbArm^":3^*&+6^&%zclipsion Archmage^#%wclipsion^"(v Knight^#%wclipsion^"(vwar^&WTEclipsion Centurion$"S%c^*<}^5)m^(*)^)<IWhat^#I@n Wants,^#I@n Get^E<&^00Q^%/t96^3/i564^"/L^!#>Elf Disguise]^&-i39^<"W6.458,71.944^&-i39 >>^+\Nand Commander Ruusk^&|1Ensur^"8c^!|z^(/\564^"/L^!#>Elf Disguis^#/2^/Bo7^!JA^0mOGrand Commander Ruus^<V,$"4"8^*<T^B'~^((8^)`Q^7F3^!!D^/L~^V0/^#@Q.8,6^9,n65.8,59.8,6^,,CRuu^"S)Darkener^6J:Thir^EIy^!%)eRuu^"S)Darkener^#yahits very hard. It is recommended^!#z^&#9^!K6^!')a full^!?yp including a tank^!<7heal^"<h^*#9^&\9Ruu^"S)Darken^>f;$"3)?^*bD^G'7^('N^D}0he ^,#l^/Kh^7&a$"H{m^"iy^@z8^;iK^'Bi^*u-^YL;^''9^!&D^C!g^7%v^'&O8^@-k^=~L^83b23^%3AChanne^!(w^#1<4423^!11^4!_^"0vfor 20 s^!!<s to^#YP^#YHCyrukh^#Gprelord|r^&2057^<(h3.249,44.83^'2157^)@oCyrukh^#Gprelord^&*gCyrukh^#Gprelord^%*Ias 369k HP^u*4.^!&tNPCs will also assist you^-/=8^&/,^0"B^<#I2.190,45.0^[\l|c#fEarth^!!kr Torl^--E^"'#^<'s^&&YEarth^!!kr Torl^99o^fQ554.751,44.322^_*qKhadga^+lF88^-wDTemp^#}y^&&YKhadga^-.n^*"v3.99^!"d743^`w&'dal^*%h^#!a^)%P^*!K^(!j4^)!\rial^%71Naaru: Mercy^*!l5^)!\rial^%71Naaru: Strength^*!l^*I9rial^%71Naaru: Tenacit^'!AA'dal^"!0^"+zYou now^&=O 3 Trial quests^!(&se quests all require to be^&(fd^#hPrunning^!'>dungeons on HEROIC difficult^"g:|c#wThe dungeon^!h( must^'(fare:^""{ered Halls, Steamvaults, Arcatraz^!.0t^&G- Labyrinth^!!zC^%!U^,!G^!.Tin 55 minutes after killing^!/k^"BIWarlock Nethekurse|r. Y^%!ak^)ud^)!Gnd Executio^"<V^/UE^#!k^!.Ti^"bWtime limit^4=VUnused Ax^!U`the Executio^!<V^)=zWarlord Kalithresh|r i^"bW^(!6^,=V|c#lKalithresh's Trident^+m8Murmur|r i^"bW^"-# Labyrinth^,=V|c#lMurmur's Essence^!!zC^'.ce^&!*. ^#CZ|c#fMillhous^!kaastorm|r stays alive^#'(defeat^%):final boss,^!"\Harb^!{: Skyriss^,3V884,1^*3T885,1^*3T885,2^*3T886^%gM$":-~^!,2^&,W^7,%^(,j^!+Y^&,W^:+J^(,j^+M3^:*p^(+-^*8|^1,%agtherid^(1*^**H^'"bagtherid^.Hp8^!3E$"?&G^+7E^O"'.isQuestTurnedI^""u8
+^!=fongratul^!7&s!^!,Jare^!0-attuned^!)#The Eye:^(2Dep|r
]=])
TS.Guide:Add([=[

#tbc
#version 7
#group TBC Attunement Guide
#name 4. Mount Hyjal
#guideKind attunement
#title Mount Hyjal
]=], [=[
step
#completewith next
.goto Tanaris,65.669,49.940,50 >> Travel to the Caverns of Time
.subzoneskip 1941
step
#loop
.goto Tanaris,58.86,54.22,20,0
.goto Tanaris,58.21,54.79,20,0
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |c#fSoridormi|r
>>|c#fSoridormi|r |c#wpatrols slightly|r
.accept 10445 >> Accept The Vials of Eternity
.target Soridormi
step
>>Kill |c#eLady Vashj|r. Loot her for |c#lVashj's Vial Remnant|r
>>Kill |c#eKael'thas Sunstrider|r. Loot him for |c#lKael's Vial Remnant|r
.complete 10445,1^.!32^#&f^Q'sReturn$#V'4turnin^'#MTurn in^K#=.isQuestTurnedIn^"!)
+|c#wCongratulations! You are now attuned^!!QMount Hyjal|r
]=])
TS.Guide:Add([=[

#tbc
#version 7
#group TBC Attunement Guide
#name 5. Black Temple
#guideKind attunement
#title Black Temple
]=], [=[
step
#aldor
#completewith SeerUdalo
.zone Shadowmoon Valley >> Travel to Shadowmoon Valley
step
#aldor
.goto Shadowmoon Valley,62.648,28.445
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |c#fAnchorite Ceyla|r
.accept 10568 >> Accept Tablets of Baa'ri
.target Anchorite Ceyla
step
#scryer
#completewith SeerUdalo
.zone Shadowmoon Valley >> Travel to Shadowmoon Valley
step
#scryer
.goto Shadowmoon Valley,56.258,59.586
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |c#fArcanist Thelis|r
.acc^"%<683^C%3^+!6^*&o#loop^9"D0,37.1,0^7"D9.0,34.9,70,0^9"D0,37.1,70,0^7"D9.1,39.3,70,0
>>Loot the |c#p^"#z^#%) Fragments|r on the ground
.^%#G^"%9,1^,#Wloop^7"D7.6,39.2,0^7"D7.6,39.2,70,0^7&c0.8,34.6,70,0^7"D5.8,39.4,70,0^7&c0.6,38.2,^i%8683^&#D$"B,\turnin^'+/Turn in^1'_^'+571^('iOronu^!#cElder^C*h$"<)9turnin^''oTurn in^1'_^('v4^('iO^5#d^8-5^8)Y191,32.877
>>Kill |c#e^!#e^''Cbalcony^+*J71,1
.mob^.#f^C#97.191,32.877
>>Kill |c#e^!#e^''Cbalcony^,'34,1
.mob^.#f$"S&}^"#s^%!U^.#e^(#~^)!.The Ashtongue Corruptors$"q#S^!#>^?#f685^J#=^P)G49.887,23.012
>>Destroy^!#Vtotems protecting^!'2Lakaan|r. ^!'6and loot him for his |c#lMedallion^&/4|r^,(<4,3^"&`Lakaan^B&G48.289,39.564
>>Destroy^!#Vtotems protecting^!'2Uylaru|r. ^!'6and loot him for his |c#lMedallion^&/4|r^,(<4,4^"&`Uylaru^C)91.164,52.840
>>Dest^;##Eykene^i%_^#,TEykene^C#b57.083,73.687^#!(^;##Haalum^7"Y|c#lHaalum's ^B"52^"!jHaalum^F-f083,73.687^#!(^;##Haalum^7"Y|c#lHaalum's ^>"5685,2^"!jHaalum^D)O$"A(8685^3&l^<!A$"A*<685^2(p^<!A$"A,?685^P*t$"/8(^*4'^73I^(6O^-3VWarden's Cage$"q5}^!3V^&<A^63H^(3d6^,3UWarden's Cage^a;Y328,49.5^!9A^Z5)Sanoru^,'J^.#J^,"c^'#"22^("sProof of Allegianc^'"TSano^E*~^l!pSanoru^,#[^!"t^)#E^,"c^'#"22^("sProof of Allegianc^'"TSano^&*~^=JB02,48.7^:Lh6.35,49.98,5^:I&7.02,48.71,5^:I&8.09,49.78,5^"H/^&?lZandras|r
>>|c#eZandras|^!5iwpatrols^!04rooftop upstair^!*V^)/222^%3-Zandra^#)6$"=&N^"#\^%%(^2#M^(#h^)Y4Akama^4#:abel^)W;^8&M7,47.80,2^<"+7^!!f50,1^<![110,48.184^`+Jkama|r
>>^!*k^"!/^!'Wis further insid^,*p^,%T^*QL^##f^&%!70^)2SSeer ^##=^%/B^!#e^"#M^*`>next
.isOnQuest 10705
.sub^!`&384^!+#|c#wFind a^!TEp^!5Lthe^!/<traz. You must talk ^!`6|c#f^!#=|r inside^!'Jdungeon|r
.subzoneskip 3848^"#N^\!q^!#=^*%T70^*-VSeer ^##=^&%!70^)/eA Mysterious Portent^&#a^"#=^"#M^*`>next^9`(Return^8eV^B,a^<):$"n)q^)"f^*0y^3"&^("=7^-Knta'mal Terra^(0+^(&P^5)471.597,35.508^"'~w^!-u^!<!hre^![ge^(!<Soulstealers|r to mak^![ge^"!<lord Deathwail|r land^+[D^!("^&3m^3!O. ^!cg^%A@^#cblHeart of Fury^!!&|c#wIt is recommended you ^&3!this^"+0a full^#+Wincluding a tank^!AJh^!!h^,3&707^%2o^1!O$#m'`^!#9^*<(^-#(^%#D105^)6A^!"l's Promis^2)o^9.Gttrath Cit^/qSttrath^,%Uttrath City,53.98,44.73^`"\'dal^)!s^%!5^*3#'s Promis^()o'da^#%V^1.G^&1m6^"!d|c#wEnte^"'ESerpentshrine Cavern raid^(18defea^"i[bos^!G/eFathom-Lord Karathress|r, then^"1.^%7Jeer O^!Me who is located behind him|^#`W^_8)^'"4^(0994^-dFSecret Comp^"%6d$%c4G94^.JlSecret Comp^"%6d^(099^"7[^#('Ruse of^"7?^%Gi^2/huse 319^!7[^&-oA'lar^!<g Tempest Keep while wearing^"36T133132:0|t[^)Mbwl]^*1w946^&ue$%\'0^*6S^4!i^("%^)6#An Artifact From^!!bPas^':N^(!G^((+Rage W^!#(chill^"'wMount Hyjal^49>Time-Phased Phylacte^!8y^+'07$%g&~^*4K^8!N^(!i^)HDThe Hostage^!@F$#69P^%!;^)/5^#!(^!@F^*!E9^(!7Entry Into^!!NBlack^!-gl^F6u^u&>65.233,43.95^`\iXi'ri^'>kf^!>Mare in^%O*, ensure o^!Q*party members have turned in before ^"%/^%3Bnext quest. Auto ^#%/has been turned off^#-/is step^,%a^!%#^%%I^:#t^'%/85,^!~N^&LODistraction^!-/^+U%^!!<^L"Nc#w^0!H to begi^"E_RP^#;bay need to wait be^!NE^%-21-2 minutes^%o!^&Q=to ^!"kup. Onc^!-(^&Q=has arrived, follow^!-3and continu^!FTough^!#iRP^-,g^"l@skipgossip^,%1^HM8^u)&^(&@^+iM^6%H^'%e5^).%Seek Ou^"AD^/:6^)%(is^!VET^!&\I^!&:85
+|c#wCongratulations!^!##are now attuned^!"K^)%t|r
]=])
