-- Tempo Suite · guía de subida de nivel. Licencia: Guides/Content/LICENSE.txt
local _, TS = ...
if TS.Guide.lang == "es" then return end
local faction = UnitFactionGroup("player")
if faction == "Horde" then return end
TS.Guide:Add([=[

#hardcore
#classic
#tbc
<< Alliance
#name 13-15 Westfall
#version 1
#group Survival Guide (A)
#subgroup Survival Guide 1-20
#defaultfor Human/Gnome/Dwarf/NightElf
#next 15-18 Darkshore
]=], [=[
step
#sticky
.goto Elwynn Forest,19.00,81.00
.zone Westfall >> Travel to Westfall
step
.goto Westfall,59.95,19.35
.target Farmer Furlbrow
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |c#fFarmer Furlbrow|r
.accept 64 >> Accept The Forgotten Heirloom
.accept 109 >> Accept Report to Gryan Stoutmantle
step
.goto Westfall,59.92,19.42
.target Verna Furlbrow
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |c#fVerna Furlbrow|r
.accept 36 >> Accept Westfall Stew
.accept 151 >> Accept Poor Old Blanchy^"#B#completewith SalmaS^.#=6.04,31.23,65^+'8Saldean's^!&Q^3#B6.04,31.23^-&[Saldean^f&ASaldean^(!q^)#mThe Killing Fields^"#B#label SalmaS^.#=6.40,30.50^_"fSalma Saldean|r
.turnin^#!gTurn in^-!W^#"}Salma Saldean^'!o8^>!d22^(!<Goretusk Liver Pi^"#C << Human^%#yLewis^_#JQuartermaster Lewis^!"W^""-Quartermaster Lewis^.#i7.00,47.17^&"U628^"'<^#"DReturn to Lewi^#%!^/#h33,47.5^'){^/*N^\#I^.*N^("W^#*j^%"E^9*Z.isOnQues^!*l^!!&^0#i33,47.5^'){^/*N^\#I^2#@^%.D^)(GThe People's Militia^#+#era^1*l2,47.6^'""Captain Danuvi^`,CCaptain Danuvi^)+N10^)(GPatro^"+0^*3(^((#requires^4&T4.00,53.0^a*Ncout Galia^#)_^#)0cout Galia^((|153^*0jd Leather Bandana^"%f << !^"'}^\!b^D"k^7#k^L"A^.#m2.86,53.71^_!cInnkeeper H^""&|r
>>|c#bBuy food/water if needed|r^!!mWarrior !Rogu^!(ac#bBuy food if needed|r << Warrior/Rogue
.vendor >>|T133918:0|t[Longjaw Mud Snapper] |c#wis very cheap^("\Innkeeper H^""&^13ybennytime
>>Open the |c#pSacks of Oats|r on the ground. Loot them for the |c#lHandful ^&!Z^"#gwYou can usually find^"!;near^!8D Fences or Building^!2c^%"- 151,1^1"4HarvestW
>>Kill |c#eYoung^&4/s|r and |c#eYoung Fleshrippers|r^0!Air^!!.Vulture Meat|r,^!!.Snou^!!Tand^!!.^!4%^!2ccollect 729,3,38,1
.mob +Young Fleshripper
.mob +Fleshripper
.collect 731,3,38,1
.mob +Young^&4/
.mob +^%4.
.collect 723,8,22,1
.mob +Young^&4/
.mob +^%4.^""4>>Kill |c#eDefias Tr^!"ls|r and |c#eDefias Smugglers|r^0!Air^!!.^1&s|r^-,\48.21,46.70,60,0^-,\46.74^!,K7,60,0^.,\0.74,40.07,60,0^-,\46.21,38.26,60,0^-,\41.21,40.75,60,0^-,\44.57,26.09,60,0^-,\48.21,46.70^-,\41.21,40.75^)'4^'"`^+"#^)'42,2^#"D^,!e^*'43^&"_^+"#^#"D^,!e^*<y^')%^,,[49.34,19.27^%(y|c#p^%@o's Wardrobe^&!Qit^!!D|c#l^%@o's Pocket Watch^.'|loot^7!{ from outside if you angle your camera correctly^&!2Be aware of^!(hBenny^"Ezo|r. He hits hard^*-464^3-#next$"y.v^49*0,13.5^4'\2.82,14^6'`5.83,13^5&352.36,14.82^3'96.86,13.53^3'9^<!A^="K^=!f^("+^)/1Riverpaw Gnoll^).sRiverpaw^"9a^:.TGnoll Paw^,#A0^&+"Riverpaw Gnoll^")tRiverpaw^"9a^5A;40,9.4^3"A52.13,10.3^3,U^""o9.4^3"A52.13,10.3^3,U^""o9.40^)/1Murloc Raid^+.uMurloc Coastrunn^<.VEye^+1930^*69^*""^"%2^/!e^3#{7.48^!'o8^3"N7.23,19.78^8"s33.2^4(O7.06,34.4^4347.23,19.78$"}+z^oW.^%!n^0Sn^%I}^!V-^%Gh^5\v^#AB+^-`7^:`\^#Mn^"Z%^%!)^.Yt^@\"+^,[Y^#a\om$"E"I^5\v^#AB+^-`7^:`\^#Mn^"Z%^%!)^.Yt^@\"+^,[Y^#;%^mU3^7\p^%"~^"ZN^%"m^0ZA.is^!TQC^%*&2^'"7^+[0^58J^8a!^p`G^"HH^#*mDo NOT sell ^!H?884^!H7^#-pEyes], |T135997^!H7^&ZA^"C`], |T134341^!H7^+ZAs] or ^"H?72^!H7Stringy ^)Cu]^(Gg^,`W^);i^&D{^-"P3.84,32.0^40.0.80,21.76,8^3>>47,35.35^2!9^)!h^1!8^@!D47,35.35^2!9^=!h4^!2135.3^4;*^'!C^)5A^#"%^"@D^<4gFlask^!0til^(ISOkra^*0'9,1^)4>2^&41^%4<814,5,10^&B9^#"%^"@D^53Z2.49,42.11,75^0!W3.67,46.07,75^/!661.60,45.55,75^/!66^!5h27.38,75^0!W4.6^!7g20^2!:49.09,26.92^2!:47.8^!"J94^5!:42,40.38$%OPe^n+~^3)?^825^%3I^*in^5q'^pp=^2n~^?3g^"n`^5o9^D3G^c"4^3j1^5hk^/25^(hw^#5e^*3@^7g@^ujs^Q#)^#gA^"{H^(mb^#T}Brotherhood^d""^0k|^4ly^0&;^'m%^%p2^*"D^5kN$"Fhn^&<!^!g8^'p%^8i4Druid^-"m32.6,22.6,3^02+38.8,18.2^2!?41.0,12.0^2!?47.6,9.0^2!?51.8,9.4^3!?^%!G^6!:^2`[0,12.^18E7.6,9.^18%1.8,9.4,0
.xp 1^!}OGrind crabs^*+cto level 16^'!jwarf !Paladin/Gnome^%;-end
.hs >> Hearth to Thelsama^"5p^!!ewarf !Paladin/Gnome
#hardcor^%'`Loch Modan,33.94,50.95^_#fThorgrum Borrelso^!"tfly Ironforge >> Fly to^'!5^&)f^/!N^+y+/^""u^#"m^*#H^.+J55,52.64^c"5^8!<^'!5^&)fTho^'#"!NightElf^#"S^&!4,55.093,58.269^_"5Nissa Firestone^!NaL^!#pup^"aB^"BL66^!A_First Aid]
.train 327^"Horain Journeyman First Aid^&)fNissa Fireston^"0y^&y&^%pJ^#"S^&!4,62.0,89.6^_"5Bixi Wobblebonk^!05^!"m2567 >>^""nThrown^&"PBixi Wobblebon^";i^'*E^%'j^-!~24.55,4.4^`%DBeldruk Doom^&OLrainer^'"s^"gmlass spells^&"PBeldruk Doom^&M<^'*E^&'j^5J|^'!w25.27,1^!bA^&,)^'!w24.35,11.90,10^#"svel towar^"O`Muiredon|r upstair^(/.^*'o^-!~23.539,8.3^a~y^%"N Battle^!!v^(VA1784 >>^);PTom^!m=Divinity^&9Y1785 >>^(9HTom^!m=Divinity^&%6^%"N Battle^",'^D":7^!FB2.1^`&UTiza Battle^!!v^(VA1785 >>^);PTom^!m=Divinity^',!iza Battle^",'^(H*^'!{39.553^!a[^!`&^Z!`Senator Bar^"5=^%*K^&=h9^*U*The Report^'%7Senator Ba^)!i
.isOn^!Y; 29^%d"ah^1*A800,75.500,-1^1*!200,74.600,-1^1(w800,71.800,-1^Y"Wa^!v8f^'25Auctioneer^!0<Buy^!e5following items^!J8instant t^"!Fs at Darkshore shortly. Skip this ^!&:^#tiwis^!6Gnot buy any^!"W^,T~der^"Tb^!"W13391^"TyDarkshore Grouper]^'H45469,5,217^*NN12238,6,1141,1^&!4Auctioneer Lympki^'-<Auctioneer Redmus^'1uAuctio^!!<Buck^!~Lzoneskip^(&[^"'U^+7T^-;lDun Morogh,53.5,34.9
.zone Dun Morogh>>Exit^(7t^/7Y^';l^60IDun Morogh,59.43^!tj5,15^+/Q^!%8Dun Morogh -> Wetlands skip spo^"q4^+7T^-;lDun Morogh,59.5^!tj,4^'=jDun Morogh,60.4,44.1,4^'=jDun Morogh,61.1,44.1,4^'=jDun Morogh,61.2,42.3,4^'=jDun Morogh,60.8,40.9,4^'=jDun Morogh,5^!?C9.5,4^'=jDun Morogh^!SQ,38.6,4^'=jD^*"J7,38.7^*!.^(!A5.7,21^,!0^(!A5.8,12^7!P5.6,1^"!|^'!+^(!A6.5,10.0^*!.^(!A6.9,8^+!P^%%2,20.6,67.2,5^)C`^"%0,17.7,67.7^)!.^%%2,16.8,65^+"9^%%2,15.1,64.0^)!.^%%2^!1S^"!8^!!-^"e%^![o^!%Evideo guide^!*va reference on how to d^"%F^!%)first!^&pdD^#%Feathless^9%A^&pdAvoi^!pD^!WH^&%2Crocoli^+WQ^"jTs|r when crossing^!!Hwat^!1.^6#C8^,+IMenethi^!hqbo^#\e^/!?^"[D^"[S^/!?^"[DBluegill^%{h^0CCmoney <0.08^.#D0.4^!Yn,1^)a&^%#;0.1,56.9,1^)a&^%#;0.6^!yc,1^)a&^%#;0.761,56.737^`Boeal Alle^(k' >> |c#bBuy a|^#ib02^"j[Bronze Tube^!/Mc#wThis is a limited supply^!0q^10=^!B1eal Allen|r doesn't have ^%:B^#G!^&!:
.b^!"+tub^12F^0%g3,61.01,1^1*K0.496,60.20^Z8/^"`Smor Festivus^)A!^1"Ps many^#"<483^"p"Hea^!UkPotions]^!"Fthat are availab^!Yp^Z!|Samor Festivus^-!1any^*`Amor Festivu^'@t^-I?^&#\9.49,59.^aHvShellei^!O{p^&"">> Ge^!k|^',Oflight path^'"S^"!' Brondi^',(Hunter^8'G1.334^!6?5^`PeMurndan Derth^&#`^))<56^#;BLarge Bore Blunderbuss]
>>^3<:cannot afford it^':m302^!ov^&D7rndan Derth^?";7.95^!a:^`A8Dewin Shimmerdaw^5)O$"A%B^0"q^9*`^."q^1=g^5>u^(#k10,57.9^,c%^##i4.61^!1a6,1^!gw^+>:^,3~ docks. Wait^%sk boat to^'CE^1%)^"?W^&B1>> Take^!(\boat to^'CE^#!a^"Ujyour^%&H^/UT |c#wand^%0.97^""5Cooking^!!}wwhile waiting^%sk boat to^'CE^&!c^*Uj^%0.97^""5Cooking^!!}wu^%4_^%0.970:0|t|c#l[Chunks of Boa^#BI|^!zYwyou farmed earlier. ^""%i^!"<10 ideally|^'."^%%- !^2i;^!a_6^"aW3^haPp^'ef^*.[^#ec^*.Efly Stormwind^(`UStormwin^'[l^*`7^"i;^1&{cast 1896^!:)Cast Tel^!Lf: Moonglade^(FGMoonglad^(Ph^(i:Moonglade^!BA444,45.22^`70Silva Fil'nave^!,Q.skipgossip 1^"`gTeldrassi^!%h^#%0Rut'theran Villa^(f8^-!P^@#n^!"U^&!*l,55.889,89.456^'*wnassu^!jt^&*bpurple portal in^")0nass^(6"^)"_Darnassus,35.375,8.40^`ioMathrengyl Bearwalk^"@>^%tm12^!Sn^#Y:Lessons Anew^&YJ2^!ko^#Y:A Lesson to Learn^J_sMathrengyl Bearwalk^(>j$"9#e56.21,30.6^`-6Dendrite Starblaze^!>} ^%>w^#[K^%#y^%[=^2#h612^!z3^(amPrincipal Source^'[M^!#N^%[=^0#B^%#W9^)|8rial of^!&tLak^'(3Dendrite Starblaz^=!A52.6,51^!iFSwim^"&aLake Elune'Ara
>>Open a |c#pBauble Cont^!#-|r. Loot ^#1~a^"5_125^"Uwhrine Baubl^&B2It may spaw^![:dif^!Hpt loca^!5C ^!8I^&Fu^&U%5877,1,29^(SZ^b)9^&!|will be faster^":Mway so^!>'don't need to swim^#"Blonger time^(3l^3#N36.026,41.374
.use^"!7 ^"!|Us^!,p^%;[^3"6^"6D^"21^#".of Remulos tre^!G+^%)2 ^*!.^3#N36.517,40.10^atwajarr^!A3^&cG^*c=^6%+Tajarri^'%B7^*&3^)%+Sea Li^(ub^&9ZPries^%3G^&7OClassic,38.550,26.85^`-iBrother Joshua^Ms?rother Joshua^&!*^&9Z^+v`^&7OClassic,57.547,57.07^`v<Gunther Well^"(?^.Aq^&NC46:0|[Rock Hammer^"A5^'D#^'Cs^(?mGunther Well^(/?^&9ZRogu^%_a^&7OClassic,57.547,57.07^`v<^I#a52:0|[^s#&^\!bWoo Ping^("aWoo Ping^8"-13^!E.704^&|`0^"2p^!&Z1h Sword^'8c^&";^"LN^5"-49.99^!E.64^`S&Frederick Stov^#lS^-Ui549^!@z[Reinforced Bow^#/5bStock up ^!wD|T13238^#k,harp Arrows^(pI3026^(Om^-"5^.#[^6#A3.065,26.15^`(\Shaina Fu^#'l>>^*GU^5Hn^%#}3274^'#pJourneyman ^&H`^(Smaina Fu^3&f^%+n^_&Fu|r o^!FOfIls^!,g^3#?76.08,50.14^)`)^.#:80.22,45.37^)`)^.#:78.68,45.79^J,dWu She^'vnIlsa Corbi^04S^:/@74.64,52.82^_#gOsbor^#cN^G!KOsborn^"E7^!#y Ma^04S^;*_61.609,15.2^a\DEinris Brightspea^!.!^H!LEinris Brightspea^1'gh^!E?Heart^!yUAuberdine
]=])
TS.Guide:Add([=[

#hardcore
#classic
#tbc
<< Alliance
#name 15-18 Darkshore
#version 1
#group Survival Guide (A)
#subgroup Survival Guide 1-20
#next 18-19 Loch Modan
]=], [=[
step
#map Darkshore
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |c#fGwennyth Bly'Leggonde|r
.target Gwennyth Bly'Leggonde
.goto Darkshore,36.71,44.98,5,0
.goto Felwood,19.10,20.63
.accept 3524 >> Accept Washed Ashore
step << !NightElf
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |c#fCaylais Moonfeather|r
.target Caylais Moonfeather
.goto Darkshore,36.336,45.574
.fp Auberdine >> Get the Auberdine flight path
step << !NightElf
.goto Darkshore,37.04,44.13
>>|Tinterface/worldmap/chatbub^<#aShaussiy|r
.hom^!"9Set your Hearthstone to^'"-^&#)Innkeeper Shaussiy^!!s
#completewith next^2&?0,43.78,5 >> Travel up stairs toward^!#CWizbang Cranktoggle|r^!!s^-'n^.%{51,18.97^<!@^<#aWizbang Cranktoggl^!&d^#%\983^(%OBuzzbox 827^&#)Wizbang Cranktoggl^"%8^-'n^+%{21.63,18.15^<!@^<#aTharnariun Treetend^"*(^#"w2118^("lPlagued Lands^&"STharnariun Treetende^3%H#label BigThrea^%&D^&!w2.24,18.22^_!cTerenthis^*"|^)+KHow Big a Threat?^&"STerenthis^#"6optional^_!cGubber Blump|^2)d096^!,#31^&"z1141^("lThe Family and^!),Fishing Pole
.turnin 1141^!&%urn in The Family and^!),Fishing ^"![itemcount 12238,6^'2N^("d^1,QRabidThistl^0215.88,47.01^&1m^*"L50,53.30^&1m^("L5.72,55.84,0
>>Kill |c#ePygmy Tide Crawlers|r^!!2|c#eYoung Reef Crawlers|r. Loo^!/"m for their |c#lLegs|r
>>|c#wYou may need to go in^!!.water for them|r
.^%,J 983,1
.mob Pygmy Tide Crawler
.mob Young Reef Crawl^4&q^,+(8.81,26.69
>>Loo^"/"|c#pBeached Sea Creature|r for^!!.|c#lSea Creature Bone^!%=^%,J^!1E,1^A),2.39,29.45
>>Discove^"!zFurbolg Camp^*#a^'!H^",o^;'N8.47,57.92,5^2&d9.79,58.33,5^2&d8.86,60^!&J^2&d8.47,57.92
.use 7586 ^"%6Use|r |T134335:0|t[^'-?'s Hope] |c#won a|^!%Ce^!'N ^#'I Bea^!-u^&!U2118,1
.unitscan^"'O ^#'I Bea^#"{^1'"3^!&i9,5^'8)^+5h8,55.96,5^'8)^*&W11,54.69,5^'8)^+&W9,47.35,5^'8)^+&z3^!&i9$#g&?9.13,21^"#nClick^'+|^'8H|r o^""Dground^&1K^#8Y^%1:^)8I^25dera/som^-!19.13,21^"#nClick^'+|^'8H|r o^""Dground^'2+00^)1|^%8I41^3+&$"VBA1^'(Y^&!*^)@M^#1I^%@:^%1:^+@+^%2*468^)1|^/@+^D;B88^!C;0,8^3+<01^!A'7,10^(@|^(@eCerellean Whiteclaw^'&1dock^C2f10,18.48^`Everellean Whiteclaw^):@6^)>gFor Love Eternal^'D{erellean Whiteclaw^<!M1439,32.432^!A'44,1^)@}to^!&,end of^!&,do^"&Gn jump into^')Q^1!Mw^!![1^/!53.59,40.36^1+<0.94,4^!+I^0+;3.03,48.13^+;,^&!6^!?wsh^<08Ey^,7E1001^%/+^&!6^!?wsh^C.S3.6^!,Q44^-81Skeletal^!7vTurtl^17iTurtle Remain^+7D4681^472^#6'^6")^G)k^z+=^");^%(j^4)-^:*>^#2lrou^o+NBarithra^"QCsha^*1#Barithra^"QCsha^&0_^(#~9^"-"0^'+}47^(+oCave Mushroom^%F9^l!pSentinel Glynda Nal'Shea^(1!Sentinel Glynda Nal'Shea^-=T0.3^!Go12^'/O81^-DeRed Crystal^t22^6IO^:Hl^7JO^%"j^%I/^%"W^,H}^&O33^)O)Cleansing^%0?Infected^u#<^)M!^.LE^7N"^':)^*5j^0LZ^&Lq^!0V^7Lc^%#e76^+#Yundris Windweav^4-B^_*eorbold Steelhand^)6|orbold Steelhand^/%&80,15.58^(Lt2^(#WDeep Ocean, Vast Sea^v#<^.%E^*)s^/%E^/..8,14^!-t^%0M^#%V^'Ph^/%E^(%b^)">The Cliffspring Rive^(8d5^)([Tools^%(DHighborn^'<895^)TOBashal'Aran^#!{^%@3^+6WMistVeil^1D}44^!O<3^7E%1,32.27^6E%44^!O<3^4E!1,32.27^3;370,30.0^4H*73,28.2^1D[40.17,28.76$"95@^@Bd8.95,29.36,3^!AlSwim^%>3wrecked Silver Dawning shi^%Wo^1;!^*"u95,29.36^18n2^!<j1.49^#J0Ent^#Pqwrecked Silver Dawning ship through^!&gbroken hull^%A<bottom. Make sure you have a full breath bar before diving down^!Jsentering^!J2^):OlSilver Dawning's Lockbox^/FK^(IU2^&9U^?Bd40.30,27.56,3^!AlSwim^%>3wrecked^!%s Veil shi^%Wo^"9<^6%q^)"#^(&G^'!+39^!@c7^"Y&^3&'^+!V$"D%V^&!V^F"}2^3T3^+)L^-!1^;)n^;*1^))L^3++^()m^5Q`^&*.^c+L^b!g$"EH:^4T025.19,1.2^7Sj411^6T~^%S0^-TZ41^(hS00^)3J^%Q~323^AaK5.15,4.61^/Si^2b;^(3W2^*o#^0b;^&u#Druid^,)Bcure1
>>Collect 5^"d@187^!d7Earthroot] as^!,=quest
.c^#!)2449,5,6123^3/AAmeth^)'/Foreststrid^+`mForeststrider Fledgling^:&lStrider Meat^"&G^#!(469,5,217^!cEmob Foreststrider Fledgling^"&4Foreststri^'s+^38!Ameth^)'/^!G,talk^+`m^!G,talker Runt^:&lFan^!`*^*&D2^*cD^!G,talker;^!G,talker Runt^1/?bears1^)'/^/c7^+&H213^!cEmob^Fi044.18^!P?0^:)C^%S"^)(y^)Dl^)(_^"Qe^30g50^!nE5.50^"jN12350^'jD th^&j;86^"j0Empty Sampling Tub^#iva^"1Ibase^%>U^.?*^+QT76^'5:^,+h^550^&)V7.70,10.03,6^+[W^0>-^2Q9^#!_^,)_7.70,10.0^`P:Asterion^&e}Avoid kil^!%J|c#eWild Grell^)*7Vile Sprites|r en-rout^)V<^#D8^&0M^("c^'D@^*&i^("c^%FN^%!2^6'd78,37.91,4^25`5.43,39^!/I^25`6.30,39^!cc^25`7^!?:6.86,4^25`4.80,36.91,4^25`6.30,39.0^*(UWild Grell^)*7Vile Sprite^;2barr^",7^)6v55^%("Wild Grell^"'~Vile Sprit^%dU^:/k^u(|^''2^"f&^:'!6^_&_5.88,38.5^5#c6.76^!%O3^6%(69^!:\3^6%n07^!:\6^*8~eth'ryll Satyr^2"E^"=>^!.~one Seal^,!~6^&8(eth'ryll Saty^Abm^v(}^''(^!&S^;&u^)bJ^>&F << !NightElf^;"<31.29,24.14^-6Mkin^6)HT132832^!1Z^!7vmall Eggs|r]^(ywwill level^#1g3971^!1ZCooking^"1@to 10 l^!yPus^!CQ^!1e2832^!1Z^!7vmall Eggs|r]^'7c6889,10^#7O,0x21,cooking
>>^'/m|c#p^,_|^+0q81^%g@ << NightElf^;"<31.29,24.14
>>^'/m|c#p^,_|^+0q81^&g@^0*q34,49.70,6^51m8,45.24,6^2*v2^!*|5.67,6^4*v34,49.70,6^51m8,45.24,6^2*v2^!*|5.67^k&=^8#=0^&"~^(~q^#&1^%9{ging^!;0kin^")U^#&1 Oracle^")U^#&1^"!'^FM,59.70,7^)5psouth^)vF^&fkTysha^!;0bl^!i7 at^"<Q^)5Y^"5<^%<P^emn^.!V^/lp^,!V^9"B^(-P^)FbThe Fall of^/!A^*"TTheLay^)%fAnaya^!Tdrunne^'04he^"tnhe^"5,Pendant^%:"eAnaya^!Tdrunner|^!5,wpatrols^(!A^+/f63^*A8Anaya^!Tdrunn^3YjTheLay^)%fCursed^'`Ds|r,^"5mrithing^'`D^)5\Wai^!9l^&`C^:5CRelic^-:u^&Es^-"4^#:a^.!v^#:a^-!T^CMe98,40.62^.E2^3%}^,5`3^%UW^=M_6^"7:^/M5Ancient Flam^!&}^(5Z7^&BP^"()^#"F^.&S3^!&@8.7^/E3The Lay^+%t^,5`^4K(^!)@$"j%F^.%(1.91,57.92,5^22Y1.81^!,u7,5^22Y1.98,62.13,5^42Y92,62.50,5^22Y^'#s,5^22Y1.91,57.92,5^22Y1.81^!,u7,5^22Y1.98,62.13,5^42Y92,62.50,5^22Y^*#s$#@)u$%l(/$"()q. She has a long respawn time^""iif she isn't up right now,^!Z0may sk^!gCis step^Q6q^:2F3.2^#IW^?9\^}:\^%FP^!8m^'|8^88_^3_BReturnAuber$"m_'BearC^#({$##aI^-#Ached4728^qd[^(#'Blackwood Pathfin^,"mBlackwood Wind^&%t^.,'39.84,53.8^5-9^!`#56.24^3,,39.34,56.58^3,,39.84,53.82^*s}^&Uy+Blackwood Pathfinde^*)M85,2^"!;+Blackwood Wind^"#T^#!(^:(v2.39,29.45
.xp 1^!M{Grind to^"KE 16^#!(^9(v19.64,39.5^/:a^=i2^*s2^4h`^3eT^)'m^,!K8.41,49.43^.!2^?q48^Apl^%>p^**2^0%Z11,69.39^4L73.37,68.78,7^52n7,64.81,7^2#v8.51,64.72,7^2#v8.67,59.5^5L80.11,69.39$"'jY$#*%,$"t/z^2'6^)25^+."Many^#%o^/&q50,19.87,10^,k|^!2/di^4G6^\4)Gubber Blum^!;o^#:hGubber Blum^%(O^0"J^&,G113^),;Fruit^%tSSea^9#;^)"`^\!bGwennyth Bly'Leggon^*TPGwennyth Bly'Leggon^0T-36.71,44.98,5^&&[^(.g10^!vk3^&9D472^*99^2,/^%9C^%,>^&d5^1,.^%9C^%.!^&d5^/-m^%9C^%v3^&d5^5-m^?W%36.88^!}{0,8^1-+6^!t[3.77,1^+)<^&_ACerellean Whiteclaw|r on^!'"dock^35/isQuest^%1m 96^`k?Cerellean Whiteclaw^(%OCerellean Whiteclaw^/'a10^!3+8^'?L6^*#@For Love Eternal^/iN !Mage !Paladin !Warlock^.!233.17^!,O7^3mI33.17^!,O7,0
.zone Teldrassil^!!lak^!|< boat ^"!.nassus
.zone^!B)Darnassus^/iN !M^3"|^6(:^'!w,55.889,89.456^#"!^&!?^*!lpurple portal in^*!W^/!5Hunte^(>@^"!<^!bu77,8.545^_&7Jocas^#}_rainer^#'@in your class spells^&%;Jocas^#wo^+!1Priest^_&7Jandria^)>A^"!<^!|=01,82.742
.trainer^#'@in your class spells^&%;Jandri^",m^+!1Warrio^(>@^#"658.945,35.336^_#0^!"9^!11adesinger^L%(^!"9^!11adesing^#68^+!@Rogu^(1"^%"61.21,17.72^+-d^%"66.99,21.91^`L@yurna|r insid^"&stree house^J"!Syurn^1!F^"&9/^/!<#sticky^_#0Ilyeni^"QCfi^"D=skipgossip 11866,1^/(!7.56,46.7^%(v 264^'"oBows^#"z 22^!}d^""kStave^'"Q^"!'^"QCfi^#Cj^L0"^%%40.7,41.3,1^"4T^3,kbac^!!0Rut'the^!}L^).<^%2F^&.<^'-=^N0(^)-=8.39,94.0^`%"Vesprystu^!@vfly^'/. >> Fly^#.K^%2F^#"NVespryst^#,E^B4/8.109,41.170^(<e^(!,7.512,41.674^`>Borbold Steelhand|r
+Buy^!{d4059^!{YMild Spices]^"_?wUs^!%`|^"{e4059^!{YMild Spices]^!_&and^!)t|^,{e^'{N]^!_&to make Herb Baked^!{I. Do^"[yuntil^")tC^"{!^!\er^#:S^#M.0^#(#ll ^#{",10,1^'=Dorbold Steelhand^1!Kez^%BA+|c#wUse^!)t|^"{e3971^!{YC^"{!]^"_&rofession to make Herb Baked^!{I. Do^"[yuntil^!)t|^"{e3971^!{YC^"{!^"!z^l#L^mFg^0&\^7"~^,TT0.80,15.5^(<W8^*A,Deep Ocean, Vast^(Di^"DK^'"K^\'AAlanndarian ^!*Ssong^(=6Alanndarian ^!*Ssong^1'd70,40^)|d217^)E&Easy ^%I0Liv^!HH^#<T217^*A[Easy ^%I0^%!M^+'V<^!'G^s'(Thundris^![sweav^#8g^""SThundris^![sweav^&>,^(HI98,14.40^(g6^*!;Tools^%Jk^(p'^&Fa6^*%3The Cliffspring Rive^)W:^"BF^#!eThe ^'[}Corrupte^u'*^&gPGlynda Nal'She^!;:^-hWGlynda Nal'Shea^/%Z34^!B`2^'Fc811^-g*Red Crystal^'#j81^)aiAs Water Cascade^%4<^#:l^#*dtube^(9W^()*^!K_06
.use 143^!P|^01{865^!.%Empty Water Tube^#1O^!V=^'Sp^!8Lwell^*Zq4812^%'`^1)3^!K_06
.use 12346 ^11}3748^!.%Empty Cleansing Bowl^#1O^!V=^'Sp^!8Lwell^)Uy12347,1,47^!oK^"#6requires tube1^p'Varnariun Treetend^,&Narnariun Treete^"d8^+(Q1.63^!(?5^(.?^"Wv^%((^'#T^#+HInfected^(.n39^**U^%!6's Hop^uZbTerenthi^!:t^%!?erenthis^/iG2^!(@2^'(:98^*SKHow Big a Threat?^u-Verenthi^!:t^%!?erenthis^/iG2^!(@22^&'l98^!i'^%'Y Lost Mas^"J%roup^8hl^*jt26,43.04^0\C21.86,18.30^h/pElissa Starbreeze|r up stairs^'!z6^!#q^(0GTower^!z`lthalaxx^/.oElissa Starbreez^%&U^3zG^!0mCav^*w&$"Pyv^,`D^5@&^%"031.29,24.14^%CH^&bj^,-s agai^%zO^9nZ^(!{^.sb^,![^!)\^&4<^*72^/3W^(3q^-6_Fragments With^4!F^>"?2^!;"1^!yV7^4a3Asterion|r at Bashal'Ara^3!E^_<Psterion^);Vsterion^,!02^!;"10.0^'d595^"Js^%bKashal'Ara^"!E << ^#H;^.(D50.74,34.6^*{q^(v{^"Lv^3zUTotemic^7*V^!I:8^"IaLinen Cloth^%I|You nee^!|}save^!EW^#I<8^"IaLinen Cloth^"6Gfor^'F2626003:0|t|cFFF48CBA^#"'|^!*>w^"TWquest lat^"4G^%6#2589^!EB,1644^"p:^.!O^"p:^.!2^%7N^!.Z^0!|66,34.94
>>Ope^"fZ^!zM^&!1G^#Phore^'*Vit^%*G^!*=^'!2G^"Phamp^!{w^"6~Looting^"F=will spawn 2^,!7Furbolgs|r that will aggro^!!;run at you. Be read^!L[figh^#*Mor rese^"*M^-6(2^,;i^5%!2.60,36.65,4^1QO51.48,38.26^)(SDen Moth^!%w^""YBe careful as^%#!e^%|BCubs|r can cast^%'"15^"O+Ravage]|c#w, a melee instant attack which stuns you^!#&2 second^.|f9^%wPDen Mothe^#%@^%|BCub^;%(1.83,33.50^7#YNut^F#8Nut$"a"e3^3(B^#EL^!{(^1(-86,33.41^7#T^"{(^E#5^"{($"`"d1^3(B^@ZK52.38,33.39
.cast 1607^!3U^0Dq71^"&HFilled^9Bt^!#G^%b0^!-Pumm^!1Z|c#eXabraxx^#;vimer 17,^4Hh RP^'I<7^=./^&"n^(-<^(!N. ^*',^&!N' Demon Bag|r he drops^%zmground^3&bTalisman of^%!+^#6;^%I:7^)Is^"#K^!+*^&!N^)#F^!d_Druid^.8S^"'W^'=I^A#94.99,32.04,3^1v@54.99^"'5^.:{t^1O/ ^!=D^%5>Druid^3`-776^*Ht^'O*Falls^#&9r^""!i^"')w^!99^#!yentrance^%KE^3"M^)v8^/"z^(%\612^(OW^3'Z5^#6s89
>>^%9~^!&+Scaber Stalk^(:ClDeath Cap|r^+&J^#")Stay^%&Jupper section. I^"KC|c#lDeath Cap|r is not^'!1d^%KEtop side,^!&P down^!+4get one from below^&,(Don't fac^"c4^&k;the center!^!'1Stormscale Wave Rider'^%2Jknock^!1Wback!^*1D947,1^(%\947,2^+'disQuestC^%%Y947^1#'81,32.92,3^!=eExi^"!/^8"M^1*o$"mIE^\C,Balthule Shadowstrik^!'o^#B:Balthule Shadowstrik^%FBW^!C(^"!7,4.82,27.1^(eN^"J_^)Z?^1JJ^&Jg^)M2^4JN^&pi^6A<5.27^!Az4,4^2*:6.92,27.27,4^2*:7.54,25.99^4!8^>!B^'!g^*?@ark Strand Fanat^9F5c#lParch^!Jj^+)Q^"{l^!=<ark Strand Fanat^#CE^:G=^c!g7.54,25.99^4!8^>!B^'!g^*?@ark Strand Fanat^9F5c#lParch^!Jj^%'J$"cEu^+'*^9K"^5&t$"v,t^!*D^F*q^!NM^?*?^%853^FQH^*+=6.37,16.66,5^+Pe Mist's Edg^#.s^#843^3T@^*+=6.37,16.66^`toelkak Gyrom^!KZ^'hL09^)w%Gyroma^!"MRetrieval^'{1elkak Gyromas^#35^'">^@=u6.10,16.88,0^)*vRag^!5;eef Crawl^+4YEncrusted Tide Crawl^!4Y^0*O^"E\ottom of Gelkak's Key^)L4awar^!;9|c#eRag^!5;eef Crawl^"4Y^*KSThrash] ability. You^!6ttake 200 damag^&K2ly^"7q^"*?^"K6hi^,-I2098,3^"'oRag^!5;eef Crawl^%J:Encrusted Tide Crawler^,"D^1:s3,12.1^*@PGreymist Oracle^)%wGreymist^!!hhun^!.?^5%MMiddl^!#j^B%+Greymist Oracle^%#J60^#s%Lightn^"H5lt]^#"t, they^!#%also heal ^!&e|T1360^##@Healing^!=%]^!#|Care as^!!&Greymist^!!hhu^!(y^(Qb^!#G601^"B&|c#fPoison|r] while in^#"Tleaving a dot dealing 13^%"tper 3^%Pe^!%B30^%Pe^-"F2^"!yGreymist Oracle^"!yGreymist^!!hhunt^?![5.59,16.98^4Sm3.7^!i'96^6Zc34,22.00^4!@6^!v#2.0^*cp$%\,#^,|Kforeststrider^%pT^(!49.29,13.22,5^1!>61.40,9.40,5^17-61.51,12^"5N^0!461^!w85.38^3!7^'!A^*-viant F^*")^7&@Top^0%}^,#6^#>~Giant F^)")^:L-^(!A^2'K62.42,7.67^4FY Si^!Y_^2F=Matriarch^;<=el^';t^(Ee^3%h^)E/Matriarch^!&AThey always^&`oith a^2F9|r by^##Jsid^&Y+^*F5^%#P^*0Z2090^"Tdxploit Weakness] a^!NCstab^%!m^%/s20-4^'*Zf^!NGturn^.O1m^)?{8^#?l^,KJmob^)K3^!#Q^"%v^)!-^&"+^"%v^)!-^!Jv.isOn^!Mf 986,100^*My^0<-require^!/P^/({$".:[^#=;^%9A^%=-^392^&9H7^69>venge^E8{^>@{^!4@21.0^!Ed^%+5^7#Z^)"j^!BYhreshwackonator 4100^#cZtar^#W0scort
>>Escort^!"c^!BYhreshwackonator 4100^"cZ^3"b^(*t^!BYhreshwackonator 4100^!Y*ce it^!'"s hostil^!E)c#wThi^%F5is VERY difficul^!"Lskipgossip^*,37^&,%^!BYhreshwackonator 4100^-!1^I@{^5!H^|#@^"(}^2)G^#(a^-\#2078^+kL^#5F.destroy 744^!jaDe^!#J^((nKe^#6b^!-,inventory^2KK^0"[3.10,20.90
>>Click^'i}eached Sea Turt^!m:^%)*472^)HwBeached Sea Turtl^-dH^-1B48.87,11.32^%a)wim out ^)cM^!%m^*h/^!K[ge Lockbox^5mjHalf Pendant^!Haquatic Ag^!7.^*kj5883,1,27^&b>^;Z}^68i^&0d^,=N^768Crab Chunk^'5e^'fY^9!Dre too strong, focu^!mUju^"{Ic#e^,=N
>>^+{z^!=[^,=M^+4)155^!3tMuscle Tear] an^-{"^%3F30-55^#39^)2_13^&*;^4;i^"<,^);|^D&B1.42,26^"gj^,%iuzzbox 323^.g2^%(#100^!&v^%'oBuzzbox 323^&%C1003^)%6uzzbox 525^%';^.?p50,22.2^4?o49.66,21^,u:$&+(9^.!40.74,34.68
.xp 18-27^!TGGrind until^!9%are 2750 xp awa^#,Nlevel 1^*E)^'}!Warrio^*''^'}!Totem^"d5^""F^'}!Warrio^#"G^'}!Totem^&a5^*.ONorth^(<~^1*"Felwood,18.50,19^!0>0^,[?Auberdin^!"zol^!qbitem,6948,<^#5d^1WMhs >> Hearth to Auberdin^!"zol^!qbitem,6948,>0^&.Z^la,Gwennyth Bly'Leggon^!@7^&5"wennyth Bly'Leggond^%)s^'"(36.71,44.98,^'C.Felwood,19^#1d63^&)"^%1)^&(m^36n^o#Iubber Blump^)">ubber Blum^%)*^0&1^'.z13^*9[Frui^!5&the Sea^+9#^ng&rithras^"CUha^*"@Barithras^"CUha^&!}^(!N90,18.40^'e64^*!/Cave Mushrooms^'dc4^)@ZOnu^2#N^#L~^,&V^\#9Sentinel Glynda Nal'Shea^(#TSentinel Glynda Nal'Shea^/))7.70,43.39^'(F81^!4O^)k1Frag^!oq Within^|%lTharnariun Treetend^"n&^##OTharnariun Treetender^,#521^!Y/8.15^'?u139^+k5arnariun's Hop^*i+^_!cTerenthi^!U5^##OTerenthi^/St39.37,43.4^(kB8^*k6A Lost Maste^'=899^):L^+!7^!#"^\"sAlanndarian Nightsong^("(Alanndarian Nightsong^5':0.70^&!*21^*LeEasy S^"Nc Living^(#N^+EfEasy S^"Nc Living^!HFll cooking,<1^&0[^w&Bundris Windweav^,%3undris Windweav^.#n19.98,14^))w476^.&m^'3+Corrupted^<Be37.7^!&*^{'`^"!q612^*@zThe Principal Sourc^'SG^4&V^#&!612^)("Gathering^!1vCur^-Hj^#.{cure1^.!243.4,45.9,9^2?q3.3,49.1,9^2?q2.4,52.6,9^2?q5.7,50.3,9^2?q5.3,53.^/hP43.4,45.9^1?p3.3,49.1^1?p2.4,52.6^1?p5.7,50.3^+s%Moonkin^6DdT13283^"k!|c#lSmall Eggs|r]
>>You'll need 50^%*n^!DTa^#U\la^!.'^%Lk6889,40,90,1,0x21,^#*m
>>^!D`|c#lLunar Fungi^-G/ throughout cave^)o<6123,^&_2^/"a4,49.70,6^4"g48,45.24,6^4#J73,45.67,6^5"g4,49.70,6^4"g48,45.24,6^4#J73,45^0djkin^6DdT13283^"k!|c#lSmall Eggs|r]
>>You'll need 50^%*n^!DT^D&o0^&&C^!D~Young^!<-kin^*oj^#"%^'eSkin^*un^#"%^,+@>>Finish off ^#&`ing 5^!!b4187^"gQarthroot^#!@^!H[g^!+Q^"!qalo^#+Kmountains east^'&b2449,5,^!%O^"0U^(+;^&dd^!Bwroot$"A-|^*.Q^0+S^(+m4^(+aCu^&+MSick^<,1^<\G1.0,79.^!j!c#wHead south^#}zus^#!L^%wu801^!%yCurative Animal Salve] |c#won^#O2Sickly De^"56^)+N4,1
.unitscan^!!Ely De^#9F^(#u^0I+^!NJ1896^!IeCast Teleport:^!&Vgl^!Ayzoneskip^!&Vglad^3\IMoonglad^!zs2,30.4
>>Go to^!&Vglad^`6/Dendrite Starblaz^"B8^&"8^!!_^&AF^-!N^'!i5^(!\Power over ^"~&^&!@Dendrite Star^!"8^=#j2.53,40.5^`*0Loganaa^";+rainer^#OWi^#sLclass spells^&!7Loganaa^-%q^-#Y44.144^!4p22^`*0Silva Fil'naveth^+j% 1
.fly Teldrassil >> Fly to Rut'theran Vill^!TV^%E6ilva Fil'naveth^(%"Teldrassil^(%"Darnassus^@%p^!#WTeldrassil,55.889,89.456^"%" Darnassu^!NhTake^!!mpurple portal in^"-W^2"-^&-[^"!4,35.375,8.405^&"mMathrengyl Bearw^!y+^_%FMathrengyl Bearw^!y+|r up stairs^))*^!(M^%(u^/(A^4-k^"!4,30.7,41.^".{^%!)purple portal^&z?^'##^+";^%Vy^1"N^1%w^)!W8.39,94.01^_%FVesprystu^!FWfly^'-U^(#/^(V|^#'+^'!S^7\z^!"U1439,32.432,43.744,1^"%S^&_Fthe^'\K Docks. Wa^(nvMenethil Harbor boa^&{U^,6;2.44,43.7^!":c#wL^!acyour^#2w5966^!2kFirst Aid^"2Mand^#2w397^#2l^"9/^"2M^"3*wai^!7q^%nsMenethil Harbor boa^!tB^!(8Wetland^+(+boat^!0.enethil Harbor^(#!Loch Mod^+#8un Morog^))MIronforge
]=])
TS.Guide:Add([=[

#hardcore
#classic
#tbc
<< Alliance
#name 20-21 Darkshore/Ashenvale
#version 1
#group Survival Guide (A)
#subgroup Survival Guide 1-20
#next 21-23 Stonetalon/Ashenvale
]=], [=[
step << Druid
#completewith next
.cast 18960 >> Cast Teleport: Moonglade
.zoneskip Moonglade
step << Druid
.goto Moonglade,52.53,40.57
>>Go to Moonglade
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |c#fLoganaar|r
.trainer >> Train your class spells
.target Loganaar
step
#completewith TheryluneE
.hs >> Hearth to Auberdine
.zoneskip Darkshore
.zoneskip Ashenvale
step
.goto Darkshore,37.21,44.22
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tClick on |c#fThe Wanted Poster|r
.accept 4740 >> Accept WANTED: Murkdeep!^##uma^)#.^\&>Barithras^!&Ishade^!%P^"%'Barithras^!&Ish^!';^!"cFelwood,19.90,18.40^&!J947^(!=Cave Mushrooms^6"j44,41.83^&%*Archaeologist Holle^`&@Archaeologist Hollee^(!L729^(!=The Absent Minded Prospecto^%#vma^)#.^\&>Thundris Windweav^"!N^#%(Thundris ^'!?^0&B8,14^)&+4763^,"nBlackwood Corrupted^6%\78,44.06
.use 12346 >>|c#wUse the|r |T133748:0|t[Empty Cleansing Bowl] |c#win the^'*7^!&Lwell|r
.collect 12347,1,4763,1^4%\8.326,43.040^_"/Gershala Nightwhisp^#!7urnin 3765^!+;urn in^!"dCorruption Abroad^&!3Gershala Nightwhispe^w"Darnariun Treetend^,(/arnariun Treetend^.'l21.63,18.15^&'L213^+)garnariun's Hop^4/V50.66,34.94
>>Ope^"%j|c#p^''0G^!1.Stores|r. Loot it for^!%i|c#l^''0G^!1.Sample|r
^"&GLooting this will spawn 2 |c#e^''0Furbolgs|r that will aggro and run at you. Be ready to fight them or reset them^-%N2^<%=52.60,36.65,45,0^.%/51.48,38.26
>>Kill |c#eDen Moth^!"s^"&GBe careful as^!%i|c#eThistle Cubs|r can cast^#,C2152^!,8Ravage]|c#w, a melee instant attack which stuns you^!%k2 seconds^""w^"6b^!',,1
.mob ^'!e
.mob ^(!8^4"Z1.83,33.50^7&ANut^F&!Nut$"a%K3^,"e#label Fruit^1"T86,33.41^7&AFruit^F&!^#!O$"_%11^-"I^0?h^/",38,33.39^%?T6072 >>^!1v^+2F471^"'nFilled^22*a^!"d^"!bonfire|r to summon|r^!#eXabraxxi^!'#timer 17,^439 RP^'2Z7^6)U38,33.39^)(mXabraxxi^!!D^*!jXabraxxis' Demon Bag|r he drops o^"!gground^3!ATalisman of^(5T|r^)"c^',}^#&/^!,W^&!h^4"U5^#2F89
>>^!!5^%!)Scaber Stalks|r^!&~|c#lDeath Cap|r^+!E^#'nStay^%!Eupper section. If^&!*Death Cap|r is not ^##aend of^!!*top side,^!!K down^!&~get one from below^&'pDon't face^"C/bac^!41the center!^!",Stormscale Wave Rider'^%.)knock^!-5back!^*-"947,1^(,~947,2$"i;@^#<L^%@'^)<=^6?o$"cFD^#<L^#DS^%<=^,DD^'D\8^(9[Onu$"m;[^#<L^%9a^'<=^29L^_"Uerenth^#0}^#"qerenthis^/D"9.37,43.48^'%E86^(%9A Lost Mast^&Ao^*2lmoonstalkers^)0!^!&7talker Si^!55^%-;e^!&7talker Matriarch^'53^!3D^#.yi^!1-lPelt^)->Fangs^);Baware of^!*|^!&7talker Matriarch^!/iThey always^&:7ith a^!*|^!&7talker Runt|r by their^!+w^%+Ke^!&7talker Si^!55^&:p^":e090^"E"xploit Weakness] a^!*Jstab^%:7dealing 20-40 damage if^!*Ntur^#O|^(+2m^)*286^%.5^!&7^("d^(!,^-#n^(!,^(#2^#&mera/som^,&h^%S[
#o^!4Lal^.'S40.23,81.28,0^)&IGrizzled^&?7Bear^:%gScalp^"%2^.A/y^("N^,@Q an^-@5^2!s^#%>w^!0Iing^!!Y^!1`^!?p^+?d100^!4,isOnQuest 1003^"!,Grizzled^&?7Be^&VJ^+*v^+&gOnuGrov^-,%27.00,55.59,8^!SqTravel^%1#Grov^!#~^!JNncient^#3w^,*w^#Az^?"+^_.UOnu^(NU95^!>#^%.w^2!K <<^"MnElf^(1c^!1.^%.wOnu^(194^,S'^",q's Glaive^&-f^'1!^/>`^#Az^",qG^1Os54,86.05,^"b,^'![The^#,s's Glaiv^#.\^#Az^*,T^0Oq54,86.05
>>Discover^!3j^",q's Glaiv^!0gc#eTwil^!?=Thu^!?t|c#wca^!="T132343^!%2Disarm^"=F^%Es6^'Ei << Rogue/Paladin/Warrio^%/~^&")Discipl^!/e^"!t^&Lj595^"!bRenew^#CTnd a 3^#!C^#!l5915^!!aHeal]^*<34^9Dw^!+L580^!5-^2D,5^!!aPhial of Scrying^#CTnd place it^+?(^%@S525^7W*^&"Y^!@O5251^!h7^!cL^%A`Scry^%C_^)&w^"%m^):"^.%Z^&%v^-\Z^&")Cam^!4f$"(",^%/~^&")^u'g^(%0^&jN,22.24,2.52
>>^+#[^&!*Tom^">J^%#:^,;)^-"P^&"l5^)hzRe^!4[to^!+=^,!0$"-"1^u'g^(%0^&jN,22.36,3.98^a<o^#q7^"<b^&SCtart an escort^%Jokip^"SF^!tYif she^%J3ther^';z$#3/"^&)i^!dM^')Y^"q6's Escap^'1D^&q9^3+/40.51,87.0^!3Yc#wEscort^#!(^#q7|r out of^(*#^%)t^&;y$#>/"5^+=M945^#%Ldestroy^&2+Destro^!CJ^<3D. You no longer need i^#@h^1F~,91.8,60^0e<37.38,91.87,100^0e<38.96,80.07,100^0e<43.82,82.08,100^0e<38.96,80.07^0e<39.3,91.8$'1Eu^,D<sticky^%@(p^'|9^,U.8.08,64.03^_2k^'|: Remt^!@I^(6C^#|\^)61^6|H^%.A^'|: Remt^!@I^4)I5.72,83.6^`Ca^'|: Remt^!@I^!#\^71y^&|f31,^!*8^A|T^"%v^!1yq^!*Sis VERY difficult. ^/1Tyou're unable^"eO^!+4group or solo it^(Vw^7%V#requires^)'a^.3j^3#9 through^!0-Excava^#fY$"#"(^*LC^!"V^)0\73^*A7^'9%13.97,4.10^.<fBeached Sea Creatu^!74^%"a473^!`)^#"LBeached Sea Creatu^"Zw^+"%can be^.!pEngag^!B0^"+)urlocs|r 1 by 1, ^!qMwis^!c; may^#ktmultiple^%d3same ti^!<F^29013.93,2.01^:#[Turt^!sV^(#1^!N`^0"~Turtl^%L%^+-t^,-G3.47^!-41^:#[Turt^!sV^(#1^))G^)"vTurtl^%L%^+-t^,-G4.62,60.7^/B[^?#H^)A_^2"v^)L"^&U~^.+16.64,76.53^+UHeymist ^#7w^)2kGreymist Hunter^!2%^"!Hc^&E?wMov^!%cthe ^#o9 i^"GD^"h{^%NJcamp^.v(^%"l^!,E^'8~^#"k|r. He^"/eru^!1q^!oEthe wate^)+:4740,1
.unitscan^("m^"Yg^+"6^%Yi^*!v^%Yi^#!vCoastrunn^&di^%_/^.:&1.4^"Le6,5^2:*1.77,84.60,5^2:*2.94,82.25,5^4:*^!Wb.02,5^29c9.74,80.43,5^49c00,83.55^(\l$#u\?^8'B38^!%v565^/,Muzzbox 525^.zL^%9_100^*tJBuzzbox 525^.!T^#/erou^3W"^-&-5^!%15.30,^"+w^&[pwar^!"-fVolcor|r^%)sCa^%[Q.^!3'^/&/5^!%15.30^_8AVolco^"o?^#Od9^*tJ^+lL^&H59^)H+^"Gn T^#46Stealth^%~?20,^"Gn T^#46Stealth^!}z^#5>Volcor
.is^!!MTurnedIn 986^%/frou^0%#4^!,{4^#>:c#wWait^!Lethe RP^+}a9^#Iz^4!=^:2o^)g(^)dd^nfy^!38^%"cMathystra Relics^&!AC^&B=^%\O^:2o^)g(^)dd^nfy^"%\^#"b^+Uu^?2u27.96,55.76^_#bKerlonian Evershade|r^!5f^!CDthe^=Y:^,Wu. I^"=/take u^!5g25 minutes^!/#him to respawn^(APKerlonian Evershad^'cG532^-C)Sleeper Has Awakened^#(D^',j5321^1(838,76^"+!Open^!-VKerlonian's Chest^&0eit^%0U^"OZ229^!/v|c#lHorn of Awakening|r^)PC5321^3f7tower
.zone^';i^(+vsouth ^);k^/Z_9.7,13.^&(E^,ZZ7.26,35.5^!ZA^+@nKerloni^!Z8to Maestra's Post^!/o^%!N^%jm13536^4ke^=#>^!52wheneve^!6C^%!)^!Z8falls asleep^!26 to him^&F'Avoid running^%3;main road as much as possible. Enemie^#IDonly ^!&J^(EI^#3:roa^!jn^+"y2^.%I^!!\^\(WLiladris^!Merive^"0+^"&@Liladris^!Merive^%M"^3!O^%)S^%%{^)KS^2%f^.+6^!%=^)CL^")F^\#CDelgre^"#|Purifi^*"MDelgre^"#|Purifi^1"06.19,38.69^'/I67^.kTow^"AbAlthalaxx^,:#^\#CDelgre^"#|Purifi^*"MDelgre^"#|Purifi^1"06.19,38.69^'5P7^)Cq^!kGow^"AbAlthalaxx^d#IOrendil Broadleaf^("KOrendil Broadleaf^1#,43^!w8^'"l101^*Ikathr^!0QHair
.xp <20^&/W^+?s^'#%31.25,30.70^)BoDark Strand Cultists|r,^!BhDark Strand Adepts|r,^!BhDark Strand Enforc^#H8^#HLDark Strand^%S!^!HT^0BG^!B2Glowing Soul Gem^+9E7^!FCmob^!1" Strand Cultist^"@9Dark Strand Adept^"@9Dark Strand Enforc^%E_Dark Strand^%S!o^4M[33.01,21.41^)C?^*.b53,24.33,4^'C=^'#%31.89,22^"Hu^!0e^%?@Plant Bund^"ls^*E!^-%.|c#l^+'<^'g.^!fQlook like small brown sacks^#fT^#Uhhard^!9Ce^!3>^(FP1^!#N^)DF10$"g+L^%+~^")V^<+n^')b^)V?^9)H^9!L.xp 2^!'HGrind to level 20$#!)2$%5*j$"N"}^&L=^"!=^&L.^+!/^'!G^"#=^#!7^#!{'s C^'Wp$#h'M^6U2^("@5.49,39.59,25^1*25.98^!\W2,25^1*26.88^!Oj7,3^2*38.16,47.6^*|B^()c4.40,48.00
.sub^!E841^!Q>^&TU Astrana^%V|^.)i4.40,48.0^`SbDaelyshia|r
.fp Astranaar>> Ge^"IBAstranaar Flight Pa^!P{^#"eaelyshia^"!'^\#dShindrell Swiftfi^"c|^#"fShindrell Swiftf^!ty^-)h4.67,48.83^(+:08^,(DZoram^#9Q^e"Pentinel Thenysi^"yP^#!Lentinel Thenysil^/!34.89,49.7^)1!^*?ZOn Guard in Stonetalon^d"PFaldreas Goeth'Sha^#yQ^"!LFaldreas Goeth'Shael^/!35.76,49.10^(+:5^!I4^#(@Journey to Stonetalon Peak^d"PRaene Wolf^"e@^(#3^-!1^/"o6.61,49^!J\^&a<^)TW^!!1's Cleansing^4+E6.9^!%l22^_!tInnk^"J8Kimly^!*5hom^!P}Set your Hearthston^!ml^'+N^%#0Innk^"J8Kimly^#)J^."n7.36,51.7^a~,elturas Whitemo^!yh^&{)elturas Whitemoon^(1\^"1(^%.k^10w.dungeon WC^,-s^"+ZRatche^0-`0.31,42.33,0^#Y-The Barrens^'>f|c#eSaltspittle ^'|8while^!:7ing^!:`^%~lfor^!-NWai^!m)Cavern^"9yir location is marked on^"%Gma^#q}Saltspittle^+qlSaltspittle Muckdwell^%EUSaltspittle Oracle^"ESSaltspittle Puddlejump^%q3^*!\^"Ob^;!@69.71,86.87^)<(The Barrens,48.98,5.42,3^'2vThe Barrens,49.07,12.8^*p>The Barrens,53.87,21.52,12^'2/The Barrens,59.15^!3I8,12^'2/The Barrens,63.087,37.607^'1k392^+7T^##S^%:\^#!@. Follow^"5prrow to a^![\|c#e^%'\^!1=s|^0#w^4!J4,37.163^_*?Bragok^#6+^##S^!'T^#5s^##S^25bBrago^#.p^)#o^=!J^\*>Crane Operator Bigglefuzz^(}d959^)3Qrouble^%{{Docks^&)DCrane Operator Bigglefuzz^=([^(9W^*)Z6.95,35.44^3)e6.95,35.44,^4(O47.01^#9n1^')f1414,51.92,55.27,4^')f1414,51.82^!n,6,^#.{^&'u^2,lAscend^"cKounta^"v%n drop^"zTinto^!!~hidden cave abov^!du entrance of^3,m^1'Oge^!cp|c#fNalpak^'TDfEbru^1'"^\#CNalpak^'TDfEbr^!m1^%5D48^)5:Deviate Hide^'!t+Nalpak^#!(1414,51.912,55.422^)!t^!ca^,!bEradi^"2F^.!:8^!!(44^'!JEbr^#s`^7(AEnter^!"t^!\<all types of^"[9^"!W|r creatures^0Zyi^"LM^*!Y^(L8is^%Kd^%(4d INSIDE^!"'OUTSIDE of^-#t^+KM486^,K<4^&yo^.*m^"!32.04,55.37^)'<^"!32.14,55.1^*'=^)&H4.85^)'<^"!32.04,55.37^)'<^"!32.14,55.1^*'=^)&H4.85^)'<^"!32.04,55^Z!{^)d5Mad Magglish^&bohi^+bc99-Year-Old Port^%%PeMad Magglish|^!%gwcan^%nbn a few^&8?^,%Qq^!#Iis^(%<^D%&959^+#S959^"7)Mad Magglish^66f^%&T^+!437^!,P0
+Zone^"+=^0*l^"9Wskip^"!/^#dd^+)s^u&I^*#d7,1^-!22^-!23^-!24^0*Ydisablecheckbox^,*F7^?*F^H"/^.!2^-!22^-!23^-!24^,*F7^B43$"("/^B*I^('2Lord Cobrahn^%iHLord Pytha^&iILord Serpenti^)i,Lady Anacondra|^!"wn t^#5(^#,gfDiscipl^!6iNaralex|r^%:hstart of^!,hinst^!6lto start his escort
>>Escor^":f^!T~iscipl^!6iNaralex|r through^-)h^!!9^&"V^!|Bitual of a^%~7^*-5utanus^":eevourer^3,zT135^)~L^&nIhard|r]^#+l^#~_^!~S5^)~L^&nIhard|r]^!aBtar^":f^!+`^""[llect 10441,1,6981,1^&3j698^)JqThe ^&nIhard^#~s0441
.skipgossip^'T;iscipl^!6iNaralex^#*iutanus^":eevour^1B`$#:2C^+,|^#E8T^!N{^1D`2.9^"FH218^?H". You will t^#Nj^&&;s^#?/WC s^!O#^'!A^!%{959^/!3^0D_2.9^"FH218^`[)puttervalv^+iK^%%{^'%9 1^'Z/puttervalve^)!C698^01T^#2P^#E8T^!N{$"AD`^%dh^"I,^&jS^TH{.is^!#&C^(95^UH@50.11,35.21^6OZ8.60,33.34^6OZ8.184,32.781,^"gI^(Efsteep^'EZ^"&P^BDo
.is^!#&C^)#a^A&/48.184,32.781^b`ula Sagewind^(!-^%+f^)jS^,+O^'_vla Sag^!!h^E#D^+&\^"H/^!Fu^WL[D$#WK>^%\l^#HU^%!L^,HF^6H'^-H7^%\l^#Ga^%!L^ZGO^.'u^!4'^.'u^3?%$"&#n^c!m^!!&^.'u^4?%^"/U^(';$"f#n^%"#^-'t^4J;h^!c<^"g!^+fs]=])
