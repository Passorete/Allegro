-- Tempo Suite · guía de subida de nivel. Licencia: Guides/Content/LICENSE.txt
local _, TS = ...
if TS.Guide.lang == "es" then return end
local faction = UnitFactionGroup("player")
if faction == "Horde" then return end
TS.Guide:Add([=[

#forever
#version 1
<< Alliance NightElf
#name 11-16 Darkshore/Loch Modan
#group Forever Dungeon Guide (A)
#subgroup Dungeon Guide 1-20
#next 17-18 Hall of Thanes
]=], [=[
step
#include Forever Guide (A)\14-16 Darkshore@WashedA-DarkshoreEndNE
step
#include Forever Guide (A)\15-16 Loch Modan@SWBoat-IFExit
step
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |c#fInnkeeper Firebrew|r
.goto 1455/0,-856.69,-4841.490
.home >> Set your Hearthstone to Ironforge
.target Innkeeper Firebrew
step
#completewith next
.zone Dun Morogh >> Travel to Dun Morogh
step
.goto 1426/0,-1147.9916,-5502.3333,30,0
.goto 1426/0,-1212.0166,-5426.8167,15,0
.goto 1426/0,-1256.3416,-5430.1000,20 >>Run up the ramp^#%oeVagash|r^6#A+Kite |c#eVagash|r^%%oRudra Amberstill|r
>>|c#wTry to avoid getting clos^!#nhim or he will cast|r |T135848:16|t[Glacial Roar] |c#wwhich stuns you for 3 seconds|r
.mob Vagas^#"Z^J&I16^+%vRudra Amberstill^(%Q^#!P304.71,-5513.86^&#`Rudra Amberstill
.accept 314 >>Accept Protecting^!!*Herd^%&OKite |c#eVagash|r into^!!*|c#f^(#!Mountaineer|r
>>|c#wMake sure you deal at least 50% damag^!#nhim^/#F290.8^"(g669.7833,1^!)#^(%L^%##^3!n
.^%'Z 314, 1$"V%Bturnin^#"_Turn in^7"N#label QuarryStart^.#D94.24,-5797.83^_,AE^!*meer Farsen|r^&"g96392 >> ^#"UFarsen's Watch^&#%E^!*meer Farsen^#)NisOnQuest 96392^.#D^,#8.gossipoption 139831^!/n^:"N to view his farsight^#(WYou can cancel^!#nFarsight once^!#nobjective ^%'!^!+V^L!caura -1293681 >>^!+|Press ESCAPE to cancel^!#nFarsight^#-i << ski^./N$"&#9^"(VYou can cancel^!#nFarsight once^!#nobjective ^%'!^!+V^&'!^!!7,1
.skipgossip^=!e$":#c^C%<^%+*^&(|^%*y^K(j^*#c2009.87,-5860.22,4^/4|2034.49,-5922.60^!/0ll^!/)Dark^!6Z Spies|r. Loot them^!1[^!.qT237385:0|t[|c#lDark^!6Z Map|r]
.use 274268 ^""HUs^!""^!24237385:0|t[|c#lDark^!6Z Map|^#1tto start^!"!quest^"!ellect 274268,1,96391,1^*)(^!%E^#(qUnderground Map^"3I^)#Sy$";(+^)&8^"-P^#&&^,!0^*!I3^(!;Old^'<_ Incursion^<%l#^"-`al
.is^!+eC^)(c^.:O$"'03^(&70^)&+Nip 'Em in^!!tBud^<%l^I?&LochEnter-LochEn^"6Y << NightElf Druid^2B,cast 1896^!"4Cast Teleport: Moonglade^"Auskip Moonglade^&0pDruid^'C?0/1,-2400.33,7795.33--c:Moonglade,44.148,45.229^_#:Silva Fil'naveth|r
.fly Teldrassil >>Fl^!>eRutheran Villa^(BNSilva Fil'navet^"=< << Druid^2B,^##Y38/1,965.7958,8780.9475^%Auarnassus^"3Jk^".~purple portal^":vDarnassus^&0pDruid^'C?7/1,2563.92,10179.040^_#:Mathrengyl Bearwalk^!A#^%,E26^'B%A Lesson to Learn
.trainer^#H4in^"I?class spells^&#vMathrengyl Bearwalke^'7B$"8(*676.22,8019.01^_!cDendrite Starblaze^()t26^))cA Lesson to Learn^&,F29^(,8Trial of^!"WLak^'#wDendrite Starblaz^<'.595.43,7697.24
>>Swim^""DLake Elune'Ara
>>Open a |c#pBauble Co^"Eir^&7+it^!6{a^!Jz412^"6'Shrine ^"!*]^#9MIt may spaw^!#)different locations underwat^"(&^%5I15877,1,29,^"EM^(&g^&1i^[&[itemcount 15877,^"EM^6""212.85,7854.68^#9M^)6813412^"6'Shrine ^"!*^"5ia^"5ZShrine of Remulos tre^!#>^&;H29,1^"6K15877^-&l^"C<TotL^-!v224.18,7874.2^`1(Tajarri^)#=^!)`^%*(^0)P^%)h7^)G[^*)PSea L^)8-^#!4^.4P
.hs >>^7VM^&+u^'V>^.4OPriest/^-4Gah^%"EOilWandFoo^-,YAHCheck^,W(917.57,-4967.58,-1--c:^&8=,25.800,75.50^'7C^"V|904.92,-4962.83,-1--c:^&8=,24.200,74.60^'7C^"V|901.76,-4948.06,-1--c:^&8=,23.800,71.80^!.zc#wBuy^!#3following if^!M#can afford it:^"?KT134711^!#MMinor Wizard Oil^##;nd^##Z3906^"*Imoked Sagefish^%-=Also check^"-bny high DPS^#!(2317^!!FWand^"!1upgrades tha^!_P^!!fuse now/soon|r <<^#%y^%YOhes^#Y!provide a high DPS increase in early levels. I^"!kdon't want to or can't do this,^!II this step^*AE0744,1^(AC1072,20^&'*Auctioneer Lympki^''+Auctioneer Redmus^'/<Auctioneer Buckl^(2f^&%oHunte^-`%1266.100,-5006.7^"",^Y(nBelia Th^!,lgranit^"06^G3HRegnus^,!c^5,J^-fA97^!*7-4607.2^a"MHigh^#&u Roha^"BF^G!KHigh^#&u Roha^"AW^*#(Rogue^-"p120.72,-4650.12^`"LFenthwick^L!PFenthwick^/#-Warrio^/"q34.65,-5035.67^`"Kilban Tosslespan^!:1^J"}Bilban Tosslespann^0*.^-"(303.75,-4631.1^`DnProspector Stormpik^)<S30^*K7R^!7|^3k\Prospector Stormpike
]=])
TS.Guide:Add([=[

#forever
#version 1
<< Alliance !NightElf
#name 13-15 Westfall
#displayname 14-15 Westfall << Gnome/Dwarf !Hunter
#group Forever Dungeon Guide (A)
#subgroup Dungeon Guide 1-20
#next 15-17 Darkshore
]=], [=[
step
#optional
.maxlevel 14,endOfTheGuide
step
.goto 1453/0,673.58,-8867.76
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |c#fInnkeeper Allison|r
.home >> Set your Hearthstone to Stormwind City
.target Innkeeper Allison
.bindlocation 16509
step
#ah
.goto 1453/0,660.28,-8814.55
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |c#fAuctioneer Jaxon|r
>>|c#bBuy the following items for faster turn ins at Westfall shortly:|r
>>|c#wIf you don't want to or can't do this, skip this step|r
>>|T133972:0|t[Stringy Vulture Meat]^%!F884^!!;Murloc Eye]^#!F5997^!!;Goretusk Snout]^#!F4185^!!;Okra]^#!F4341^!!;Goretusk Liver]^!!F4548890^!!;Golem Isospring]
.collect 729,3,38,1
.collect 730,3,38,1
.collect 731,3,38,1
.collect 732,3,38,1
.collect 723,8,22,1
.collect 255007,14,92909,1^&%p^-#1^!%> << Human^+%5484.200,-8832.500^_#tDungar Longdrink|r
.turnin 6261 >> T^""K Dungar Longdrink
.accept 6285 >> Accept Re^!"Lto Lewis^&%pDun^+!e^%#K!Skyborne$"7#>fly^')7>> Fly to^')7<< !NightElf !Dwarf/!Hunter
.fp^(+v>> Get^!)f^'+uFlight Path << NightElf/Dwarf Hunter^)!-^+!e^"+3completewith SaldeanVendor^).%^##<29/0,875.96,-9814.400
.zone^')7>> Travel to^&)7^+-Y36/0,918.42,-9851.5^`"}Farmer Furlbrow|r^'(V4^((HThe Forgotten Heirloom^&#o^,!2^2";9.47^!"!3.13^_!uVerna^(!,^&(V36^((H^&"[Stew^&(V15^!(w^#(DPoor Old Blanch^'1hVerna^&!,^4#SmaS^+"61055.27,-10128.70,6^!(I^'"M^##>'s Farm^0";1055.27,-10128.70^&#o^#!2^##>^f!u^##>|r^&(V9^,'gKilling Fields^'%E09 >>^&.:por^!4\Gryan Stoutmantle^!+s^"0:^"#alabel^4#K42.6^""D11.67^`(k^!#J^)!5^#.w^"%c^%.g^,%S^#"7^!#J^&"*^&%k8^>%a22^(%9^+2a Pi^"9O^'0>#label^#.*^\!~Quarterm^"5?^!.)^!.|^""6Quarterm^"5?^#.)^+"W21.6^!"D500.63^(4n^"46^%%5^-4)^&3Y^#"h^**Mnext^.&\5.12,-10508.8^')0^.'1^_"S^.'1^(%F^"'H^&%6^8';
.isOnQues^!'J^2)T45.12,-10508.8^')0^.'1^_"S^.'1^(("1^)#4The People's Militia^&"qski^.)O41.9^!!&511.13^&#4Captain Danuvi^`.kCaptain Danuvi^)-w10^)!qPatro^"-U^*5&^()crequires^2(7126^#'|636^d,5cout Galia^#+?^#*ocout Galia^(*\153^*:+d Leather Bandana^.'B^_,0cout Galia^#+?^#*ocout Galia^(<#^"!7126^#'|636^!,5^'113^*:+^4#0^-!\66.5^"!F53.2^`8K^'I;H^"#-|r
.v^!;s ^'GMfood/water if needed^(!w^'I;H^"#-^1*W179.800^"!E5.601^`HGlba Fairmoon::253092^(!wAlba Fairmoon::253092^'3q2742^'3:Testing^!=(Well^'3G92744^'3:^#E@Gill^""|^);mabandon^&&bbandon^2&P^"F_You w^!FM^%-.^"L#q^!0Zin^"L#guide|^#%Y^+3)^""*Eye^""">>Open^!"L|c#pSacks of Oats|r on^!"Lground. Loo^!C"m^!M*the |c#lHandful of Oats^&LZYou can usually find them near^!:q Fences or Building^!4H^%!) 151,1^1<C^";\Compass
>>Kill |c#eYoung^&5ts|r and |c#eYoung Fleshrippers|r. Loo^!C"m^!M*their |c#l^)KY|r, |c#l^!Jqs|r and |c#l^!5i^!4H^1Ikmob +Young Fleshripper
.mob +Fleshripper^3IAmob +Young^&5t
.mob +^%5s^3Hu^@![^I%IDefias Tra^##M^&#gDefias Smuggl^9#KT13369^!QG|c#l^1.#^+%`^!!&^!!DDefias Tra^%!y^%%W2,2^#!FDefias Smuggl^"!v^&%W3^&!aDefias Tra^(".Defias Smuggl^%+c^#;U^+%6^(6i399^,+Z60^%>?629.67,7^,Ajthe Alexsto^%AQstead^#&CWork on^%(1^%)Wo^!-z^"(!objectives as^!SUmove ther^''k^'({itemcoun^'UW0^,"o213.4^"1?153.8^aPvOzwin Ironsprocket^!/{395|r^"-te barn^&04Ozwin Ironsprocket^!/{395^(/D9^)E8Harv^(/UHarvester^%3gisNot^%"|^!UJ^,'Lbennytime^)'0Harvest Watch^"&t^!\}ed on any of^"[@^!EG^%!Frun b^![Am
>>^5*?Okra^()hFlas^#-*il|^##UHarvest Watch^*%"^!UF^9V-814,5,103,^'+H^'!+^')y$"S#|^"/o^,"8^"/o^,_|^)/d^&%= Gyrostabiliz^#/Q^n"'^(!n^%\D^'!m^!\D2^17T748^#M(672^"PD^!35|c#p^()2Chest^&,Lit^!"W|c#lA Simple ^#*%^&2;Avoi^!1| mobs in front^%#,burnt b^#1\^#,Jit from^#,0ck, besid^!.- chimney. Us^!.- chimne^!_ULoS^!!Bcast^!&%|c#ePillag^"'/if ^#Cv^!=k^&#+39^!#0^+/n^03B^2'Q$%O6e^2'Q$#e2q^,6-6^"Hi9927.33^27pJansen Stead^!'Www^#7;^S7)^"8W^'%"^,6-89.7^!bu49.6^*,&^%`q's Wardrobe^1+d^%`q's P^!4?^"-Y^.@dloot^!+{^%`q's Wardrobe|r^"*Uout^!*Bi^"puangle^"u,camera correctly^&+<Be aware^%)kBenny^"a-o|r. He hits har^+)I64^#0[^&Nf^0TK^(#uRiverpaw Gnoll^)#YRiverpaw^"I-^:#<42^"vL^!4Knoll Paw^,)_0^&)L^+!j^"(A^+!L^2W|35.300,-9835.101
.use 254545^"Ldw^#04|r |T236996^!uMWell W^!LOSa^!1LKit]^!'=a^"mI^)'J wel^!7V^(2a742^&6a^"&S^,Gt^,K|92^!Wc9641.73,60,^-<3^%bd9619.33,60,^-<3192^!Wc9641.73,60,^-<3^%bd9619.33,60,^-<3192^!Wc9641.73^4bt9619.33,0^)!w^#IPRaid^+*a^#IPCoastrunn^<4&Eye^)3E^!#}^3~zhave many^":Bi^"(P^";) tim^!*7 have finishe^"3?Eyes|r^0~F^4{u^(%D4^%'H^*!J^"'2^-!1^#."^'),^"%/^!'7Paw^.dF^%!j715.0^1"B517^!\B9743.000^1"B412.62,-9720.8^3"C84.07,-9745.80^2"i2^"Tj9715^!l)^0"g2^"Tj9715^!l)^/"@517^!\B9743.000^2"B^?"Y^,##^=!V^.!2^,"Y^/"!8.3^!"|10.330^+(`$"u.d04.8^"!h6.87^2"&13^""~861.5^:)G10175.1^3)n19^#[m204.3^3"'13^""~861.5^&1}$"mTT^&j) Warlock^%,f^%8A^!{>^ezV^'}O^%'N^0}W^%qY4^)o'The Forgotten Heirlo^!~~^#o084^)o'^(8ADeed^&N++^-~q^,~Z8.4^!#(51.50^'o3^"|t^%o"^/|f^9~Y^%N*+^,|I^)nW84^!!&^'J(^&j) Warlock^%,f^%8A^!!P^&ge/!Warlock^fzW^u&n$""%G^5##^9#A^0Dl^#|UV^!j<^-*A55^#Kh128.^aoN^#!(^(}9^&j= |c#bV^"j<tras^'>eDo NOT s^!9.^"CW88^!CN[^#3/Eyes],^!-#59^",z[^&{o^"G+],^"-#341^!9g^+{os^"9Ior^%")972^!!;Stringy ^)M5]^&%s^+"m^0W(^!)VC^&9M^q#P^#%p^+"m^=#t^%&>^*}"The Ki^"l;F^!Ul^-W(^_tSalma^)"g^28J10111^"s+^#&=2^!lM^%&/^+!6 Pie^&&?38^)&3^%l5 Ste^!)`^!)VC^%..22
.is^!)VC^&No8^'sa^)"}^.'7$"?eQ^Bd"^%%=^#cM^%!l^7c?^0ek4^-el10,5$"q#s^1!Q^%!)^)"}$"K#s^J){^E)4^+27^#&LW^/fz^#eT^4fC^%S!^Vdt^Fc@^#"}Availabl^")6^+>*32^%,T4^!U=^0=?238^#U<07.73,^0A8460.2^!=t224.83,^0A8132^%,T4^!U=^0A8238^#U<07.73,^0A8460.2^!=t224.83,^0A8132^%,T^6#I^.!P^?#C^;lH^7NK^=n>^+i|^4j4^JmP^%#}TurnedIn 38^%<-^'&m^5!9$#E#I$"J'}^[&;^3%B^,sp^44l^(!,$#E#I$"J'}^~3(^2'-^?A9.subzone^![z107,1$"~@t^,"k79.5^!"0382.57,75^0"n8^#"2474.97,75^-"!860^#54462.83,75^-"!90^"U?10038.87,75^/"n04^#P%48^!UW^0!E298^#"j028.1^1!n1340^#"j401.9^1!n1111^!\Z10342.2^*[d$%Ay|$"~Fk^"8_^+Qj^oC%^2A-^fB/^ED/^"!'$#}HS^:t:Defias Tra^#-'^&-=Defias Smuggl^9-%T13369^!Vi|c#lRed Leather Bandana^(qgt is a dynamic respawn area meaning^%|dkill enough they will keep respawning^+e!^'*YDefias Tra^%+M^%dy2^%3j+Defias Smuggl^"+K^&dy3^&*WDefias Tra^(+cDefias Smuggl^%3Q^,6204.2^"%%290.900^mwqMolsen^"e;^4vo^'Dp^&`F5^-ke32^&"t490.4^!*l$#;'~^*yWare still very far behind on^D'.^!'b^!wzkilled all requir^"wm^#'W|r, aband^#l6quest|r [^1&z]$"P%_^51>$#P((^j"T^!!&^\0nGryan Stoutmantle^(/nGryan Stoutmantle^.2\5^#tZ508.8^(i+^*1gThe People's Militia^"!'.xp <14^aDj^o"Gaccept 65 >> Accept^!!<^##BBrotherhood^&w\Skyborn^.!w37^!o-10628.27^_#.Thor|r
.fp^'7w>> Ge^".p^&7vflight path^&"4Tho^?EC102^_#.Captain Danuvi^)8nCaptain Danuvi^/8S^%E\511^"zY^#(N0^*(GPatro^"@+^%#0^+Wq^'"N53^`?`cout Galia^+>ncout Galia^.>S12^!N.-10636^*>4153^)(F^1,=^5Hi8^"-Q635.60^`'tAlba Fairmoon^!;C092^(!LAlba Fairmoon^!;C092^(;;742^(;-T^(:{Wells^(;;744^(;-^#qQGills^0K22744$#3#w^"#vhs >> Hearth to Stormwind
.bindlocation 165^%Qgoldown item,6948,>^!0j^&PlStormwind City
.^&PlDarkshor^%C2^*@'DeeprunEnte^.i|^y+<ly Stormwind >> Fly to Stormwind^+)n.^&PlSto^A#T << Human Rogue
#ah^&"o53/0,609.63,-8787.7^`'IMarda^!%ce^!!fv^!KN 1287^"A;bBuy a^#~D5343^"~9cimitar^!@cbfrom her or something better from^!%gAuc^!%/House^!8oequip it your off-hand|^!9~ney <0.3815^"F8Stat 17,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<8.7^&!<Marda^!%c^#5~ << Human Rogue
#ssf^&"o53/0,609.63,-8787.7^`'IMarda^!%ce^!!f^\&%$"(#P^""?^*"4377.47,-8752.39^`NFs^!7?^!,Drain 175^!Ujtrainer^!1)rain^"#bclass sp^#.O^#M@s^!7?^!%&N^!5eM^#uN << Warri^aQCWu|^!%@|c#fIlsa^(vi^!",358.25,-8728.28,1^)YT^!",302.6,-8685.53,1^)YT^"!B23.3^!!89.29^&#t160^L#gWu Shen^&#=Ilsa Corbi^#|G^%!)^!!B765.700,-8804.0^aUBC^!6line Lel^"*M^''jon^"L}134335^"'Phiny Bauble^"'Cand thre^"L}13432^!D%[^!#(crawlers^+'C. This is^!D7a 900xp^%GH^'\96529,1,95065^)si6530,3,95065^!#g^%:&therine Lelan^'=FHu^*/e^!!B552.78,-8415^b(pEinris Brightspear|r inside^+O)just ^"'`d earlier, ^!3dthis step^&*~^C'YEinris Brightspea^,Tk^"&c19^!=D8550.3^`&JBaros Alexsto^"=t^#_n9^*b#Humble Beginning^'';Baros Alexston^/:'399^&"4^!#bElf Druid^+"%1347.6192,-8591.2168^_!cTheridr^#=u^&'_^='Q^&!Z^)/zlock^(G>^0ai^*"d988.44,-8942.15,2^)v8^""Z015.33,-8978.9,1^!IiTravel to^!I\Slaughtered Lamb^!6ggo downstair^"=J^#/tlock^,"e029.89,-8971.06^_"?Ursula Deli^(0v^=&u^!!@62^"j'^#!(Ursula Delin^'9JMage^(G>^0ai^*"d874.32,-9014.67,10^#&svel to^"ZGage Tow^(23Mag^,2#885.34,-9006.15^`(Wlshar^#Lc^!#g2137^L44Elshar^#3C << Priest/Paladin^6#5^!#h19742 << Paladin^0#+ << Pries^-"u0^"wd8579.22,2^0"P^(@Hathedra^"KQ^';{Paladi^!*o^&bI78^,'V845^"F#8545^cj|Duthorian Ra^"bl^%Ic780^)DBhe Tome of Divin^!@=^##WDuthorian R^%KT << Paladin^%n+^!#h1974^`MUArthu^!a. Faithfu^!"u^*%*59.13^!2w9.14,1^.-|861.14^!&,3.03^I+S^!!h^(+!Arthu^!a. Faithfu^#Qu^('3sticky
.^%dM^#O}A^#dL^1Ol^%`,did not finish it^-U?#sticky
.^%dM^%M6 A^#dL^)M&^%`,did not finish it^-U?^#!uendOfTheGuid^#H~^+B(73.58,-8867.7^`,IInnkeeper Allis^"1|home >> Se^#CT^"P/stone^*M,^#LV^%?m^-!F^1Oy^#"z^.L&60.2^!"814.5^`.}^#Igeer Jax^!!8^&>9^#=Z3970^%fp[Chunks of Boar Meat]|^!Anband/or^#=Z3970^%fp[Stringy Wolf Meat]|^!Anbto level^!!'^#=Z3971^!=MCooking^"=;^!,Jlat^!F(^":FYour^#=Z3971^!=MCooking^"oBs^!ewmust be 10^%g( t^#)Tat^'LF for^#=Z3972^"=~trider Meat]^+:Gdon't want to or can't do^!?p^0?w^'D/the follow^!kytem^"Bwfaster^%"'s^+!|shortly:^""m^:!e^!!e1^"!_^'!wGrouper^!!I^C%M^!&U^@#s^'BE5469,5,217^!IK^%BC12238,6,1141^)BG769,50,2178,1,0x20,c^""K
.disablecheckbox^'BE2672,50,2178,1,0x20,c^""K
.disablecheckbox^',5^,%p
.^""?c^""K,<1,1^''"^/n4$"0&l$"Q(}^7'&^6%Q^5##^/0"1193.1^!7;328^!~[^`U-nifest Clerk Philmor::268511^(a\Manifest Clerk Philmor::268511^&m6972^!8D^#m'Philmor's Fav^%jg^+?0269.1^#7;0^cb\Gilbert Gray::267118^)tuilbert Gray::267118^'"U50^!t,^#"CFishin' Time^'g950^!t,^%<'Fishin' Tim^%eB^'6@requires Dock^">=^%68^&&<Cook1^-e<^%&;Boat^#(&While wai^!fz^%/fBoat ^#~mdock:^!+nast 818^"[+wCreate^'Z~80^"PLBasic Campfir^"P;w(^%95Profession Book)|r
.use^!9' 818^2c"^!Z>coun^"+11^"Z?coun^#*T1^"Z?count 447^!S{itemcount 447^!%p^+)e50^&)Q^'6@requires^'&eCook1^%68^*!72$#E%q<$"8"E2^%!)^*!73$#Y%q^+&7^u%s3^2#v4^@#_You need 50^:=+^"`?^!`3 in Duskwood^)=>^-='^""/^04&^*:@^'<~^""/th^%`{^D>uwinto^'<4^"`nRoasted^(98^'9+^'<~^""/th^%`{^B>;winto^'<4^"`nCharred^(8k^(!i2550^g0Y^_'N4^2&j5$"M&P$"(",^h,U^_'N5^2&I6$"e&3^c*2^e(.^.-u^D!c^,ek30^#;Y645.4^"=sc#wL^-Id5966^!"{First Aid^"#gw^20/boa^!@P^'?&if^!%he^!zPzone^(?K>> Tak^"z,^.!O^%#*firstaid^)H7^,'s^!'B^="a^-!1>> Tak^"z,^.!O
]=])
TS.Guide:Add([=[

#forever
#version 1
<< Alliance !NightElf
#name 15-17 Darkshore
#group Forever Dungeon Guide (A)
#subgroup Dungeon Guide 1-20
#next 17-18 Hall of Thanes
]=], [=[
step
.goto 1439/1,600.50,6424.66--c:1439,35.743,43.710
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |c#fCerellean Whiteclaw|r
.accept 963 >> Accept For Love Eternal
.target Cerellean Whiteclaw
step
#optional
#completewith next
.goto 1439/1,525.800,6414.800,8 >> Travel up the ramp toward |c#fWizbang Cranktoggle|r
step
.goto 1439/1,519.74,6406.10--c:1439,36.976,44.135
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |c#fWizbang Cranktoggle|r upstairs
.accept 983 >> Accept Buzzbox 827
.target ^0!n^0#1497.08,6427.72^'"k7.322,43.64^`'<Barithras Moonshade^)&A47^(!@Cave Mushrooms^&!*Barithras Moonshade^0#1472.12,6438.51^'"k7.70^!'C393^_"QSentinel Glynda Nal'Shea^(&A4811^(!@The Red Cryst^(%vSentinel Glynda Nal'Shea^0#1397.45,6437.5^("l8.8^"'D416^_"QTharnariun Treetender^(#2211^!+2^#"|Plagued Land^'&.Tharnariun Treetende^1*S362^"*;34.58^'!{9.37^"!k8^`%2Terenthis^)&U84^(#"How Big a Threat?^&"dTerenthis^1*Q03.1^!+>02.100
>>Click^!+#|c#pWanted Poster^)&U8025 >>^#"|WANTED: Jai'vhanel^-+y^+*K77.38,6371.^a)yGubber Blump^(#2114^-)wFamily and^!#5Fishing Pole
.turnin 114^!)wTurn in^!)kFamily and^!#5Fishing Pole
.itemcount 12238,6^&#w^)!8^#"Jlabel WashedA^,";37.75,6363.01,8,^*0(701,45.122^,";42.99,6342.3^(+?6.621,45.59^`(YGwennyth Bly'Leggon^*,M352^)%8Washed Ashore^&#wGwennyth Bly'Leggon^2+e561.66,6343.27^`3Saylai^"1ffeath^")ufp Auberdine >> Get^!&wAuberdine flight path^'8'aylai^"1ffeath^#,j << Dwarf Hunter/Human Hunter/Skyborne Hunter^67aRabidThistle
#loo^,"&272.54,5255.27,0^+"%271.23,4902.88,0^,1S38.91,5131.69,0^+"%272.54,5255.27,40,0^+"%271.23,4902.88,40,0^,1S38.91,5131.69,40,^!3>c#wSend your pet to attack a |c#eThistle Bear|r. Once your pet is stunned by^%*-eThistle Bear|r, abandon your pet^!&|start taming it|r
.train 16828 ^""jCast|r |T132164:0|t[Tam^!!cst] |c#won^2"I to tame^%!4^%34^'!g^&!/7255,1^#,Esticky^%,@BuzzBox1^1&%580.33,6378.94^++n051,44.757^-)15.33,6146.90^++n280,50.071^,@131.15,5998.74^)+n5.275,53.464
.waypoint^)/971,6084.46,60^++n0^!"|.501
.waypoint^'<A0.63,6046.60,60^)+n7.115,52.368
.waypoint^'0[9.65,5990.05,60^)+n7.130,53.663
.waypoint^',+5.20,5922.02^.##740,55.22^0"e606.26,5893.59^,!`5.655,55.872^/!A643.4^!!*7.9^-!a5.088,55.085^/!A^,#n^+!_^}#P^+%F^-#"^)%+^.!?49.41,6213.14^.##523,48.55^1#E85.17,6219.52^,!`5.977,48.40^1"&90.09,6274.67^,!`5.902,47.145^0!A99^!@t348^/%95.759,45.45^1!5^++|^.%5^'+\>>Kill^!->Pygmy Tide Crawlers|r^!.9|c#eYoung Reef Crawlers|r. Loo^!3Pm for their |c#lCrawler Legs|r^#/_You may need to go in^!.fwater for them|r^#/_Even if some of these are gray, still ^%22^!.fquest as i^!.vpart of a chain|r
.^%22 983,1
.mob Pygmy Tide Crawler
.mob Young Reef Crawler
.isOnQues^!FU^15*59.37,6109.83^)"m371,50.920
>>Open^&<-Beached Sea Creature|^%&#it^%%,^!%i^)!. Bone^!C4^&"y3524^#2I^!8eruid
#ah^684CliffspringEnd^%2:G^!8oingQ
.skill herbalism,15^#3gLevel^!48^#3Z6065^!3MHerbalism^"3>to 15 to be able to herb^#3Z4187^!3MEarthroo^#3?for an important class^##?soon. You can unlearn it afterward^'%VIf you would r^!8o purchase 5^#3Z4187^!3MEarthroo^#3?from^#9Ection House later, skip th^!4ie^!?wcollect 2449,5,612^!"ldisablecheckbox^'8jruid
#ssf^684$">&lg^"##^>"p^c%"^U!z^4!8^-&lrequires^)&T^#9f^#!w5^6"mvia^6%~and rarely^"(;attered Chests|^"+-a fu^!'[^(#n^8!}^-&F<1^'8J^/_E^"#'Use^%&M33^""K^'Pq's Hope^'?<|^!1he^!Cu^*>e^*1Scan was^#0Ctrap^!";mak^)0Bimpossi^#&`^%#Z! If it happens to^!*.you^&1Breturn^!>|^%0?give^"2@ask^"!vno^!&Ttra^#(|^#-G2118,1
.unitscan^"Cv^,>euse 7586^2T!3.72,5993.24
>>Run^%\Vthe edg^%0h Furbolg Camp^*/y^%-=^->@^=Cu437.86,6028.61^)2~8.226,52.78^,Av378.72,5749.3^*!V9.129,59.176^:!u5^*8|^7!H418^"=q46.47,5^*8|8.527,54.66^,Bj450.24,5852.41,5^*8|8.037,56.815^,!u46.44,5783.42,5^*8|8.095,58.395^,!u0^!aP5806.17,5^*8|8.696,57.874^8!<1,5^*8|9.129,59.17^!Na$%?'d^#*cinvis^&*T^'25^&1i^**Z^!!&^'1j^&K\^.Wg14,6313.75^*WH34,46.25^/_U^(if|r o^";lground^&Zd^#iu^%ZO^*if^%[>00^)[4^%if41^#*s$#-YB^#Zb^%V+^%ZO^,Uy^%e;68^)[4^NUy^Ht:30.87^"q`02^-%,80^#qF^,Q0^+vL,12^(sV^(s>^2uA^%&Jdock^4v>^!!&$#Uv[SeaT^,'D817^!BO423.18^";/^%sS^#)Kend^%1Qdock, then jump in^#)K^!Jm^'%@2.43^!uy744^;"Bw^!(J^,!}741^!Nh570.95^-_V915.10,6333.84^-_V778.20,623^!dC0^)LCDark^!(C^!lIsh^<KdThresher Ey^,G21001^%IHDark^!(C^!lIsh^+Ht100^%7'^".0^1"#56^!v5311.39^'%@1.841,46.304^-H'Skeletal^!GkTurtl^:G_Turtle Remain^+G14681^&7(^".0w^!(J^--=$#&+2^%0=^40_^LlY$(0~w^#)22118^))'Plagued Lands^&#I2138^)&cleansing^%1/Infected^(k9^0!8^1"Z$"4~o^&:}^*7n^0}?^&|.^!1E^7}F^%#G76^+#=undris Windweave^(k:^8}#445^!t/535.7^(,}8.107,41.16^a{3orbold Steelhand^),n8^!;B^##%Deep Ocean, Vast Sea^'.f^-!1^-6G^.+~32,6556.10^`-iAlanndarian Nightsong^(*H217^)'EEasy Strider Living^('}7^*'oEasy Strider Living^&"fAlanndarian Nightsong
^(~~5469,5^%Pgcooking,<10^&1W^F<\488.69,6564.83^`-iDalmond|r inside
.vendor 418^!;B|c#bBuy as many^#L/363^"ylSmall Brown Pouches^!Kibo^%_N363^"ylBrown Le^"\uSatchels^!Kibas^'J:^!ajhi^&i>bBuy^%yw382^!L#Sharp Arrows^!Kibo^%_N238^"ylHeavy Shots^!Kib^!ajhim unti^"_T Quiver/Ammo Pouch is full|r <<^%~V^%#V^#!B^24<2.36,6581.0^(,17.394,40.128^a.q^.)o^)5+^#*#^%#v^2)q^'*,^!!&^(0-^(Zk Ri^!)a^%'p5^!0o^%L1ashal'Aran^'!+5^)+ATools^%2|Highborne << !so^)2k^0!mxp >16^/)e$#W#\5^!0o^%L1ashal'Aran^(2j^0!mxp >^!O;^:,|$#?#L^0gtMistVei^,#T620.35,6768.76^-Hg602^!6b924.21^-Hg537.82,7023.33^-Hg404.85,7099.7^.I+310.53,7077.48^-Hg620.35,6768.76,5^.I+602^!6b924.21,55$"LHE^*v"2^@1=+|c#wPress Escape^#JD^!y*to -> O^!#[s -> Control^'p+Check "En^!lNInteract Key"^!a9bin^"i\"^&!.^!".T^!+%" ^""@ to a key|^1?|43^!d-^!%|74^*g*13,28.754^#!C==BE AWARE OF YOUR BREATH METER==^&!ESw^!3!der^"~t^#P.outsid^&iQback^%.vboat^&!EO^"Kyarrow location, p^!!{^!2u"^&!.^!".T^!+%" keybin^!aWl^##b^"KCilver Dawning's Lo^!pd|r^"4+outsid^"b?boat^-w!don't want to do^!ul, sw^!3!der^"~t^&P0bottom floor^%.vboa^!#`n l^##b^"KCilver Dawning's Lo^!pd^&5c^,}b2,^4"Y^"Pv^3-i349.11,7133.07^)E`581,27.487$#0&nMist Veil$"T#IMist Veil^A!`2^3!7^/nl^;,.^;2M^;2o^,!?^/1[^,2M^/1[^,2o^C1[^*!.^S1l^*!.^11l$"N\C^*!.197.15,6964.8^'cP41.901,31.339^/jueached^!YnCreatur^)S9472^)h*^1!C^2"43.29,7083.7^'-H41.960,^!{56^6pl411^6pL^%ok^-p,41^!.1^!">C^)"n^;5H^"=4^,`b18.47,6747.53,2^)v}44.62^!__31^-{M8^!%:748.71^-fe^&jQAsterion|^'f#44.168,36.289^13C8^!%:748.7^'Y#44.168,36.289^`L!sterion^&*JAvoid killing^!#[Wild Grells|^"{4|c#eVile Sprites|r en-rout^)dJ^#C;^&&4^2G:^)Vm^1C-^%!D^*.Z54^7F6^#3o^2%D$"J"NWild Grells|^"{4|c#eVile Sprites|r en-rout^)dJ^#C;^&&4^0C,^%!D^*.Z5^%kb^/.B25^!cD735.7^,#}52^!"358^,p}-27.71,6613.17^)!G5.334^!aH93^+!/-77.62,6737.71^)!G6.096^!!64^,%q^+!U5^D!H31.17,6700.03,5^,!H435,37.404^+!/30.65,6665.18,5^,!H443^!>p0^,l"27.38,6629.98,5^,!H493,39.008^+!/5.89,6599.29,5^,!H821,39.71^,%q-27.71,6613.17,5^*!H5.334^!aH93^+!/-16.77,6645.53,5^*!H5.167,38.65^,l"-11.79,6679.89,5^*!H5.091,37.865^,!L38.26,6716.84^,!05.49^!%b019^,!L60.26,6726.84^,!05.831^!s&9^,6y^,':^+!/^7&}-130.68,6753.8^-"H6.90^!&y17^-"h165.06,6754.74^,!07.431,36.15^-"h138.27,6714.04^,!07.022,37.08^."-4^#"T92.34^,!07.166,37.58^,6y-60.00,6725.8^-#a5.827,36.812^)6Q^A*'^760^!!\ Earring^'L@^/0ADeth'ryll Satyrs|r^!!0now^+@n55^%;Y^'!c^";V^(!I^+/"5$"E5e^'/W^"6A^:386^H2v^+7z955^;UT$"11_^'3%^N#CTurnedI^!#n^."aabando^&#nAbando^+#_^54e-31.5^!=!0.72^,/C93,36.47^-.L33.93,6596.58^,-L2^!K077^//,0.94,6727.54^+)\3^""&77^,1W-31.5^!=!0.72,45^,/C93,36.47^-.L67^!*I682.73,45^+)"938^!-w0^.)C7^!*I672.25,45^+)"938,38.04^-)C106.11,6624.48,45^++U53^!/n13^,1W^,%f^-"*^7%F53.99,6688.24^,!J7.26^!0#6^.#d197.09,670^!/f^+!I7.920,37.22^,6:^-%.^+!I^*#n^)HH^.->^0.+^!-qAncient Moonstone Seal^&-\Be aware th^"M4y do not have dynamic respawn^+G[956^&GG^+->^8'I^*!.$"<,'^!.*^;0n7^Z0K6$"F"T^&.37^Z.)6^0"T-157.40,6207.8^("47.314^!"A76
>>^#H<up^%WA|c#pMy^"!5us Red Cryst^+#wcareful^%TNtwo^!JLp of 2^!%bRaging^!%(kins|r west^%TN|c#pMy^"!5us Red Crystal|r as^!%8duos closes^!\'each o^!|@are leashed togeth^"ns^&*14811^&J0sticky^%I|Anaya^-O:9.55,5762.8^.V"110.63,5726.74^-V!12^!CL5606.44^-V!158.64,56^!Q2,0
.waypoint^'O49.55,5762.85^!;,
.waypoint^&O470.30,5772.5^-DW2.311,58.645
.waypoint^&O461.32,5790.36^,;,2.448,58.236
.waypoint^&O410.63,5726^%=(
.waypoint^%#I9^!B85707.6^->?3.447,60.131
.waypoint^%#I74.08,5701.32^,;,3.780,60.275
.w^-"g^+&)^4%218.3^!&%1.4^/!@104,62.563^0"j3^!,N5618^!`K^,#(794,62.16^1"k^+%f^!"E^(1Y^!'!^!hIrunner^&1<he^"?1he^"?vPendant^+0+63,1
.unitscan^"'"^!hIrunn^&td^+'0Relics^,%v46.78,5827.3^,#(670,57.3^-DS191.58,5605.83^)!<1.986,62.46^,6+54.95,5691.19^+G|072,60.507^0"j46.78,5827^!#u^*1v^+"p^-!N209.79,5805.5^"dT^'!+1.7^!(J.888^/!P217.06,5723.59^,!01.597,59.76^1(&86^!IY660^!N_^*!.2.058,61.199^0!P^+"Q^+!/^+"8^/!N0^!H>56^!9B^+!/2.773,63.42^1'Z08.60,5569.8^-!13.253,63.28^0!Q63.27,5617.79^,!03.945^!&?88^/!P^+!{^+!/^;!`98.31,5722^!%w^,">410^!&M84^0.Z3.62,5758^1"C787,58.959^)+gCursed Highbornes|r,^"LQrithing Highborn^![T^%L>Wai^!KEHighborn^;L,^"*<^,<%8^%;pCursed Highborne^#Jkrithing Highborne^#Jkai^!KEHighborn^,JG8^06D301^"/'^!WS^'!Z0.302^!&M31^_8&Sentinel Tysha^!4Zbla^"n[^&73^)gbThe Fal^!5"Ameth^+6tSentinel Ty^*!v^#e{7^%9)^,0+7.96,5576.0^+-w52,63.145^.lU^3!K^,%S3^,u=53^!#C << !sod/Warrior/Rogue/Priest^,/O66.24,5634^*#%2.373,61.815^.lU^%BmFlam^,uN57^,{i57^*{UTheLay^,/O05.52,5770.100^.lUThe Lay^+!C^,%S^!0i^)#P3^##C^)u902^0,=-18.10^!6b9^!G>^(&vJai'vhanel^&%zit^*B|Fea^!?Oof ^)!C^*|G02^&W`^'!C^.kkrequires^%6/^-kjrequires^#>j^%"/^-Dc^,K?$"D*,^&Ed^!(T^%ES^V(G^:q@FurbolgGrind^)!ORabid Thistle Bear^'YJ^(@{^"?py cast|r |T135914:0|t[Rabies] |c#wi^&}tt^!Y;^#1bast enough (Instant Melee: Reduces ALL health regen by 50%^!(#10 Minutes)^*'[213^&15^/")^0-T511^!ib^!>:^'Gf37.10^"4p67^:|!Turtl^,{V2^4{ETurtl^%"d^!W6^#*@^*"A^+&228.28,5942.8^);\39.899,^!d[^,gJ309.81,5878.0^*;\0.181,56.22^,fn369^!e@014^.j<39.267,53.09^,:i337^!9y999^.@b39.754,53.44^.k46^!i;961.1^-i90.234,54.32^-#&^+#J^-!K^D#/^+D0^9"U1^!D4858^.s-39.388,56.6^-ju374^!D<87^/F!39.19^!"P38^-!m^"Z15918.5^,k339.957,55.3^-[+365^!Dt971^.h_39.332,54.07^*8fBlackwood Pathfinde^!fn^%8&Blackwood Windtalke^!(p^)-T^&-E+Blackwood Pathfinde^+-V5,2^"&l+Blackwood ^'""^#*s^*/ATOTH^,,A37.75,6363.0^(,&6.701^!u*22
.subzone 44^!+5Return to Auberdin^#*t^+,@37.75,6363.01,^)e-36.701^!u*2^.FZ2^!`p3^!N,^'"t6.621,45.596^_1KGwennyth Bly'Leggon^*0N^%+8^&Y;^/+(^%0I472^*0?^)+)Creature^&/yGwennyth Bly'Leggon^=/Unex^,7U530.87,6406.02,^)e-36.806^!_a37^+!P600.50,642^!+71^,&j|c#fCerellean Whiteclaw|r on^"YJock^'!05.743^!D`10^:o%600.50,6424.66^'!05.743^!D`10^_%8Cerellean Whitecla^!sL^%6?6^*"\For Love Eter^!lN^#"7Cerellean Whiteclaw^0826^6:l^*`'72.900,643^%:4^e7?Glynda Nal'Shea::2930^!#<^,5k^2!J^'#u8025 >>^%#dWANTED:^.>}^."Y12,6438.5^*7n70^!%z393^y":^)*2811^-<+^(aP^'7.8^"'J^#6zAs Water Cascades^/!3^,!J^1f#67^!m:411.9^(&,7.767^!Kt0^!=9c#wUse the^#:-4865^!:!Empty Water Tube^"9s^"il^',N moonwel^+?:4812^!U6se 1433^#Gq^5up45^!ka535.79^'"m8.107,41.165^`1%orbold Steelhand^)*m8^*/wDeep Ocean, Vast Sea^'/&orbold Steelhand^0*"82^;!?72.32,6556^#GH^[k9lanndarian Nightsong^(='2178^(#uEasy Strider Living^&%N2178^)%AEasy Strider Living^'j)lanndarian Nightsong
.itemcount 5469,5
.s^!?Tcooking,<10^&fI^#Gq^.3=492.36,6581^)II37.394^!>"28^_%,Thundris^!9bweav^"la^&H-^*"NTools^%mc^(U%^#",Thundris^!9bweave^'uq^(Is^;(A397.45,6437.5^(3|8.8^"1q41^`7'Tharnariun Treetend^"la^&"Z3^*"NCleansing^%mcInfected^(#.39^*Q}arnariun's Hop^'5(Tharnariun Treete^":+^-%o21^<(B$"A%A^o"B^&v{^'!B^*!.362.74,6434.5^((!9^!U|43.48^`2cTerenthi^!@g^&,l5^)"mHow Big a Threat?^'!werenthi^/PT^<:a368.83,6450.38,6^,Fm80^!lH2^.CD6.56,6447.20,6 >> Go upstairs^*I.62^!!V94^1%`84.3^!((1.43^)!h0^"'m55^`3v^&6jElissa Starbreeze|r^&!*^'bF6^!#(^(b6Tow^"Y_Althalaxx^/6tElissa Starbreez^1DY^E}f^+Of^N}%2^"|H^!,W$"A|>^'=b^*8f^0<}^'=6^.h2ragments W^!jU^1<E^!z)674^*V|44.168,36.289^`7=^"!w^!c1^&2k7^*GZashal^#[s^+d<^&5>^"!wn^;)FCrab^#Go$#_Zz^#:o^(#n^,>!.88,7433^#Gk^K`!^),+^5_?^++7386.39,7219.83^!=b^=B*Samp^!p_^.A_base^%)ICliffspring Ri^#97^'A476^'A(235^%K)^!_&^++7571.03,7195.64^(/&53.629,26.05^,Z>-60^!W.7002.5^)|T54.204,30.47^,H+-31^!v}7008.01^)Wb9.775,30.35^,.j-260.89,717^!{:^(Wa8.894,26.51^,Z>-203.77,714^!#<6^*`\8.022,27.19^,`B^-!W6^*`\^7!;-304.38,7194^!4G^*`\9.558^!#'8^,S5-326.91,7132.02,6^*`\9.902,27.51^-!i^!"36,7093.51,6^*`\9.776,28^!K)^*!.^-"46^*`\^8!u386.91^""f11,6^)\,50.818^!"I86^+!/-378.46,6935.96,6^)\,50.689,32^!H-^*!.-416^!Ch922.07,6^)\,51^!c"32.31^,`B^-"m^+![^8)L588.72,7082.8^-"z3^!g*28.638^-*T33.04,7111.4^-"z3.049,27.98^-#w51^#&\8^!&\^+![2.76^!&y31^,`,^-*E^+![^***$#`0Z^F;Z-656^!+?904.52,2^,('934,32.7^-@k-667.91,6866.13,40^!7lravel to^31B Cave^'%I5.108,33.60^"0j << Drui^,pj-660.18,6874.4^!C=^/2,776^(1s^)1=Falls^"1her^##5^"aHw^!:&^#1Pentranc^71F Cav^+~v612^!0y^'7O612^#P3^*!.-690.31,675^!sG12,^,jP-706^!oC748.23,12,^,jP-719.13,6787.530,12,0
>>^!|4^%|(Scaber Stalk^%iOa^!|%Death Cap^'aLgrou^!}6|c#wStay^%!-upper section. I^!#cre is not^0!?^&#ud^%#etop side, drop down^!!Cget one from^!!*southern room below^4*e|c#eStormscale Wave Ri^#oH^)*E83^"%QAqua Jet^"%,(Ranged ^#)[: Deals damage to nearby enemies^!!Cknock^!*Lm back) - make sure you're not in a positio^!gbget knocked of^"#cupper leve^&Auc^-#F947,^/'E3^!L7877.49,8^."0679.17,68^!BZ,8^."0666.73,6819.4^!lC^-"w80.48,6779^5![$"(",80.48,6779^5![^)",^,"M^-1d685.72,6746.49^#){deathskip >> Die^!#frespawn^%'1^'c>graveyard^'IUpirit Heal^&u"^'.>^#?oaveto^!c>^-Bq^'*WEnd^.t.^',{^,sn^%?p^'*WE^-~_$"FZF476^*LdT^118^:a-^3n2$#Ff:^1cW^/cm^+2t^([-^,0e$"9fK^#!(61^+w}The Principal Source^&%o61^"~I^#%\Gathe^!'\^!76^)~*^3#f^8#%^+`U612^,>y$"3&~61^"~I^#%\Gathe^!'\^!76^)~*^3#f^%#%!^08h48^!->6506.3^*po^!B}1.83^aQ5rchaeologist Holle^)KO72^+a<e Absent Minded Prospecto^'-S^1!m^1bI$#el3^7-4438.64^|{Q^"8mChoo^*>;5641^!8)Curvewood Dagg^%=cas^!BUshould try to save a^%84641^!8)Da^'!Zfor your^#!32290^!!(Poison^#HTq^!/Vlater|r << Rogue^)bd^!*p^)-}^.av^.f%^,"?^1#P97.08,6427.72^*502^!hG64^`+}Barithras^!c|shad^!(L^%`84^*`/Cave Mushroom^(fU4^)1WOnu^&#sBarithras^!c|shad^1'Q504^!)k402.^!)H^+YiWanted Post^*mC47^"EM^#%/WANTED: Murkdeep!^0#P537.75,6363.0^!?+^'%o6.701,45.^.5H542.99,6342.3^'g;36.621,45.59^`,nGwennyth Bly'Leggon^*#a^%a3^&f"^/a"^%"tGwennyth Bly'Leggon^#"W^(2b^*<HTotL^+!<766.22,6591.7^(;*3.213,39.883
.^!<(Teldrassil^!#Mak^!(w boa^!i(Darnassus
.zone^!=aDarnassu^"p&^12b^#;\^!/|Lesson^,<JTotL^'!<8/1,965.80,8780.95
.^!<(Darnassus^!#Mak^!(w purple portal in^*"v^3P\57/1,2563.98,10179.^a7tMathrengyl^!Snwalk^+{:^!u`^#(YA ^"", to Learn
.trainer^#A{in^!-f class spells^&%YMathrengyl^!Snwalk^#0I^2"L^0SUabandon^&48bando^",n^54% to ^#(jthe ^"-@Trouble In Darkshore?^7"Q^0"#cast 1896^!(`Cast Teleport:^!)`glade^("iMoongl^%)V^/PW50^"gS7^!*V8019.01^_'6Dendrite^"ySlaz^),#^"&/^&u<^/%~^%&6^*6~ria^&MwLak^'+NDendrite^"ySla^#yI^1!5^!gS595.43,7697.24
>>Swim^"'vLake Elune'Ara
>>Open^"Q[pBa^!"`Cont^!%h|r. ^!Syit^![?a^"Vq12^"l!Shrine Bauble]^#4wIt may ^"I?in diff^!}~ locations under^!V3^"Millect 15877,1,29,1^J%&^E!z^'Gn^#"+^;%P212.85,7854.6^!LZ^/_w^3#+^)qZ^##"of Remulos tr^"@3^'c#9^&p{5877^-!|^"/&^*.a^#%9224.18,7874.2^!_}^Z>Sajarri^)&i^!&1^&8c^/&#^%&97^!Ef^1&,Sea Lio^'8DTajarri^#4.h^!..Hearth to ^!W-wind^((G^!W-wind City^((GIronforg^,5B53/0,566.600,-8845.5^a-1Elaine^!#Hs::483^!%1^"#/Elaine^!#Hs::483^'<{7220 >>^%#}Philmor's Favo^'2e972^!L;^'I%ehouse Good^"44^-"'8.3^"!o62.200^"&f27719^!<D^/'k2762^!'QGatehouse Shipmen^#`(in front^%#B|c#pGatehouse Door|r upstai^!kH^(W\72^!du^)U#Gatehous^'|C^v!{Elaine^!#Hs::483^!%1^"#/Elaine^!#Hs::483^'<{72^!L;^%#}Gatehouse Good^6443/0,109^!#",-8741.7^a"}Theridran^!"&^&80^=8&Theridran^)<&un Morogh^6): << Warlock^Cn~^!#4988.44,-8942.15^!n>^'!+3/0,1015.33,-8978.9,1^">7^&\1The Slaughtered Lamb^"gCo^!gH^"#q^)<&un Morogh^6): << Warlock^'!+3/0,1029.89,-8971.0^`?BUrsula Delin^"9/^G>'^)!-^):l^D"dMage^H%P874.32,-9014.67,1^0tSMage Tower^O"oMag^,*5885.34,-9006.15^a)pshari^,&n^>={Elshari^P&3Priest/Paladin^H%P809.52,-8579.22,^!3-^,%u^(5<athedral^P"5^#!S^`[Hthur^!%jFaithful|r^+!/85^!vG-8559.14,1^.*l861.14,-8573.03^J"nArthur^!%jFaithful^V"5^`Ocrother Joshua|r^+!/862^"(z519.61^J"n^+"#^O#CHunte^,!p552.78,-8415.7^`F-Einris Br^!dCpea^"`)^G!KEinris Br^!dCpea^P+d^#YC^)!m377.47,-875^#TI^Z"cOsbor^N.'Osborn^"LK^!dD M^U29rio^!c6^Y#-Wu|r or^!"OIls^.(n358.25,-8728.28,15^-+G302.6,-8685.53,15^-+G323.3,-8689.29^J"AWu She^'B%Ilsa Corb^M/;^,'.01.2^!9j468.6^aL*Wilder Thistlenettl^)hT16^!\`^%\1h^%'{. . .^&>p16^)\6C^"GTing Memorie^'!{Wilder This^&"9^i-`3.22,-8422^bIeKarrina Mekend^!&z^3%kpet^-%LKarrina Mekend^L-a^+#J634.7^!#7390.8^a?SShoni^#J|ilent^)WJ0^*bgUnderground Assault^'f\honi^#J|ilent^L#~^,TAramIF^-H)2^#J"385^!J"^/Be522.0^"#T52.101
.sub^!bP2257 >>Ente^"6ADeepr^!pZam^2!J^2!b^!!5^"QO^&b>Deepr^!pZam^%9U^&!? si^!f3^_aConty|r on^!!omiddle platform on^"qH^%!> sid^!Pnthe Deepr^!pZam^#QPSkip this ^!'Cif^!nGare level 18 or abov^))/6661^("@Deeprun Rat Roundup^'_Sonty
.xp >1^%S(^*}Y66^!**^.I_394^"IGRat Catche^!Pdlut^#Wzon |c#e^("(s|r in^!#5^-#-^*NJ6661^&WA7117
.mob^)")^&!U^!!IC^%NE^%!C^c%Hin^!#5^/&k^#LB^%"7^%L3^?"(^)N5^%'u^!'!^'#?^)h8tram^!Gme^!&p^<&L]=])
TS.Guide:Add([=[

#forever
#version 1
<< Alliance
#group Forever Dungeon Guide (A)
#subgroup Dungeon Guide 1-20
#name 17-18 Hall of Thanes
#next 18-19 Ruins of Lordaeron
#displayname 16-17 Hall of Thanes << NightElf
]=], [=[
step << Skyborne
.goto 1455/0,-1152.40,-4821.13
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |c#fGryth Thurden|r
.fp Ironforge >> Get the Ironforge flight path
.target Gryth Thurden
step << !NightElf
#completewith OII
+|c#wYou will now complete a pre-quest for the Hall of Thanes, then run the dungeon|r
step << !NightElf
#completewith OII
.zone Dun Morogh >> Travel to Dun Morogh
step << !NightElf
#label QuarryStart
.goto 1426/0,-1394.24,-5797.83
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTa^'&fEarthseer Fars^"&Maccept 96392 >> Accept Farsen's Watc^'%wEarthseer Fars^2%a.isOnQ^!#o96392^=!z.gossipoption 139831^!"\^(&gEarthseer Farsen|r to view his farsight
>>^%%5can cancel^!#FFars^!&"once^!#Fobjective^&%%s|r^&%vEarthseer Fars^2%a.isOnQ^!#o96392
.aura -1293681 >> |c#wPress ESCAPE to cancel^!#FFarsight^(#:skip^u!z^:'v^c%4^&*z^!"o,1
.skip^"&(^J#K^s!w^:'v^"%4^C"O.turnin^''MTurn in^['=^*!w2009.87,-5860.22,40,0^,!z2034.49,-5922.60
>>Kill |c#eDark^!,) Spies|r. Loo^!,.m^&*d|T237385:0|t[|c#l^'!FMap|r]
.use 274268 ^"#iUs^!'4|r |T237385:0|t[|c#l^'!FMap|r]^!)Sto star^"2,^!0g^"&wllect 274268,1,96391,1^*-T^!)W^#-AUnderground Map
.mob ^)!Fy^7/9^!/i$"5.m^(#8^"+o^##'Underground Map^*-T3^(-EOld^(2'Incursion^I"m#^"+}al
.is^!)tC^)&q^-!w$"3%00^)"uNip 'Em i^"6ABud^;"%^,5}EnterHoT^"71^!4y looking^!(-a group^46e^#/-^(!Q^#%IIn^&"8^,5}EnterHoT^#5i^*8>^'5P^&"8^!!g
#requires In^&"8^,5}EnterHoT^-9Z054.30^!9C43.200,1^)(}^#9O081.90^!9C50.100,1^)(}^#9O082.80^!9C86.000,1^)(}^&!G7.7^"!;2^"!h^*!.^%!G10^%"250^!!g1^"&b^"#2down into^,)9via^!'+King Magni's|r room^""}^%!)^"!G971^%!=20.700^_'hAfadra Dunwall^,9U4^()CThe Restless Dea^'&@Afadra Dunwall^:&&^%!)^"!G996^!![^"?=^4"'972^!!3-4803^/!3^"!G988^&!g4.4^!!1^%5UDrop down onto^!%>ramp below^%%+^%!)^"!G968^!"(-^!">^b&#Thom Filch^*%,40^)/:Important Heirlooms^&#YThom Filc^"A/^%*k^'#,enable^#B- HO^.#%3^"(|^&'c
.sub^!*;16919 >>^"#-^0+4^1#@FaldrimAnvilmar
>>^%4( |c#pDwarven Heirlooms|r o^",>^#/Qthrough^0+4^-9O^#2Iplenty of these a^"2[end of^)B2 as we^"%.^(8g403,1^1#@FaldrimAnvilmar^)4GEnraged Apparitions|r and^!!?Tormented Soul^/>{4,1^"7s+^/!: slain (15)^,>w4,2^"7s+Tormented Soul slain (10)^"!m^_K7hostly Attendan^!8`^(+55^('%An Ancient Grudge^'Inhostly Attendant^*&K^8!V^#!V ^%!N^.>z5,1^"7s^#!V ^&!N^0!lnext^"1hReturn ^"(b|r^"JWhostly Attendan^%A-^`K8^1%a^(8i^!%>^%8V^N%2^Z(>^")j^&:6this^!Nwas you may not have a cha^!E1o finish it late^/#'$"%'L^+"MToU$"z*`^)FPurgen Dirgehammer^&F6hi^"F*^!E,urgen Dirgehammer's Head^.%K3^%%9Durgen Dirgehamme^%)Z^"*_^"##Click^&"vTrea^"!l^!Adstanding^)+Q842^)3"The Trea^"!l^!Adstanding^"!'^m"}^4!8^0<F|c#wExi^"!_^+":. Fastest way is running stra^!K;^!4fthe corridor from^!!Ofinal boss^!8V|r^&1Yskip^"1N^%!)$"14B^&.Y^#9o^%.G^J9a^/0?^-@I06.6^#A|1.6^4<169^%@a41.5^4<16^&B!07.5^4<193.5^""!17.6^5<1^!!w^!Az7^!?(^2@N2^&<>42^5AH994^%<=43^#AH >> ^'0(^1>7 up^&;H$";??^(.Y^!Cn^%'i^[Cb^2'"30^%(~31^7F|9^"F+-4830^#Af^0#p79^%&g84^7GE58^(#Y^"%i^(F"up to^"AAto towar^!3?^(EP Bronzebeard^3A6^!#_^#&f65^c")^'EO Bronzebear^!-v^(!,^*'n^7N#^#!+^%,Y^%'i^9,H^%'Q^3"I^&TCShaman^/Li6^#+C642.4^a#2Eldrun Stormbreaker::258098^)e.ldrun Stormbreaker::258098
.trainer^#%;in your class spell^"Cl << Priest/Paladin/Mage^`.foldren Deepiron|r << Pries^!es^Y#,Brandur^!!o^%4E << Paladin^_#0Dink^"!p^!#p^,/428.48,-4614.620 << ^!#p^,/412.88,-4625.99^("t^+'B896.55,-4601.68^)!n^A%P^&39^,#)^("t^%%z^/"'^)!n^%%zDink << ^!#p^%%,Warlock/Rogu^`#mBriarthor^#"wWarlock^_!cFenthwick^"!pRogu^/u1^!13,-4615.14,15,0 << Warlock^.u011.62,-4599.0^!&~^5!920.72,-4650.1^"'H^#!j^H&B^'"y^*!=^#%,^&!{^'!n^,#t^.!234.2^"!L0.39^!!B^.!230.26^#&Z27^`,{Jubahl Corpseseek^"D#vendo^!&<|c#bBuy^!gn133738^!gcGrimoire of Sacrifice (Rank 1)]^&%.Jubahl Corpseseeker^#&D 20381^#;%^#!=rior/Hunte^!Do^Y"ZRegnus Thu^"j4anite^"(n^e!iBilban Tosslespann^%.k^#!q^-%Q266.02,-5006.57^!'>^#!i^,%P234.65,-5035.67^(!v^J'4Regnus Thu^"j4anite << ^#!i^&&jilban Tosslespann^"+9^#!q^&!|^"!i/Druid^_!cBuliwyf Stonehan^"5%^""+66^''+Guns << ^#!i^#"-19^!V{^"''2h Maces << Druid^.%Q97.27,-5041.49^'#_^-"6
]=])
TS.Guide:Add([=[

#forever
#version 1
<< Alliance
#group Forever Dungeon Guide (A)
#subgroup Dungeon Guide 1-20
#name 18-19 Ruins of Lordaeron
#next 19-20 Deadmines
#displayname 17-18 Ruins of Lordaeron << NightElf
]=], [=[
step
#completewith EnterRoL
+|c#wYou will now run Ruins of Lordaeron|r
>>|c#wAll the quests are picked up inside the dungeon|r
step
.goto 1455/0,-1152.400,-4821.100
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |c#fGryth Thurden|r
>>|c#wIf you do not have the Wetlands flight path, skip this step|r
.fly Wetlands >> Fly to Wetlands
.target Gryth Thurden
.zoneskip Ironforge,1
step
.goto 1426/0,-826.400,-5027.100,30,0
.goto 1426/0,-721.900,-5078.900,30,0
.goto 1426/0,-426.500,-5181.000,70,0
.goto 142^!!F230^#"1154.600,8^*!.^!!F65^!!4-5115^!!4100 >> |c#wExit^'"U. Travel to^!#mDun Morogh ->^'#9death^!"Zlocati^!&K^'"a^'#%^&"`Hillsbrad Foothills
.sub^&"`150
.sub^&"`1661^1"I288.09,-5002.25,15,0--c:1426,30.741,34.269^'!+6/0,284.59,-4978.58,15,0--c:1426,30.812,33.548^'!+6/0,272.38,-4945.58,15,0--c:1426,31.060,32.543^'!+6/0,253.71,-4939.44,15,0--c:1426,31.439,32.356^'!+6/0,242.09,-4850.13,15,0--c:1426,31.675,29.63^-![15.7^!!E21.9^-!<2.209,28.777^+!Z194.32,-4787.8^-"V2.645,27.74^''U15/0,191.72,-4741.19^(!;15,44.910,52.022^&!Z15/0,191.72,-4743.07^"!615,44.910,52.03^'%L 207 ^"*}Climb^!&jmountain, then walk down past^!&jjagged pattern until your zone changes^%&m^%&+^*&8^f%t15^!".4.0285,-4708.3416,-1^&!Z37^!).74.700,-3341^"'j1^#*~Jump off^!&jmountain toward^!!5north or north-west|r
.^',E>> Die and respawn a^"#fBaradin Bay^!10Spirit Healer|r^&/iSpirit Heale^j#%^+3\next^-!k39.8^!!T657.90^(%F15^!-,Swim over to Menethil Harbo^K#%^/"=^"!b782^"-=3793.2^a1oShellei Brondir^!01p Menethil Harbor >> Ge^"#f^10V^&/iSh^*!t^f#Y581^#%;72^!7s^"#Y^1#M >> Tak^"6Qboat to Southshore^?1<4/^!302.15,-715.14^_"ZDarla Harri^!)zfp Southshore^)!LSouthshore^2!8Darla Harri^7#:^8%c24^!7{36^"(K535^!%;125^%2~NOTE: You may encounter higher level |c#eLions|r^!'B|c#eBears|r on^!!Ewa^!;cth^*&biel^!/p^".0Be careful of Horde players i^"<Zare on a PVP serv^",e^'"g424^%;(#label^'?:.enable^#>. ROL^,"=47^".8249^!.810^)9>16/0,68^#=h6.200,1^*:216/0,45.300,25^":a15^)9>1^!915^".C812^!9D10^*9>0/0,7^!9D1530^!9y^+9h0^!9V^"&w1668^!9D2^*9>0^!%b6^!9D169^")b1^*9>0^!%b5.200,1779^!9D15^)9=0/0,6.300,1791^!9y25^)9=0/0,4.300,1847^!9y1^)9>58/0,238^!.81872^!"4^*"p^!!.170^!#k180^"#l20 >>^+>O^/Dm in Undercity.^"&N^)D+^2'Thigh^/(C,^)(-,^!(-Spide^"(%r^!(-Murloc^!(4s^!'.run^!0b^'DYs soon as^!'.e^!(NUndercity^!'.^!D|be automatically^!&~fl^!6@, becoming attackable by|r^!(-^!'>^%C|^\+CCap^!3lTruma^!=uaccept 952^"0lAccept Abomi^!&B Creature^'AKCap^!3lTruman^#&\sticky^%&VBaronHead
>>Kil^"&=T^"8zon|r. Loot him fo^"&l|c#lHead o^"9t^!!0|r
.^%/C^""*,1
.mob T^"8zo^#!F>>Loot all mobs fo^"&l|T133328:0|t[|c#lBloodied Insignia|r]
.use 26853^&.kUs^!27|r |T133328:0|t[|c#lBloodied Insignia|r]^!.gto star^"07^!JC|r
.collect 268535,1,95195,1^("219^!.k^#!}Bloodied Insignia^3!EloodiedInsignia
>>Loot all mobs fo^!&li^!#;lBloodied Insignia^!0O^%/C 95195^&,[^+!>Crestof^&'-
>>Loo^"07|T4504543:0|t[|c#lCrest^,Je]^%3oground or hanging^"2uwall^#+>Keep an eye out^#"Wis. It can ^">zin many different^&Ios^!4#be h^!?To see|r^'&&79^1%v^A!E^E%;79^"#l89^+#d89^(#P^/!5^4!~umpledPaper
>>Click^%'OpCrumpled Paper^'3qground nea^"*1Rath'mael^&+@You can do^"Mnafter you've killed him^))*241^)#QRemember That I Love You^#!~requires^(('^-!:^-)v^,!:^.(c^,!:^+#?^=;;^33Q^"!d|c#wDie to any^")Y^%V}o get bac^!/=the^#%U^#-=instance faster.^!,tgraveyard is r^!;qout^&V{instance porta^'"HDo NOT s^"D:res! Run back as a^#+b2331^!&!Ghost^"%`in^#3/instance portal^y0!^!"D^./5^!%_is back^%Do^"%T^#-=^'_f.turnin^'4mTur^!,v^N4Z.h^!D'Hearth^!Cptormwind << !NightElf
.h^!D'Hearth to^'W@ << NightElf^1Zu^(>PStormwind City^#&moptional^-_U319.2893,-4839.7968^#9~^!D>Stormwind City^*D&tram^!Cptormwin^"'u << NightElf^'&Q3/0,63^#K}8390.8^cG.oni^!!&Shilen^!+;^#(d204^)4h^!6o^#)WAssault^(EYoni^!!&Shilent^!"V^*#9^0%K^!#"00.22,-8426.93^_"iFuren Longbeard^('o1338^)'_^!#Gpike's Orde^'P5Furen Longbeard
.isOnQuest 1338^!!&^7#9501^!?T-84^!AS^!Qd^Y"eWild^!.=istlenettl^!2<^#!m167^(!bOh Brother. . .^&!o168^)0e^"1/ing Memori^('=Wild^!.=istlenettle^!!&^*#9^9,a3/0,43^"B&-8524.50^.EN^!!508^!Hb-8478^"Ey^)F7^#%52^"gp8358^"GW^!2(^+E"^'*kLibrar^"+O^+%J^'%a^!6g^,%>3^"g>-83^#P=^\#{Lady Dena Kennedy^&0TS^!KOlks a^"(Js^!M_ly i^"5TRoyal Gallery^*-l^#6e^%&9^06T^%"(Lady Dena Kenned^"+O^+%J^'%a^!4P^+!?744^"I186^!k0^`#}Orphan Matron^""Ninga^"*'^%#C^%:P^%#3^6:A^(<p61^A:L^%"t^*!.^""Ninga^2(j^'-lis^!"?TurnedIn$"6":^""Ninga^**'95161^A:L^%"t^*!.^""Ninga^0(j Rogue^+"4377.61,-8752.3^`%}Osborne^&*|Ensure^!NStrai^!:5T13605^"I:Lockpicking^";i^#Nl^"zKeed i^"D~^!iZ^!"* class^"C0^!Ns^!'hrain 1804^#-#in^!;~605^"I:Pick Lock]^'"bsborn^"6K^!"3 Man
.xp >2^!Jaxp <18^#F`$"3"7Osborne^&*|Ensure^!NStrai^!:5T13605^"I:Lockpicking^";i^#Nl^"zKeed i^"D~^!iZ^!"* class^"C0^!Ns^!'hrain 1804^#-#in^!;~605^"I:Pick Lock]
.traine^!alTrain^"i[^"!~spe^!fg^>&!<^!%Y^4%H^=4B374.1^!#|62.88^03k326.66,-8818.01^03k323.43,-8817.83,^!-M^'W<SI:7 Headquarters^&y{up stairs^%m1|c#fRenzik "T^"9{v"^#A?^0%D^\#oRenzik "T^"9{v"^):_28^+*"dridge Rendezvous^,%262.55,-8819.80^&&#Renzik "T^"9{v"^=<,73.58,-8867.76^_#UInnkeeper Allis^"(mhom^!ihSet^"(&^"D3ston^!IQ^,CL^%!lInnkeeper Allison
.bind^%PD 16509^<!O484^#<z832.5^a7kDungar^!=[drink^%iz^&8c^)if^&8cF^"iKP^*iDungar^!=[drink^=8O9^,1Q52^%7z954^c15General Marcus Jonath^"ba^'<3^"\,^%9H^/[|^%"|^2!6^#Jo^,JI$%-;3^'JE$#g7v^((5$#+O.^((5$#WJB^(#v$"sGW^3/@$#mLS^3/@$#F1d$%YCC$%(%h^tF,^-%h$#=E!^-#Q$#*I)Warrio^!'<^Z6Ju|r o^!nYfIlsa|r^,"B58.25,-8728.28^03)302.6,-8685.53^03)323.3,-8689.29^J%OWu She^'/FIlsa Corbi^1#iHunter^,.c52.78,-8415.7^`.AEinris B^!yqspear|r^#zd^J#/Einris B^!yqspear^0">Druid^+"%1347.6192,-8591.2168^_!cTheridr^#3}^G#,Theridr^2+BWarlock^(B_^=*z988.44,-8942.15^0*"1015.33,-8978.9^.98^!&Ilaughtered Lamb and go down^")+^)&@lock^+"%1029.89,-8971.0^`M+Ursula Deli^!4=^I%nUrsula Deline^0%5Mage^H#w874.32,-9014.67,1^"|z^*?SMage Towe^'/)Mag^,5G885.34,-9006.15^_!cElshari^M%sElshar^2)fPriest/Paladin^H#w809.5^!&m79.22,2^"|z^4?SCathedral^&"6Paladin^_!cArthu^"6@Faithful^-2+859.13,-8559.14,1^.*a861.14^!"I3.03^J%!Arthu^"6@Faithful^6#D^_!c^#H` Joshu^.2,862^");519.61^J%!^#H` Joshua^(#D]=])
TS.Guide:Add([=[

#forever
#version 1
<< Alliance
#group Forever Dungeon Guide (A)
#subgroup Dungeon Guide 1-20
#name 19-20 Deadmines
#displayname 18-20 Deadmines/Redridge << NightElf
#next 20-21 Darkshore/Ashenvale
]=], [=[
step
#optional
.goto 1453/0,673.58,-8867.76
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |c#fInnkeeper Allison|r
.home >> Set your Hearthstone to Stormwind City
.target Innkeeper Allison
.bindlocation 16509
step << !NightElf !Dwarf/!Hunter
#completewith TDB1
.goto 1453/0,484.200,-8832.500
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |c#fDungar Longdrink|r
.fly Westfall >> Fly to Westfall
.target Dungar Longdrink
step << Dwarf Hunter/NightElf
#optional
#completewith TDB1
.zone Westfal^!"@Exit^'&(. Travel^*"8^"'slabel^"!4^\#EGryan Stoutmantle|r^&",Gryan Stoutmantle^&#i36/0,1045.12,-10508.80
.accept 65 >> Accept The Defias Brotherhood^'%BSkyborne^,!BRRDB^<#i,-^'#j36/0,1037.42,-10628.27,-1^q#F or^!"hThor^%"ORedridg^!&D^#";Redridge Mountains^:%=.fp^*'|Get th^('}flight path << ^%!</^)(Y^7)!^%&;Thor^"(%skip^0!U^"(%skip Elwynn Forest^"'G.isQuestAvailable 132^'#>3/0,-1906.400,-9606.800^#(%^0!T>>^('\^/!T^&%.^%!</^%%#/^)(Y^'#>3/0,-1906.400,-9606.8^a*>Guard Parke^!!t^#%Z244^(%OEncroaching Gnolls^'&<uard Parker^&%.^%!</^%%#/^)(Y^,#E2237.93,-9443.6^a0>eputy Feld^"2Dturnin^%"'Turn in^9!uDeputy Feldon^"&3^\#"Foreman Oslow|^-#F2268.32,-9279.12^&"/12^-+QLost Too^(!cForeman Oslow^*-H^**i^"#<2164.56,-9213.10,8,0^,#E2145.67,-9231.49^_##Wiley^!'mBlack|r inside upstairs^&&g^"1S^%&T^41E^&#c32^?1P^%#:^,!B^&(HRogu^(2#^#">80.19,-9328.2^`/{Lucius^)&i281^)&Y^&+'Rendezvous^')/282^(#UAlther's Mi^(5%Luciu^"*q^_")Shaw^"&j^"#8Shawn^.%(07.10,-9351.5^'#e3741^(#UHilary's Necklace^&&"c#wJump into^!!=Lake|r
>>Open^!!3|c#pGlinting Mud|r. Loot it f^"5%l^.![^!!*|c#wIt has multiple spawn ^%=Is in^)!3^-&P74^"*s386.56^1)L7.41,-9308.0^0)M090.96,-9373.82^.)L1986.76^!&;4.30^/)L246.4^""#9.92^/)L309.57,-9376.2^0)M397.7^!"#63.97^.)L1986.76^!&;4.30,70^/)L397.7^!"#63.97,70,0
.^%6z^!!m,1^%!HOpen^!!3|c#pSunken Chest|r. Loot it f^"5%l^!*,'s^!*Cbox^/+,472.1^!"h66.72^("1125^#"!^',W^+<vnext
.sub^!7J97^+73^+*S^:,\696^#0n28.24--c:1433,51.846,45.11^!E9c#wYou MUST do this^!!Kyour|r |T132290:0|t[Poisons] |c#wquest lat^!51^"'7Stand o^"!pwaypoint^&&y. Posi^!CA^!D0camera and cursor until you can click 3^!!kPractice Lockboxes|r at once without having to move anything|r
.skill lockpicking,80 ^"'7^*!tPractice Lockboxes|r o^"!pground in^+*T until^!D1|r |T136058^!%ML^'"4] ^"";is 80|^':C^2&_700.75^!&@2.07^%(s|c#p^"08's^%!f^-(S^#!wlToken of Thievery|r^('i2282,1^1"=<80^'({$"17p^#19^#6Q^)3g^B6?^'&c^i2)^*0>^<2H^(1:^!0\^%1*^/,p^_"Y^"3B^(!n^"3B^/5,5^!Q;^&4o^#!8^%4_^%!)^34L^(-K^'L6sticky
.destroy 790^!-#Destro^"8a|T13432^"'zCertificate^)&E]. You don't need i^#D)^1-A^-?o4.9^!B%435.3^aAwAriena^"K_feath^"A(^EM7Ariena^"K_feath^#@?$"SK,^%+k^"@V^FA&^DPi^,%vSW^)C*^2OI^_"W^)N0^'Y2^'#2^&T!^+L2^,[!^8%u^!Op374.11,-8762.88,2^)6s^!Op326.66,-8818.01,2^)6s^!Op323.43,-8817.83,10^!T+nte^"-ySI:7 Headquarters^&Suup ^"A; toward^!!zMaster Mathias^!<Q^#.{^%C4SW^-O}362.2^!bN15.23^_&5^3!\^''t^JF~^*As^<F>^0!\^m1"^3!\^&C{36^!"A^#'2^%!Tand^!"7^"''^0!4^!bN15.23^&%%^0!\
.xp <2^&3%#ah^,be60.2^!bN14.55^`+3uctioneer Jax^!Qw^!<7bBu^"2Ufollowing item^">yf^""Kt^"&fs at^'03shortly:^'FGf^!=J^"2"want to or can't^%?", ^!YP^!>|step^">AT132794^!2FFlask of Oil]
.collect 814,5,103,1^'/suctioneer Jax^%Q0^+*d^!)=DM^teH^;ei^_dN^0.929^%.#78^v/M^#-.^+9m^>,u^HSd^/4c^&j)ruid^,"=166^#ej0653.2^a7K^'m'H^'6V^.m.H^#5q^>mc^,hu^A1'^""4459.17,-11024.47,5^"-&^&FIMoonbroo^2"C459.17,-11024.47
.li^(iB,44.50,69.62,44.50,69.62,45.08,69.40,45.21,69.35,45.63,68.69,45.85,67.73^!!92,66.9^!!.52,65.71^!!91,64.95,44.28,63.88,44.26,62.80,^!c),59.89,43.37,58.42,43.26,57.01,43.12,54.24,42.15,52.74,41.74,51.42,41.48,49.89,40.91,48.71,38.93,46.05,38.51,45.46,37.8^!!:54,36.60,44.21,36.06,43.86,3^!:?43.49,33.92,43.21,32.56,43.05,31.34^!!a4,32.56,43.05,33.92,43.21,3^!:?43.49,36.06,43.86,36.26,43.77,36.87,42.87,36.95,40.85,37.04,39.79,37.91,36.98,39.06,3^!@,40.48,34.31,41.27,32.87,41.76,31.27,42.26,30.26,43.20,28.99,44.29,28.19,44.64,26.85^!!a7,24.94,44.64,26.85,44.29,28.19,43.20,2^"!m^)"#^)"0^)"<^("H^)"V^*"e^)"p^)"~^+#-^)#7$"2%L^'%Z^)%j^)%w^(&'^)&4^*&@^)&K^)&Y^)&g^+&t^)'!^''.^)'<^)'H^)'U^,'d^('m^*'|^((*^)(7^'(C^'(Q
>>Kill^%K|e^#2}Messenger^&S#him^!9Lhis^!QlMysterious Messag^'bKT^#!(^#2}Messenger|r^"b2^!b"^&/:. He walks along^!!*road north of^'/;, ^#cAGold Coast Quarry^!<-Jangolode Mine. ^*8vsee him along^!!*road, wa^#Qwhim to^#b2in^'/;^*QS14^!QBunitscan^%2~Messeng^%GY^<F;^~4f^BEm^:2g^-#067.87^%"w33^`"m^(!WTrait^!II^'a-may^"Ovto^'%.^"IO^&!UTraitor|r^(#~f he's no^!|vr^!!v^%92^"5C^C9#^(!WTrait^%Hs^+#/527.0^"4l73^"EsEscor^"|v^"IO^&!UTraitor|r^%&)Deadmines^)#d55^(=\^(!WTrait^%Hs$"?#/^#;M^D?_66^a?2^.P_3.2^#"04.8^`K|Scout Riell^!e)op^!#+Towe^(HP1^)~5Red Silk Bandana^'_AScout Rie^%<:^-"C0.78^!#b32.91,0^#gN6,56.454,69.982^."D^!0P-11134.58,0^#gN6,56.434,74.339^+"D938.23,-1113^!lv0^#gN6,59.384,74.184^+"D886.18,-11135.11,0^#gN6,60.871,74.36^,"q885^!w.11211.60^+!8902,77.64^(pf6/0,796.20,-1120^,"Q63.442,77^/"973^"~g11156.67^)!85.203,75.286^+!W790.8^"!C00^,!;3.594,72.86^,"q782.79^"#76.25^)!83.825,70.125^.*p3.95^!#765.4^%mH6,42.649,71.37^%m2Grin^!SdeGnolls|r sou^"2<Sentinel Hill whilst assembling a^')}^!icp^!jO^#nA20 >>Whe^#kkgroup^!u;been assembled, t^CA?52^#WC1072.77^'"4158^!KU^'[6^#-,Hideout^!pm^(!~^;O<^0:#^&9bthe^"9Tthei^"vN^.*u^*2`can also ^&/i^!P;inside^+/{^+mH14,1
.isOnQ^!sD214^6ej^#:&|c#eSkeletal^!7Wrs|r,^!#'Undead Dynamiter^!pz^##)Undead Excavators^&9bthe^"9Tthei^"vNCards^&2`NOTE: This ^"sEdoes NOT give bonus XP simila^!0!^!-" dungeon ^!sEs,^"U"akes sign^!f6ntly longe^!0!^%/i. Consider^!W7p^!wT^'"@i^!=D^%(nagre^!%N^%?&is is^&!4d OUTSIDE of^"%\^"!h^+<V68,1
.mob ^+#b
.mob ^-#G
.mob ^-#+^+(;15^!(+04.6^!+d259.75,^'*~15,41.18,79^!gg^#(415^!(+57^#/J297^!Eo^&*}15,41.03,79.9^'+z15^!(+^&-!318.41,^'*~1^"BH2,80.0^'*c15^!(+39^#+f332.49^"*?15,41.08,80.11^)#n^%p}Thistlenet^!3u^4?SBad^*?+is is^&!4d OUTSIDE of^"%\^"!h^+<V67^*BE^2"<$#_&"$&b*b^#p#^%4p.enable^%#mDM^-'J89.1^!:4250.36^/'g4,79.7^-(,617.3^!5s217.5^"qK^)'b86,7^!Mq^+'I681.3^"(O07.65^)'b67^!(n578^+5g,^!HK^"5Q^"@w^%7.^#")^"!'^+2vDMend^54i^%3W^"@w^#3H^7%y^(4*^-3>^!!&^)&qneed^.*y^#4alGnoam Sprecklesprocket^+3A04^'jq^"p"DMend^)&sEdwin VanCleef^6*yHead^%,;T133471^!ml|c#lAn Unsent Letter|r]^#)SUse |T133471^!ml|c#lAn Unsent Letter|r]^!Kita^#J,^!)s^""!^"mS2874,1,373^*(~6,1^&Dy373^,G'Unsent Let^!(Ause 287^79!^+<+966^#&j407.13,4^!s!^'e&th^'dA Lighthous^2FD966^#&j407.1^`E}Captain Grays^")%^%G10^)DlThe^"Qaal Menace^'G303^(DkK^"fN^#)1Flame^'Ge03^)GV^3!L^"JD^,"F
.itemcoun^#tJ$"h#Q^#JE^,"F^1#Q811.6^!#8358.3^.jC34.43,83.93,34.43,83.93,3^!\y83.32,33^!2z2^!`p^!a@82^!gY2^!2z2^!`~1.91,82.3^!c755,81.88,3^!,F8^!_u30.63,81.1^!cC33,80.81,30.0^!3N11,29.6^!+j22,29.32,7^!cZ29.29^!G*0,29.27^!FK1,29^!4m^!b129.07^!Ep^!c_95^!N64,28.85,73^#!*79,72.48,28.37,71.94,27.84,71^!!*7.44,70.25,2^!:<69.47,2^!*z68.65,27.09,67^!ip^!W46^!eC26.74,66.09,^"W56^!eC27.09,67^!ip^!*z68.65,2^!:<69.47,27.44,70.25,27.84,71^#!*37,71.94,28.79,72.48,28.85,73^&!*^!N64^+!3^+!=^)!G^)!T^)!c^&!o^)""^,"/^)"8^'"D^)"S^)"b^)"n^)"|^)#+^)#7^'#C^).GOld Murk-Ey^7<lSca^"TZ^',90^!K!^&AY^)![$";-/^&.*^!+c^)[@^D+O.is^!JuC^&!*0^"1M^5{s707.21^!950583.0227
>>Click^%50pBurned-Out Remains|r on^!-fgroun^'["79008^(+b...^!<Ihat note^!g(found^,{y^=1F2389.1^!~?172.31,5^!0nSwim out^!2dea^9{y2389.1^!~?172.31
>>Ope^"#;|c#pStrange Lockbox^&(H^#gs^%;*Half Pendant of Aquatic Enduranc^#(+^"8B15882,1,272^#:S^;"Ncast 1896^!!lCast Teleport:^!U%glad^"'[^/!O50/1,-2593.82,7867.0^!Ve^Y'0Loganaar^!&>rainer^#6hi^#UOclass spell^'`6Loganaa^"?n^(!Ohs >> Hearth to^+V>^&!U!$"[%3^,&yRSB^<k*,10^,=+^/"z^0+s6^`%h^:j#^"i0^WpN^<k)^)@pRSB^/+s214^wh&t^"g'^#,Y^#fv^%,I^0fg^;hC^7fQmaxlevel 19,Level20Chec^2d303^#cy0628.^!)1^\v?^!uK.fly Redridge >> Fly to Redridge Mountain^'*ITh^.q+3/0,-1906.400,-9606.80^apauard Parke^!*t^%lw4^)=vEncroaching ^"ej^'%7uard Park^.y~3/0,-2237.93,-9443.6^`paDeputy Feld^*2Y24^*"!Encroaching ^"ej^(#L^)v!Assess^"Tve Threat^&#L98407 >>^##<Show of For^(8#^*!\^%Me^Z">Marshal Marri^!Mz^,"b98.06,-9284.04^'#L^!-7^##<Blackrock^-Fl98387 >>^##<Blackrock Blockad^'8"Marshal Marris^%"i^!i(^-"c08.6^!%M243.5^!%C^+/%Wanted Pos^!Jv^&#L95999 >>^##<WANTED: Incinerator Gar'im^%*Noo^/%g13.8^!%M490.601,50,^(o!^#"W11.01,-9773.870,45^0!476^!sm9759.11,45^/!4508^!ae9620.68,45^0!446.61,-9764.90,45,0^)@j^(,%ngre^!qQ^%`(^&,%Poach^!`.^)@j^&,%Thrash^!`.^7U4Spiked Collar^,Tn4^!P+mob +^(,%ngrel^)Sk46,2^"Z.+^&,%Poache^)@/^!':^%Z\+^&,%Thrash^')a^![O4^)l}^!"5
#sticky^%0?^(!{Garim
.waypoint^&!,3261^#+E824.7^!"d^&@g^/!{^'UKthe cave^4[>Broken Staff of^0({^&cCSkip^"cg^!;N^"cY are u^!aY to find a^#cP^"F@m^*%!^!"<^%"u^6(z^1sd^%%H^!)QG^!<LSack^(&2pMeat Haunche^.:S^!%?^!%4tolen Suppli^#cE^%%H^")Qeapon Rack^(&2pStolen Weapo^!:T^):K^(#'38^!"v^(#'387,2^*6Corcs^#(a^(!H^'*`Grunt^)&2^'*`Outrun^"fG^7%JAx^(cEBe awar^"'z^7!f will ^!D@|T132149^!`|Net] o^!BC^.1b3177.25,-971^!O<6^/..3224.57,-9782.42,6^/..3^!np4,-9566.82,6^/..3092.8^!-#94.82,6^/..3177.25,-971^!O<6^!..^(bb^%&5^,"!^"&3^0!b^7.`3177.25,-971^!O<6^/..3224.57,-9782.42,6^/..3^!np4,-9566.82,6^/..3092.8^!-#94.82,6^/..3177.25,-971^!O<60^!,J$#6%Yrequires^/10^%IWShaman
#optional^*1P4499^.#e21.1^"6J85.000^#gb65747 >> ^%i=the|r^")V82^")MUnfilled^!BgWaterskin] |c#wat Stonewatch Fall^+3+944^!.E^c:i^/<Y^1;!^<=`^'<G^*EP^3;b^#<F^%;A^%<8^+;2^v:i^3>F^=?c^%"t^"M*^#"3^/?+^&"C^">k^%"4^0>\^3Lh^"7:^`!ugistrate Solom^*#TMagistrate Solom^0#;07.1^!=j31.34,1^1:y21.65,-9218^)"z^%=2^%"4^>="^''Dxp^#?9Grind to 2^+JB^.GZ^'OH !Rogue^0Optormwi^"(Doldown item,6948,>2,1
.zoneskip^'!N City^'!+ Darkshor^#&Y^'"W^,{'arkshoreBoa^(_C^%*<4.9^"-"35.300,-1^<MU,-1^_&:Ariena^"!Nfeather|r ^"/S^*LO^&!M^(L:^(!M^#%=Ariena^"!Nfeat^!>7^)Kw^&!*^'!N City^'!+ Darkshor^'Z,^#!hisNot^%-E236^'#Z53/0,377.47,-8752.3^`&;Osborn^"Qe^GWf^#!Y^!/yNight Man^#!N 1785,1^!)g<^"9Bxp >2^)c6^""y^`,Oster Mathias Shaw^)Ph3^"bc^#IMMathias^!52t^&Y_^,"_62.28,-8815.2^'ULMaster Mathias Shaw^,#%^,\)oguePoison^`1lungar Longdrink^(;V^!"S484.200,-8832^!J+^!%F^&z~^'%7^%s|^&!*Dungar Longdrin^))5warf^%"z^%&v1/0,404.03,-11014.47^,<~^!!532.11,-10878.75^,NP1/0,551.7^",Z88^"oW^&CKPygmy Venom Web Spid^"A|^%C/Venom Web Spid^2Bqa^";cmall Venom Sac^#;-^'BZGooey Spider Leg^'BKYou need a^";cmall Venom Sac|r to make an^#8f4437^!8YAnti-Venom^"8<later to remov^)8k6230^!8YTouch of Zanzil^"8<debuff la^"O`^#GNav^&B:lGooey Spider Legs|r^!;gla^"O`^"BGI^"G8have a^!8f626003:0|t|cFFF48CBAPaladin|r|c#w,^!8f62599^!8Z|cFFFF7C0A^!/"|^!+Lwor^!8f^!!t6^%!B0070DD^"?d^#!/friend^!"(can ^!0#^'M;and as^!Vlm^(#N^#oq^#GI^&o9475,1,235^!LN^%o92251,6,93,1,1
.disableche^!p#^"Dv^3&{^"Dv^-&T
.itemcount 6452,<^--3^53WTowerKey
+|c#w==PAY ATTENTION TO THE UPCOMING SECTION==^&"3Press Escape, then go into -> O^!3Us -> Contro^!=z^""0^!5* "E^"M%Interact Key"^!%ub^!5Ghe "Interact ^!*YT^!(f" ^"3V to a key^&"3Addi^"3Tly, it's recommended^!"(e^""=Enemy Nameplates (Defaul^!"0: V) as it allows^!!&^!wme enemies behind some of^"U,orners^)U3^!k*|^'s0^,.46/0,619.17^!-w35.2^`eAAgent Kearnen^*+HMUST ^&Cj^!';q^!5Mto unlock^%DS29^"*.^"0Es].^'?P^#1q^%<&^51c^&1{59^(1nKlaven's^"#m^'6hgent Kearne^"bm^(%3^";/^&#l^,JJ6/0,514.5^!}N114.77^)-B6/0,531^#}P166.8^*3:^!!481.3^!&/104.9^/!A^-!O3^*3:^0!40,3^*3:^!!481.3^!&/104.97,3^"N9|T133644^"#Mick Pocket]^&T}Malformed^%t9Drone^5}i^#t8^!!p K^((FYou must be i^%0g232^"#NStealth^"/kto us^%003644^"#Mick Pocket]^#%.T^#T{Malformed^%t9Drone|r spawns a^"M*ent^!}1 to^'&`^#)npa^!)J a^"MOthe out^!&dof it^)U1careful as he deals a LOT of damage. ^".u^"-q13232^"#NS^)#`breaks, quickly^(#N230^"6NSprint^#Ound run away^+fu359^%f9^3"|^D1%Mortwake^"0MEqu^!3+^%#K5641^!!'Curvewood Dagger^"#W^"%I^&*d^#bqdon't already^)4d135641^!!'Dagger^"#Wequipped|r^"P\15396^)1815396^.>u^#(mMortwak^,,9551^!M|11127.39--c:1436,70.421,74.03^!D(c#w^#|{up^!G)^!G+p floor^%,l^!"?. Whilst^=#u^%)o|c#e^*%=Sentr^![* aren't^!g_ to you, Jump on^#)Echai^%):on^#)Elamp^#)9on^#)Ebookshelf^![Mop^%!t^&jflocati^!O.^""8Manually^-!YUns^#!F^!:6^#)8^!5n^!Ek^44ckey^"4lo ope^"[K|c#pDusk^!%`Chest^,+U^"9Bl^"/D^&"|'s Journal^&(mNOTE: Y^=(4^!cLtemporarily stop working after looting^"9Bl^"/D^&"|'s Journal^)(mprepare^!M)run^+%=kill^3!7Sentr^![*^%[M2nd^"!{. They^"iHmost likely aggr^!'_ permanently (but not attack you) whe^!Kh^!ne^+&n^'&z^"96is an evade spo^'.i^/@d^4*s^%Kibags or ^%*Y,^&?0cast^&6H82^"BGmbus^##"^#!1^.!MP^!/,l^+D@^5!I^%8So^&!Ym instantly. ^0!|^""Vyou^'!Yfirst^4!Ny^#CQremembe^!>T^!?,be hit from above. This is sl^"/8but^#.Esaf^(@o^+._^=1q^-#}^!!(s|r^%"8^-5d^)/!^%(z^!&Q^##+out^&5"^,38^#l|^3%9^"3(^0"b^3L;^,y7Anti^!CSStart^'DE^!C61 >> Craft an^6Hd
.aura -9991^1CB^#QB7934,3^3L;^(2U^&gvAnti^!CSStart^%01Anti^!CSE^!Z<ast 7932 ^"!V^#fP^7Hd^*&/^*H<^<H-^"Ge^%0c6452^:#n^'66^4#3^4%hEnd2^#"H20594^#"=C^%vG6225^#04oneform]^U!d^(#l^,DE$"*bI^?8U^"/G^!"K^:`G^_Cv^O_"^;\,^O*GEnd^,#8FirstAid^)#"^![5803.77,-8582.52,20,0^";_53,42.938,33.878^+[>822.51,-8559.68,20,0^";_53,41.544,31.33^,c=820^!ya8530.27,20,0^";_53,41.688,28.04^'t0^![5801.99,-8513.29,15^#b&vel towar^!-|fShaina Fuller|r^";_53,43.070,26.155^2%z^+*?^/*'^)#"^![5801.99,-8513.2^#;`53,43.070,26.155^_"ZShain^'#A$"UZs,^1Wy^E\)^#W`^!6:ea^!BYs^!5l^!5caid,8^!N*|c#w^!ns^)F8596^!Y[[^!'* Aid^&HY80^,+p^8V8^+"g^"-3^8'*$","0^'#A$"UZs^q'`^'7t^%&S^!o=^8f'^T%v^9932$"?8s^%4d^47B2^94\$"h6k^+b*$#=wp$"{wz^"@J^!uq^!8f^!ug4^(!,^C5K2^5s<nex^'|_^#wp4^!v!8762.8^"9_^,!226.66^!z`8.01^!9!^,!223.43^!z`7.83,1^!2kEn^!quhe SI:7 Headquarters.^%8;up stairs^)84^3{`^2Vs^'=Z^>!i^:zt^u|B^")[R^%Hy^!)%-^!KO^"#!main weapo^&NNswitch^"Ib^;Waarlier|r^(%J^&eq^"e5^%eb^4e(^9zJWarrio^!#/^Y%&Wu|r o^!4GfIlsa^-~{358.25,-8728.28,15^.'M02.6,-8685.53,15^1'M3,-8689.29^J*:Wu Shen^&!FIlsa Corbi^"jf
.isQuestC^%LP16^`C7Wilder^!NYtlenettl^"*=^"!n167^)!dOh Brother. . .^+%G501^#~f468.601^&!FWilder^!NYtlenettl^"D/
.isQuestC^%LP168^_%*^>#D8^)#!C^"8.ing Memories^b"b << Hunte^,'?552.78,-8415.7^!eA^Y!_Einris Brightspea^!Hm^H&4Einris Brightspea^',NHunte^,'?553.22,-8422^b+JKarrina Mekend^!'A^3&4pet^-%uKarrina Mekenda^4"!204^,,O634.8^!&}390.90^`{zShoni^"3;hilen^!Zt^%/-04^*z+Underg^"q,Assault^&!PShoni^"3;hilent^&#?^"@k^,4hSham^!!i^-#08.96,-8382.54,2^.,Q520.64,-8351.460^"N2 Ironforge^+3DDeeprun Tram. Tak^"5}Tra^!@KIronforg^'&O^"@k^'#05/0,-1086.500,-4642.40^`{zEldrun^"N(^!oser::258098^!!z^##Yldru^3!G
.accept 944^!ZhAccept Call of Wa^!*)^B*w^!(\2645^(;>^%%[^"8/^0%D$"F"J^3!G^D*z^!(\40834^%;I^";K^;"f330^!7E4843.6,^!#y^!#P^+Tz^B#Bt^#"y^(U>^0WO^'U'Ashenva^&4m^)*n719.6^!Y=50.3^`%{Baros Alexst^!uG^%,L373 >>^%,<The Unsent Let^!'<^#'`389^''PBazil Thred^'\2Baros Alexsto^"74^#:0lock^6`+^/@G988.44,-8942.15^0?_1015.33,-8978.^.WT The Slaughtered Lamb^!ifgo down^">f^):5lock^+*p1029.89,-8971.06^_%zUrsula Deli^NBI^*!a^="w^!a~,-8983.2^`IQGaki^"tHDarkbind^!UE^%&H1716 >> ^#&:Devourer of Sou^(!,Gaki^"tHDarkbinde^'6MMag^7fG^/%>874.32,-9014.67^#EU^'#Kthe Mage^#@w^%"vMag^,Cs885.34,-9006.1^`V8Elshari^"&z^G!KElshar^#=P << Priest/^#To^H%Y809.52,-8579.22,2^0%!^(/fathedral^'!g^#!S^\#1Arthu^"/LFaithful^-Eg859.13^#hS14,1^.+5861.14,-8573.03^J"AArthu^"/LFaithful^,!g^`.+^"B5 Joshu^.Eh862^")n519.6^%VZ^C":^#B6 Joshu^%:d^)!-109^"Di779.02^`.,Argos^"Ukwhisp^*-,376^!18^#,sThe Corru^!(s Abroa^'2kArgos^"Ukwhisp^(+,!^!d,^((v^+"%330.1^!@W645^%9#^Ig{while wai^!F5fo^"%@boat to^'59 if neede^!bV^!65^&58^!"a^%5`boat to^)59^,h4<1^(6n!^!d,^%9S^&58Boa^,(V^!6J1^!@W645^!9#^"66^&58^!"a^%5`boat to^,tF^((v.abandon 9599^!3&bandon WANTED: Incinerator Gar'im
]=])
TS.Guide:Add([=[

#forever
#version 1
<< Alliance
#group Forever Dungeon Guide (A)
#subgroup Dungeon Guide 1-20
#name 20-21 Darkshore/Ashenvale
#next Forever Dungeon Guide (A)\21-23 Ashenvale/Stonetalon
]=], [=[
step << Druid
#completewith catspirit1
.cast 18960 >> Cast Teleport: Moonglade
step << Druid
#completewith next
.goto 1450/1,-2400.33,7795.33--c:Moonglade,44.148,45.229
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |c#fSilva Fil'naveth|r
.fly Teldrassil >> Fly to Darnassus
.skipgossip
.timer 153,Darnassus
.target Silva Fil'naveth
.zoneskip Darnassus
.zoneskip Teldrassil
step << NightElf !Druid
#hidewindow
#optional
#completewith next
.goto 1438/1,965.80,8780.95
.zone Darnassus >> Take the purple portal in^*#p^,'(label^*'`^%&a7/1,2564.600,10179.800^_&&Mathrengyl Bearwalker::4217|r^&#?Mathrengyl Bearwalker::4217
.accept 98393 >>Accept The Great Cat S^!'Y^@')^D'O^'"l^5'2^,&b678.900,8020.000^_&&Dendrite Starblaze::11802|r^&#?Dendrite Starblaze::11802
.turnin^&%NTurn in^3%?^(%V41^1%HWindborne^(%5 << Skyborne^*%W4^;%H << !Skyborn^,#% !Skyborne^."q4^!"S,733^!"_^_"M^-%:^!!M^!!&^!%N4 >>Turn in^3%?^)%V6^<%H^%!J^;%: Skyborne^-"q352.700,7375^#'5,0^-"q394.300,7361.2^a"OAvatar of Saeyleenan::272054^((}Avatar of Saeyleenan::272054^)%(^!'v^/#s^1'_^(#S40^2'.^1'_^M3N3046^"":534.400
.sub^!.v2363 >> Head to^!._Stormrage Barrow Den^-.;>>Go deep^".Ithe cave, travel across^!._bridge, look for a cat statue inside an alcove and click on^!._small orb^!+8 to^!._statue
>>Loot |c#lRelic of^!._Claw|r^,"(3117.400,7455.300
.^%+D^"&F,2^+-@^%!)^"*C,2^8,c
>>C^?";^'"`^6!nSilent Shado^0!N099.2^!!685.7^)!-^"&F,3 ^+-@^%!)^"*C,3 ^8,c
>>C^?";^'"`^6!nFang^/!M054.1^!!676^!3N^&!*^"&F,1 ^+-@^%!)^"*C,1 $"l,c6^G1S73^(4QBlessings^%#{^s0s95^"(}361^!+v$"Q/?^"-+^N-`738^'-(Blessings^%#{^F,v^06}2^"6g1.5^S")^#=P to^'=4^!0#t^k;}usespell^"=d^(#N^""g^%#=^H"W^6:"7^(3"^8@~^3Fm2$%1Ed$%IL=^3G)^(%6^&Fc4^&FV^b/A^dEf^(.C7^)*`^7+b^+#+626.51,9946.11^#Mf^+%|T^"<|through^0MJto Rut'theran Villag^)ISDarkshor^5I>^!M{841.56,8640.7^`&|Vesprystus^%&'Darkshore^+%pkshore^&!cVespryst^*#gDarkshor^"5s^'N'9/1,497.08,6427.72--c:1439,37.322,43.64^`"hBarithras^!.*shade|r^'+}47 >> ^#+jCave Mushroom^'+/^0!\^""~^'U:.isOnQuest 4763^,"y6^#"g09.38
>>|c#wUs^!TB|r |T133748:0|t[Empty Cleansing Bowl] |c#wat^!&qAuberdine moonwell|r
.collect 12347,1,4763,1^!2} 12346^1"~89.41,6506.36^)"Y439,41.83^`%cArchaeologist Holle^)!H729^(!9The Absent Minded Prospecto^(7'rchaeologist Holle^%#!isQuestTurnedIn 476^'*#^#"n2.36,6581.08^*"Y94,40.128^_"AThundris^!8fweaver^(#P47^"J9^(#>Blackwood Corrupted^&"wThundris^!8fweaver^&"V^%'w3765^,":31^!N%6454^cV4Gershala^"_*whisper^(@c3765^!-S^(<uCorru^!(& Abroad^'?Nershala^"_*whisper^#"Vdungeon BFD^,":31^!N%6454^cV4Gershala^"_*whisper^(#P1275^(#BResearching^"Gqorru^!(&^'?Nershala^"_*^+#H^-)F2138^+#/397.45,6437.50^'(q8.843,43.416^a(Yarnariun Treetend^*!s213^+*;arnariun's Hop^'0oTharnariun Treetend^&#C^)#-384.35,6431.4^!9T^"(m9.043,43.555^`97entinel Elissa^"?Treeze|r upstairs^'.k^"%+^('JTowe^!C:Althalaxx^'7Pentinel Elissa^"?Treez^')N$"n-n^(5F^+3B.66,6748.71^&&;44.168,36.28^a2nsterion^)N&5^!6+^&FGashal'Aran^)"w957^'19sterion^"!'^-"v#sticky^%>&^&.i1^,ASXabraxxis^+"f-489.22,6875.3^)_[^!"[-376.56,6807.62
>>Ope^"QK|c#p^'.iGrain^!YFes|r. ^!Q!it^!WAthe^!"64059:0|t|c#l[^'.iGrain Sample]|r^#"FLoot^")uis will spawn 2 |c#e^'.iFurbolgs|r that will aggro^!Gcrun towards you. Be read^!>Ofigh^!(pm or rese^!(pm^&"2If you se^!#3e^&%+|r yell in chat or see someone figh^!"&him, help them. ^*#:^&%+' Demon Bag|r he drops^%YVground^."p|r^!Y&Talisman of^(/v^-(U2^((C^&W#^%(@disablecheckbox
.itemcoun^!(J55,<1^.%m2139^,#\503.63,6732.95,45^.#`430.27,6662.65
>>Kill^!!kDen Moth^!-Z^""/Be careful a^"`_|c#eThistle Cubs|r can cast^#)@2152^!)5Ravage]|c#w, a mele^!`9tant attack which stun^!(1^!%t2 second^!Dm^&%.2139,1
.mob ^'"H^<+orequires^*+G^,+L2^g+<453.20,6870^#Ua^4*<Nut^<)}3944^0)UNut$%|)<3^q,_^=(T2^.(23^g'}520^!54874.43^7'!Frui^=&a4013^0&9Frui$%}&#1^y)O^&=#^0(I^T(#
.cast 16072 >>^!=s^+>C471^"1OFilled^9>'^!&vonfire|r to summon^"!N^)#-^&\87,^4Iq RP^'=67^4(k^/(H3^%(5^C'o^)2N^(#,^n"D^<(M^'#8^/'smob^("V^/Gd-690.31,6751.29,12^.-F706.68^"Be23,12^.-F719.13,6787.530,12,0^%w*^#!klScaber Stalks|r^!+(a^!(MDeath Cap|r^+!@^#*CStay^%!@upper section. I^!k9re is not a^!(MDeath Cap|r ^#%8end^%k;top side,^!!F down^!+(get ^!)drom^"wOouthern room bel^!yz^186|c#e^!~Jscale Wave Rider^"7j^&7`5836^!%ZAqua Jet^"%>(Ranged I^"74: Deals damage to nearby enemies^!"~knock^!>(m back) - make sure you're^!#ain a posi^!TBto^!"zknocked of^"#:^"#}level^%#<cav^!Z~^'}%47,1^-'/63^!Oz877.49,8^.&D679.17,6848.67,8^.&D666.73,681^!\=8^.&D680.48,6779.67,8^.&D663^!Oz877.49,8^.&D679.17,6848.67,8^.&D666.73,681^!\=8^.&D680.48,6779.67,8^.&D663^!Oz877.49^)}'47,^,Yf-685.72,6746.49^2'459.06,7246.69^&Ha54.973,24.88^`T*Balthule Shadowstrik^!&e^%MO^/[V^1Q[^&Qw6^GQlBalthule Shadowstrik^%fQloo^.!U75.96,7175.82,^'Vi55.231,26.50^,W*-7^!T6,7151.23,^'Vi56.194,27.07^-&O72^!"z7172.41,^'Vi56.047,26.586^.#Y5.96,7175.82,50,^'Vi55.231,26.50^,W*^!!k00,7153.24,50,^'Vi55.369,27.02^,_&-710.81,7167.65^.![763,26.69^/!?4.22,7155.56^.![815,26.97^-(w^,#_^+!Z^9#A78.08,7127.2^-";6.790,27.62^-#6810^"#Z84.4^-";7.278,26.31^.#694.85,7187.78^,![7.046,26.234^-!>61.97,7171.89^,![6.544^!"&9^.#o^+#%^+!Z^8"g709.50,7201.71^.![743,25.91^+JKark Strand Fanatic^'>U^!3a^#9zi^"@CWorn Parchment^+NW966^&ND^/!=$"b.N^!,6^F,c^)t%^Y,*^-#C^!0<7744.5^'c656.654,13.484^ah1lkak Gyrom^!4f^'dF098^(,5Gyromast's Retrieval^(lU^*!`^-dz^+DLnext^.,w2.88,7596.24^!=i^&(CRaging Reef Crawl^":iand^!(?Encrusted Tide Crawl^!:i^0(#^!'jBottom of ^"!b's Key^);<aware of^!(?Raging Reef Crawl^!:i'^-VKThrash^#C/bility. You^!VUtake 200^%:'^#V&ly^&;[ir^#V-hi^,'U2098,3^"'@Raging Reef Crawler^"'@Encrusted Tide Crawl^2iU-656.25,7801.04^)(FGreymist Oracle^%=G|c#eGreymist Tidehunt^!:i^0(#^!&&Middl^!%S^B%s^/!i^%%360^#l,Lightn^"I>l^#@K^##Tand they^!#ealso heal with^#%260^#%)Healing^!@{^"OpCare^%A0^3!J^&__^!%0601^"@Z|c#fPoison|r] while in^##8leaving a dot dealing 13^%#Uper 3^%\d^!!)30^%\d^#%d^%#hLoS (Lin^!%SSight)^&_w^/!i'|r ^!%060^#l,Lightn^"I>lts^##y^!C,^"A_unken ship to avoid taking it^%@/^/#-2^""Z^0!J^,!:^""Y^3J}9.4^!-)1.87^1fe579.61,7505.41^2fe21.10,7372.67^1fe767.60,7805.^!/F$%e,w^,n@foreststr^!La^,&F941.83,7756.06,5^/&I1080.03,7922.87^!:Y^,&F1087.24,7780.5^":Z^,&F1069.55,7661.7^"@F^,&F1080.03,7922.87^*2qGiant F^%!)^#La^5%<Top^0#{^,"-^#97Giant F^%!)i^%}K << Warrior/Paladin/Rogue/Shaman^(TZ^&!*^!La$"I5s^&Nprt loo^!(Tfor a^!Upp^!!'^*:"venge/|r^"qUe Threshwackonator 4100|r^>#H^%=5^%:2^%=&^3:"^&:97^6:/venge^69j.solo^#(7^7#&roup 2^>#H$"e"i^!Upp^!!'^*:"venge/|r^"qUe Threshwackonator 4100|r^>#H$"5'%^N?\13.36,7534.67^*K,02,18.29^!,Essip^"?U 9540^"C8^("d^9!ato s^!"<^!\+scort^#"DThis q^!cjis VERY difficul^!@K^#&#^6!a^*{3078^>!B^VA}^'?V>>Escort^!"\^9!a^8"`^&2,^9!Zonce it turns hostile^C#v*Only use r^"b@attacks^#=/run^!;=^!5Uit,^#:obe^!<wt^#5Jrange << Drui^%e&Tr^!pZdo^"q[^##i^"p1^!>Ss it'll sav^!aI time later as it re^!pn^&k[97^!69Elixirs of Water Breathing^"6.for underwater^"#js later^"(N!Druid !Warlock !^#"Y^"#uUs^%k\6100^!69Entang^!<iRoo^%;5on him when he turns hostil^!kbn create distanc^">akite u^!k=^#5b^"=Ospells^"(NDrui^%e&^#w*are unabl^!g{kill^&Ak^8'k, skip^"%_step^,717^&6~^p*;^&(k$"m1:^'."^"-C^2-n^<2-is^!)yC^'7,78^&oz^!)yTurnedIn 468^-U|537.23,7543.01^')'3.113,18.099
>>Click^'y)eached Sea Turtl^!FQ^#3Q472^)UlBeached Sea Turt^#El^'(6^+!_259.32,7839.03^%5Kwim ou^!m;the ^!*=^!."^*uc^!Y7ge Lo^!{E^&=g^,t{Half Pendant^!UTquatic Ag^!B"^*|%5883,1,272,^"{-^'(6^12Z^"yt8960 >> Cast Teleport: Moonglad^"Ek^'(6^%!_50/1,-2593.82,7867.06^_#vLoganaar^!##rainer^!"prain your class^#(?^&"NLoganaa^'<f^"(2^,"y212^"Sq54.28^#{D5883 ^&/\ th^%/S3443^"P(^;%U^"/1to combin^!3C^!#`th^%/S344^#P)^4%UEndurance^#G~^"6uShr^#MtRemulo^,G3^o#~^(30wi^.19^!2;^%2Cback|^-!1^,"y678.74,8020.00^_"WDendrite Starblaz^)_C272^*_4ria^&sYSea Lion^&-G5061^(-:^%&#Form^&(7^/!\^-"q^'2?506^'.I^#"W489^!'`457.07^_"ASindrayl^(<7Sindrayl
.fly^!g)shore >> Fl^!7TDarkshore
.zone^!3*Darkshor^%q8^%L0^&:Y.destroy 744^!!;De^!%D^!6c459^!&9^(/LKey]^"#*^!(Hbags,^#76s no longer needed^#1l^*%*ReturnAuberdine
.subzone 44^!!;Retur^!zuAuberdin^%QT^..}139^+,j397^!uu437.5^'nA38.843,43.41^`/CTharnariun Treetend^!2%^&(;139^+j}arnariun's Hop^'51Tharnariun Treeten^%NF^/!M4763^+!7492.36,6581.08^&3~37.394,40.128^_&BThundris Windweav^!2%^%(;4763^-j}Blackwood Corrupted^(B+undris Windweav^2bw497.08,6427.72^&3~37.322,43.64^`)8Barithras^!0Zshad^*q?4^!9A^%#"Cave Mushrooms^'pi4^)K9Onu^(p8rithras^!0Zsh^%6*^+":504.41,6402.3^/9yWanted Pos^"86^'9L4^!0o^#-iWANTED: Murkdeep!^#)S^"Z.^.)>^'-'4727^+":537.75,6363.01,8^(uS36.701,45.12^,zk542.99,6342.3^':236.621,45.59^`'qGwennyth Bly'Leggond^).O^%9D^%#"^095^&;?wennyth^*!p^1&U85.76,5241.4^'Bu35.968,70.8^!2J^7?iCreatur^,?F^)'(^)!DCreatur^!%&^0@W^/&T621.07,4989.95^)#N5.429,76.56^,|m621.07,4989.95,6^)|I35.429,76.56^,|m541.75,4991.52^#6DMake sur^"60check i^"dF^%%J|r is already up^*>6 (if someone has previously faile^"hhenco^!gl or lef^"7c^*iOH^!gl|r^'>6ve that he spawns^"8Ialive)^'Kf^.!o^#IJ^2u2^"!\s^'!Ucamp^%#=ov^!KNthe Bonfir^!pcthe ce^"!~^"9ycam^!nM^'Uc^,"|^&"&:^&[.3^!!K^%<3pawn^&i3^""T, each after^!KJing^!!O^%"<^!!K:^!qb 1^!"A3 level 12-13^+!lCoastrunn^!eG,^!qb 2^!"A2 level 15-16^+!l^#IJs|r,^!L<Wave 3^!"Aa level 19^-"}and a level 16-17^3!l^'iWmov^!jH^'i4 Bonfir^!KN^"Ozaggroing^!!Onext^!!K^*=A4740,1
.unitscan^&1B^,t\^##0^,t\^""3^,t\^(#j^*18^!2n^)*V88.81,5001.8^'_d43.5^!l9.29^!J=^Y/NOnu^*3S^*ML^!2n^&3(4^(,NThe Master's Glaiv^'.*Onu^*18MasterG^,5'17.30,4575.82,10^!1VTravel to^!5dMaster's Glaiv^':z^!<o449^)0y944^;`GFunandGames^*YYwilight Discip^+|2Twiligh^!5Ag^5kCT1337^#K'^"wtok:^!"{Powers Below|r]
*^#wPcareful as^2!K can^%w%3^#K'Disarm^"Ifyou^!!+6^%~"^"Yy^"V=^%VE^%VM^#V7*^#wPcareful as^7!lc^!Tf^!B3595^"K&Renew^#If^!)W^%~3^#J<5915^"J1eal]^'O!5352,1,96^'W_^-!f^#WZ^)!E^-"A^,@80.700,4542.7^!G;Discover^3"{^&(?944^#I4^<fG^!Hj580^!>U^/K;4715^!B*Ph^#F#Scry^&d-and pla^"g,o^"2sground|r^"QC525^17u^+*7^#2-^+9'Scrying Bowl^!g1^!'~ground^*+V^!+-^)Aj^.">^&+6^!!J^(+(^&#1Camp^"QC525^%!}^"*S^)(z^.*D49^%*1^)Es537,86.050^.9*^'#1ome^!g1^".Korthern pedestal^(+T^,DNe^'#2Camp^'+85^)=U^'Fe^*+;80^!Fk^#+(It's All Fun^!(I^!(s Until...^1G>TheryluneEnd^o.nc#lPeerless Eye^%.L$%/-y^%),8042^%*Q+^4*I+^+*2^4*hdisable^!<&box^1'F09.44,4521^)a~38.660,87.305^aNv^#((|r. ^(\1^!>Oan^+wQS^*lu if she is n^"'8^*D`945^++j^"(''s Esca^*P0^#((^*+@^*(*^*!E288.26,4530.^"LKc#w^+u<^"('|r^!f.of^(,/^%,"^*:;945,1^+5H5^%+@oo^,!G376.800,4608.600,40,^!yG^(!B53.1^!/Y80.200,40,^!yG^,!B366^%!251,40,0$'M'{^(9s^#cT^.O+949^'cC525^!fU^#c1^%>{^891^Lbh^%cT^"*Hprospector^,N401.74,4678.6^(-+5.724,83.6^aSQProspector Remt^!@{^&I-You may h^!KDo wa^#pJhim to re^"Hsor^!%&others to finis^!k9^#+i^(7H72^.4dAbsent Minded Prospecto^'dLProspector Remt^!@{^"!'^+N302.01,4678.8^`e=^3%5^92J^%1\731,^)m%^`"f#requires^)&[^.0A^3%5 throug^"#1Excavation^*/f731^+/S73^%>p^?{z803.48,4808.95^'&22.644,80.711^OWP3^):c^2Vl^E|"865.97^"!k^)Wl1.690,83^#@~^#*yawar^!pu^*LiOrac^!0N'^#/w6048^!-VLight^!v9Bolt^"0/damage, they^!SKalso heal^!Y\^#/w605^#ySea^!UwWave]^!*~^7#0^"aU^+"i^)':^0ad^F"696.17,4597.04^)!Y229,85.564^=!AOrac^!0N'^#/w6048^!-VLight^!v9Bolt^"0/damage, they^!SKalso heal^!Y\^#/w605^#ySea^!UwWave]^!*~^7#0^"aU^+"i^!n5^0"S^#aU^F"694.73,4516^-%:51,87.41^/kT^?*%^!o=^9)V$"S#}^//+$"6W4^"Fg^%/q^,FWtimer 11,^*FW RP^0U7^&4K^"#}^#Kn^H8u^+f-ques^!6.^%Ce6^)l%^-!4^#O"352
.item^!ei^#:{^;TS3.40,4996.1^'8;44.401,76.42^`EEKerlonian Ever^#t-^+f-^<D=^,Cz. It^!%_take u^!f.25 minutes^06g^&7)^!3lis a timed quest,^!iZ^%6t^"3V^%6chis bag in 20 minutes^('5532^-3BSleeper Has Awaken^(u}Kerlonian Ever^"s&^.(J^&71^(&s^'7;532^,.334.78^"*i570
>>Open^!-K^&!F's Ch^!'i^#EE^#<f^&?j229^&(@Horn of^#!Zing|r^)Ag532^#7@^+!/^'71$&P&g^&-w13536,<^'={$"Z(Q^&-w13536,<^+_a^&!7^,OS06.400,4402.5^&;7^(>|^&!7^"%+^%"0|c#win Darkshore|r^%ao13536^4bg^='J^!2Zwhenever^+%C|r falls asleep^"ne^!"3m^&"nA^!nwrun^!2f^#\Hmain road as much as possible. Enemi^%s;only^#s4if you're^%!mroa^!fc^+&/2^.'`^-.aabandon 213^"4>bandon Cleans^!!p^"zzInfected
.abandon 100^";Ubandon Buzzbox 323^1bUtower
.zone Ashenvale^(p9south to Ashenvale^&%M40/1,-12.70,4150.17^"%g^\+{Liladris Moonrive^!#L^#(8Liladris Moonrive^'K=40/1,128.01,3305.31^&6D^%(e^)HZ^3(N^#,lC^)&.^*%gtowe^'K=40/1,189.71,3185.7^`GNDelgre^"(NPurifi^##e^#<u67^.jMower^!*Flthalaxx^':~7^)Hz^!jAower^!*Flthalaxx^&#aDelgre^"(NPurifi^&{s^);}^Y!_Orendil Broadleaf^(#cOrendil Broadleaf^,"#75.87,3189.61^&/B101^*Hzathr^!-LHair
.xp <20^%:7^,%~02.08,3492.89^*[@Dark Strand Cultist^)[!Dark Strand Adept^8ZdGlowing Soul Gem^+_(7^!|umob^!+/ Stran^&"=^-!1^#!{^A"|.xp 20-16^!BcKeep kil^!D@^-",mobs|r until^'5nen^!Pux^!6Ureach level 20^-!1^&"=^-!1^#!{^-!1d Enforcer^-!1d^%Plo^.&8^+"u203.58,3849.97,5^)ca^""l2.90,3737^!G/^)ca^#"l38.99,3806.92^%3V^%F`Plant Bund^"_ei^)t8^-!o^!AI^*#6s^(62ey look like small brown sacks^!"1can be partially buried into^*"B^!!f^#!=hard^!=Kee^&!oMake sure^&&Y^%6Y916^!6LFind Herbs^"60enabled^!=Ke^!6`m^&5:inimap^*(F101^!(7^'4(1010
.skill herbalism,<1^7F0$#c#g^*"B^!!f^#!=hard^!=Ke^+k!101^!(7^'4(^3&*^=%n^,0_^u2%^"3T^%0D^%3F^-05^&0K2^)0A^#1"'s Cur^'sD^01"^-5>^!&*^9%j^,0_^t2%^&0K2^)0A^#1"'s Cur^'sD^01"^-E4^!&*^c7P^6:2^88p^9;4^&9w^"9;^F9g^)ZM^49.^:,,^,+#^"3O >> Grin^!(i^&2S^/3w$"0#o^:6c^6";$&b1;^75z$%I5P^61o$#C1H^,-9^+O&TZS
.sub^!Nl415^(N\^!NItranaa^%AG^"KJ^&NFEnd^-'o83.73,2827.92^!U"^Z2iaelyshia|r
.fp Astranaar^!/Te^"[iAstranaar Flight Path^'1paelyshia^*KQTZS^-'o99.30,2796.0^`#-Shindrell Swiftfi^*lk100^-g1Zoram^#AY^&!<Shindrell Swiftfi^&uv^*'I311.99,2759.^!vq^Z#)Sentinel Thenysil^*"u^*OhOn Guard in Stonetalon^'"Fentinel Thenysil^2"*62.16,2785.64^`&zFaldreas Goeth'Shael^*"u5^![Q^#"aJourney to Stonetalon Peak^&"FFaldreas Goeth'Shael^1"*411.18,2767.^!tU^Z!`Raene Wolfrunn^"88^%7!9^)auRaene's^'W3^("s54^("eCu^"Igthe Threat^&"FRaene Wolfrunn^%O&^,#P33.09,2781.02^_#4Innk^"Z;Kimly^!,'hom^!\zSet your Hearthston^!hI^'-W^%!?Innk^"Z;Kimly^#+;^,#P54.43,2682.2^!~u^Y#0Pelturas Whitemoon^(>0Pelturas Whitemo^!'3^%/H^".u^%/:^..g^!v(24,^+.g^!un^&!l^*zvElu^!!~Tear
]=])
