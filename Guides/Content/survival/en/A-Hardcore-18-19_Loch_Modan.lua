-- Tempo Suite · guía de subida de nivel. Licencia: Guides/Content/LICENSE.txt
local _, TS = ...
if TS.Guide.lang == "es" then return end
TS.Guide:Add([=[

#hardcore
#classic
#tbc
<< Alliance
#name 18-19 Loch Modan
#version 1
#group Survival Guide (A)
#subgroup Survival Guide 1-20
#next 19-20 Redridge
]=], [=[
step
.goto Wetlands,7.95,56.38
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |c#fDewin Shimmerdawn|r
.vendor >> |c#bBuy as many|r |T134831:0|t[Healing Potions] |c#bthat are available|r
>>|c#wThis is a limited supply item. Skip this step if |c#fDewin Shimmerdawn|r doesn't have any|r
.target Dewin Shimmerdawn
step
.goto Wetlands,10.4,56.0,25,0
.goto Wetlands,10.1,56.9,25,0
.goto Wetlands,10.6,57.2,25,0
.goto Wetlands,10.761,56.737
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |c#fNeal Alle^5&_^#&=3024^!&2Bronze Tube]^[%_^&!*^.#jone^(#S^&!*n
.bronzetube^!#6 << Hunter^.".1.113,58.316^_!lEdwina Monzor^4&\^%&=410^!&2Medium Quiver^"%{and^#&=2382^!&2Sharp Arrows]
.collect 11362,1
.collect 2515,1800^&#PEdwina Monzor^6#63,61.01,10^2"0496,60.201^_!lSamor Festivus|r upstairs$"W-0Samor Festivus^;+=Samor Festivus^&&P!Druid !^3&G9.49,59.69^_!cShellei|r
.fly Ironforge >> Fly to Ironforge^&"dShellei Brondir
.zoneskip^(!|
.xp <18,1^&&P!Druid !^#&G^\!bBilban Tosslespanner|r << Warrio^`!dBriarthorn|r << Warlock^_!cFenthwick|r << Rogue^_!cToldren Deepiron|r << Priest^_!cDink|r << Mage^_!cBrandur^!"dhammer|r << Paladin^#%,^&"c,65.905,88.405 << Warrio^%%-^&"c,51.1,8.7,15,0^)&b^,!0,50.343,5.657^)&b^,!0,51.495,15.330^'%e^,!0,25.207^!5H56^(#c^,!0,27.18,8.60^&"l^,!0,23.141,6.149^*!itraine^!-STrain your class spells^&)P^1'w^*!<^#)N^'&n^)&b^%)O^&%p^'%e^%)O^-#v^(#c^&6~ink^&"l^%)O^/"!^*!i^=(~^,!0,55.501,47.742^_"dGryth Thurd^";%fly Loch Modan^(0>Loch Modan^&"qGryth Thurden^(/m^'!|^"">$"-1YLoch Modan^(0>Loch Modan^K0*^#5zrou^%5vLoch Modan,34.53,43.72^)5VLoch Modan,34.69,43.1^`@WMagistrate Bluntnos^!9Faccept 255 >> Accept Mercenarie^'%[Magistrate Bluntnos^"9%^#"&^)#(7.17,47.94,8^2#17.24,47^bFPJern Hornhelm^(!s436^(!dIronband's Excavatio^'%4Jern Hornhelm^"!-#completewith nex^%,m^(#(23.85,17.92,100^#+ovel north to the Algaz Statio^*C2^(#(23.85,17.9^5#524.77,18.40^`"mountaineer Stormpik^"?>urnin 353^!+ourn in Stormpike's Delivery << NightElf^&!p307^(&6Filthy Paw^((B^1"#^G%Y35.50,18.97,2^!#|Enter^!#fSilv^!!yream Min^6(%5.93,22.55
>>Open^!#f|c#pMiners' League Crates|r. Loot them for^!#f|c#lMiners' Gear^(?'e |c#pMiners' League Crates|r can be found all throughout^!#fMi^"E6^%%P 307^+,d$"a#D07^)![^u'p43.43^!NL4,5^)*{^#*gStonew^!#Gt Da^#+Y^."T46.05,13.6^`G!Chief Eng^"!JHinderweir VII^*.h^!&g^#'yA Dark Threat Loom^''fChief Eng^"!JHinderweir VII^4##56.05,13.24
>>Click^&%uSuspicious Barrel^(!;25^"*{^#!(A Dark Threat Looms^&(,199^('}A Dark Threat Loom^"Ca^/"U$"0&/^#"4^#![^:"&^G#I^0'C+|c#wBe careful not to run in^"&a|r |c#eHorde Runners|r|c#w! It's an elite pack of 2 |c#eOrcs|r and a |c#eTaur^!QBwho patrol^!"Seast side of The^"!-(the line o^#=Tmap)|r
.line^)!-55.5,67.1^!M!,62.0,62.9,57.6,63.7,54.3,64.2,51.8,64.5,46.1,64.2^!,&,63.4,33.7,59.3,24.4^!M!,22.4,57.3,19.4
.unitscan Haren Swifthoof^(!;Gradok^(!;Thragom^H7h82.92^!![7,8^2/h83.28^!">7,2^!:h^',}The Farstrider Lodg^#-a^_I)ary^"#@Youngling^*+3^)4.A^#Ws's Boa^&Dq^("`83.49,65.4^'U0Dary^"#@Youngling^3W|^("`82.225,62.8^a@`Claude Erks^#0F^3C{pet^-C\C^*!`^A"w391,62.393^b%}gh Trueai^!>G^HIoDargh Trueai^#'K^`Aerek^"GNeart^(%&38^)@\Crocolisk^!"ning^0"g1.76,61.66^(@Crek^"GNeart^4.A80.09,64.16,6^2&n77.16,75.57,6^2&n70.78,72.91,6^2&n76.6^!"L27,6^2&n76.36^#5}^3!7$"N"S76.36^#5}^3!7^("S
>>Kill^!0V^%9t Buzzards^&=7You must ^&<=^!`_quest^!0_return^:+I within 15 minutes. If you fai^"*2quest, abandon it^!0_pick it up agai^!Ki^&<=257,1
.mob^&9u Buzzard$"--Sward^81W^|2<^;0n^%;U^*@I^/1%^&1:8^310Challen^(T~^50F^0&G4.65,49.60,7^3&J5.80^#?A7^3&J1.10,38.98,7^2!Q65.59,41.89,7^2!Q^!*?,32.02,7^3&J2.79,39.86,7^3&J3.87^!535,7^2!Q69.45,39^"U"^&+[Elder^()?oar^u+@ 12^p*?8^%)FElder^()?oa^#'Z$#s)(^!%a^0&)^J+D^!\e^\"`Vyri^#@5wind^2!g1.7^!A415^'+j71^(+\Vyrin's Rev^*+?Vyri^#@5win^7/-$&\Cu54.7,38.3,2^*`e^#SNisland located i^"Y`middl^*%)^5Oq8.86,38.32^4,054^!1k0.02^49Q5^!;/35.79^49Q54.72,38.15^)/@^!!,^&>8^3Y>i^!&:lMeat^#%W|c#lSk^,-;385,1^)V|85,2^"-'^!!,^&>8$&y&}64.89,66.66,8^,*b^2jb Sit^5d}64.89,66.66^bn<mar Fellhew^(VL^#jp^%2S^4jb^%0N9^)MJGathering Ido^(HWMagmar Fellhew^4*"65.934,65.62^`K|Prospecto^"u)ba^"0v^%0N9^)<!^'jT Progress Repor^'uNProspecto^"u)ba^%/o^.!266^#5+89,3^5CP67,60.58,4^5?E86^!*@9,2^5@U03,68^:!>3^!:h82^).O^!e?spl^!#J Digg^!,0,^!+U^!e?spl^!#J Geomanc^!,0^%-meBerserk Trogg^:.5^!%8^+<19^&Em^!e?spl^!#J Digger^"-:^!e?spl^!#J Geomancer^"-:Berserk Trog^5AD$"('1^#%P^%%|^K%B^!7t^Bl!1.2^!/e33^,vQto Grizzlepaw Ridge
.isOnQ^!CD27^*}- 3^/#)39.43,66.38^4n241.00,63.03^5|\9.97^!EI7^5|\7.8^!Vw87,15^2z/6^!<V1.0^*D/Ol' Sooty^&%Uhi^"%Hhis^!%=Head^%CieOl' Sooty^"27wis^!2Kalways in^!1(his cave,^!%omay^%19dow^"67pa^'v?lower groun^'M[eOl' Sooty^"27wis a level 20 Elit^+nk271,1^(.\Ol' Sooty^2&z$"Bek^2Bb^%ZL^q\*^%sa^"[)^%(S^0Zy^;ZC^cC_^[E/^"B8^%(S^5B+^1C|.is^!'lC^((8$"D#6^#5353^AH-^4!8^!'lTurnedI^!!e$"@I[^#!j53^B!a^-Gd^('q53^*,`
.^%N2^%H/^#N1^-!P^)#5^4PZ29.64^/3-Mo'grosh Stronghol^*"2255^,2T^*cY'grosh Ogre^&7wMo'grosh Enfor^,7VMo'grosh Brute^'.fMo'grosh Brutes^#.Oare only found^%/Mthe Cav^!UEt is recommended^!U?don't e^!63the northeastern^(/Bjust kil^!%bm^%Gz2 other Mini-Cave^,6t5^!E'mob +Mo'grosh Ogre^5!929.64^5dE3.57,25.1^5d#73.61,20.23^4FK68^!,\1.14^4FK6^!GB28^7iy70.51,23.73^,#73^-#'^%&T$"j"n28^7iy70.51,23.73^,#72^2!96^"Fi9,2^26h74.84,25.08,2^26h68.6^"Fi9,2^26h74.84,25.08^-'D^,#&^!%{$&aJMFINISHED^3@h7,46.20,15^,1mThelsam^%g2^1A.17,47.94,8^4A124,47.38^_5'Jern Hornhel^"|U^%DF^*d0^9Jj^%zt0^)6(^"JS^%O9for^(3DJern Hornhel^#!6^52834.53,43.72^5A44.69,43^"ii^_E=istrate Bluntnos^"~\^%d8^*:aMercenarie^*Iy^.!W^0=j^+73^(8c^"!9^%8N^'!+s^#(.label^9'w3.938,50.954^_"@Thorgru^!%Sfly^'#U >> Fly^3#YThorgrum Borrelson^)'1^&#T^!sP45,11.74^kQyStormpik^)!F^##o^%!3^9#a^(P<Stormpik^%88^.;?078^#"a^&#T^!/?0,60.17^_#:Bailey^"S,mantl^!"@bankdeposit 599^![DDeposi^!S} following items^"2#^!0Ebank:^!#:134797:0|t[Elixir of Water Breathing] (^#u0hav^!;Mm)^&!mBailey^"S,mantl^72Z^,!0,67.84,42.50^_#:Gearcutter Cogspinner|r
.vendor >> |c#bBuy a|r |T133024:0|t[Bronze Tube]^#v6This ^"J7imited supply item. Skip^"u{step if^!"ZGearcutter Cogspinner|r doesn't^"%Yon^"&|^!"0tub^'(p^2!@^4*c8.00,52.00,^!9Fzone^"(Zwind City >> E^&A%Deeprun Tram. Tak^"AOtram to^"(Z^!E&^""#L^!P3your^#"A5966^!"6First Aid]^"Alnd^%"A971^!"6Cook^!%g^!P=f needed while waiting^%Zy tram^*}:will ne^"A3r^#"A5966^!"6First Aid]^!Alto be 80^!Q{a^%|wt^%P54|r << Rogue !Dwarf
]=])
