-- Tempo Suite · guía de subida de nivel. Licencia: Guides/Content/LICENSE.txt
local _, TS = ...
if TS.Guide.lang == "es" then return end
TS.Guide:Add([=[

#hardcore
#classic
#tbc
<< Horde
#name 13-15 Silverpine Forest
#version 1
#group Survival Guide (H)
#subgroup Survival Guide 1-20
#next 15-19 The Barrens
]=], [=[
step << Undead Rogue
#sticky
#completewith RotHideCluesTurnIn
>>|c#wIf you see|r |c#fAstor|r|c#w, talk to him and kill him. Loot him for the letter. He patrols the road between Brill and The Sepulcher|r
.complete 1886,1
.unitscan Astor Hadren
step
#label WorgHearts
#completewith next
>>Kill |c#eWorgs|r as you travel toward |c#fErland|r. Loot them for their |c#lHearts|r
.collect 3164,6,429,1
.mob Worg
.mob Mottled Worg
.unitscan Gorefang
step
.goto Silverpine Forest,56.18,9.18
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tT^#&{^)#A^#'DMake sure^!#Uare full health/mana before starting this quest!|r
.accept 435 >>Accept Escorting ^"#=
.target Deathstalker ^"#=^#%=^A%#$"N#525,10.27,30,0^9!}25,11.43,30,0^:!}7,12.62,30,0^7!}3.46,13.45
>>Escort^*#B safely to^!#BRane Yorick^&'cBe careful!^"-+^&*Y|c#wcan spawn on top of each other, eat^!+vdrink whenever^&'Mable to^*+c435^*#~^;#F^*!_^Z(I^(!,|r
.turnin^#&iTurn in^0&Z^%&o29^'&eWild ^#+#^&&p49^'&eThe^*&?s' Report^&&G^(!,^%+5oo^8#C7.72,10.07^9!}5.96,1^!(V5^:!~8.37,15.56^<!J9.40,13.5^<!K60.11,10.51^<!J^(""^!!I$"E+i^0+~^5!D49.77,28.66^;!J49.77,33.05^;!J49.64,37.84,10^9!H45.51,41.26,100 >> T^%0B^+1m
.subzoneskip 228^;&B44.20,39.73^_+jDala^!7S^&*I1^'){Prove Your Worth^'29alar Dawnweaver^!!? << !Mage !Pries^8#f4.05,39.7^`4?Gwyn|r
.vendor >> |c#bBuy|r |T134532:0|t[Red-speckled Mushroom] |c#bfrom him^)%m4605,20,421,1^&)SGwyn Farrow
.money <0.05^;!?43.98,39.89^`4>dwin^%-n^(#Z2815^!#IIce Cold Milk^-#/ << Mage/Warlock/^"&'/Shaman/Druid^8#k830^!#ILesser Healing Potions^+#/ if they're up^)"~1179^&"l << Mage/Warlock/^"&'/Shaman/Drui^'81^!!. Harly^*"K << Mage/Warlock/^"&'/Shaman/Drui^"7p^'?b^_!pAllister|r^!2s|c#fPodrig^)&~77^'&nBorder Crossings^&"c+Shadow ^"&' Allister^<"940.93^&&|63^),mSupply^">h^*.O^%!p^!5_guard ^""E^9!N43,41.67^*Bw^""'^(!}^@!L^h#>^&!*^C"4^4!h^N0p3.09,41.33,8^9/22.75,41.30,8^9/22.76^!!00,8^9/23.43,40.87,2 >> Ente^"D/crypt^>);^%!c^_&<^!I2c|r in^(!L^&<|^!<%^%<l^8;u^#%I32^*(0peak ^"KJenferrel^(Dh^(%@^#;ud Field^'%&High Execu^&I6c^<!B2.79^"!a^`=oenferrel^)=!^!<F^%<l^*<:^%<{4^)<pDeliver^!@,^.!6^&<}32^!(0^%<lSpeak ^"KJenferrel^&%K135^(<#Zinge's^&"+^(B(^(%bA Recip^!!p^"&T^(%m0^'!+Return to Quinn^&%DApothecary^*!Bdd^!Jiitem^"=`429^AA<49.12,36.72^9>s0.32,39.22^<>v1.86,41^??t1.53^!*&^=?q1.62,44.8^<;n51.80,46.60^<>v0.83,47.74^>;m12,36.72^.>HMoonrage Whitescalp^#Cb^%JB^";d^"C9^.!2^(C)Son of Arugal$"6@3^5>K^')Z^)(N^/>a^&>v2^('Srugal's Folly^10LRemedy^7";2.74,27.70,8^,@dValgan's^"+A^*2oRemedy^7";2.74,27.7^;.t53.13,27.92^:.s52.94,27.88^:.s52.83,28.56
>>^'4Mhouse^!;_go to^!3"second floo^(J4 |c#pDusty Spellbooks|r^!Q;he ground^*(+2,1^N6[53.39,13.32^.#6The Ivar Patch^*"s^!-"^#ME^5!953.39,13.3^<!k3.08,13.11^:!>53.27,13.16^:!>5^!3|12.5^`@}^!-"^&O%^!Q;he second floor o^!>; house^(Ny0^(%`^53-^)!k$":W9 outside^(+A^(`V^!%bthe Foul^7TT^8(901,14.02,6^</y^!#|82,6^<0s4,13.91^).M^!%bthe Foul^&P5^%fBhis^%O{^'aT^(Yf Clea^"'jentire front area^%!Ebarn^!'_pull th^#f|eRavenclaw Slave^%YLoutside one by one.^&"D^!"sis protected by two^;!Sin^!!1^%!k. You ^!a:olo^!!\one^#!om as h^'l"forwar^'"EThey^!`Yimmune to fear!^"KI^#Hh^#Hp^*,b^!`<^#%Y^,%jmob ^,!K$"D`/^!%w^%'|^D%j^+,H^"0~T^!(+
+^-"?There may be a^#!S^*3D^#!;^#>warea! This is a level 25 elite, steer c^!)#^%P1^!lO^99C^+"&Nightlash^))uBear^F`!^%%e47^%9dFerocious Grizzled Bear^"%?Giant Grizzled Bear^(9EOld VIcejaw^*1@Nightlash^9[)44,21.0^*)vRot Hide Gnoll^!p1^!2[^,CC unti^")nNightlash|r^"g-s. ^!)qand l^!)Ser^")Ke^"_fEssence^b&C37,1^*f?7,2^(%5^(#m^!+3^&#/laderunne^#%O^&#0Mysti^#Hh^+&uKillianV^!Wg$"Z&[^H'6^-qCSpide^;&JBloo^1/1 if^#(9Kre^!sO^"NQspinn^!TA^!(!s up, SHE WILL KILL YOU! She has a 130 damage sh^!"hon a 15s cooldown,^!"=110 damage instant shock ability^.&-2^%ELss S^"P)^(%&^2"T^<%&^"*k^+&q^5*Y33.00,17.84^_0F^#&q^+dM^"&j tr^!'`^#/,^#&q Sanatha
.isOnQues^!K>^AIw36.33,1^!DT^76,37^!v!5.99^;FV35.67,16.0^<lO34^#n#3^<FW33.99,17.2^<FW34.14,15.2^<N'35.06,14.5^<M,35.85^!<93^;!?^)#=^-L/$%J*E^:Os1.60,21.65^8!<41^!{Y^!v,^;S[^(!F^;S[2.36,23.7^#z+^5!944.67,24.8^=S_6.08,26.6^&S2Finish kil^!l6$#)2a^5!9^7u\bac^!+`^Au=^#,w^*:f^5!9^uW[^%AU^!h1^%AH^,Ue^'Ih3 >> ^3Ul^:z8$%fj3^!k:^&&m^.k.^&fu8^(&F^"Ahcrepit Ferr^'&.^6jq << !Mage !^"@B^9(305^!'p8^_"'^#~O^-{c^;~/^*z#^"q"^57A^/}W3^4}C$"s||^9~Q^(#b^,%E830^!!GLesser Hea^!1ePotion^*#uim i^!PNy're up^"11^"#C1179^"#91,1 << ^9~Q^%#/^)~w^%&s^%~Q^!~W^?&c8^!-u2^`>7Andrea^+#eBuy^"!P491^!!G|c#fWise M^!cTBelt|r]^#K<er i^!PNy're up^'lPndrea Boynton^(~k1400^&&tHun^:|95.01,39.30^_"JNadia^!(}Buy a^!#E549^"'[|c#fFine Longbow^-##it's^!"h^'&z304,1,438^"LB^"&w2515,1200,438^"&e^%"2^#"cNadia Vern^*"L2633
.itemStat 18,QUALITY,<7
.itemStat 18,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<10.5
.equip 18,2515^,";/Rogue^:9+^!!j11^_!cAlexandre^4#W539^&#<Agile Boots^A##lexandre Lefevre^("J2633^&";^#&LWarrior^%,A$"e#ho^#.i537^&"8Stab^5",^)`k^!C?^C!e0^()8^1+{#optional^,8&Shackles^"ZjE^!%0^#bN^?*>
.use 4786^"%kcount 4786,1
.xp <1^!__^"%16,4786^-)6#optional^,8&Shackles^"ZjE^!%0^#bN^<'f^""d^!-0^)"W^#-0^#"D4^'"<18,^!-0^3+/^U#b^7&S^&"d8^,"W^!-&^-"B8,478^"@t^6(>^U#b^7&S^&"d8^,"W^!-&^-"B8,478^"@t^6(>^U#b^8&/^&"d9^,"W9^,"h9^1D,^&!{^<FJ8.17,1^:LN4.46,36.65,1^:LN4.91,33.14,^!t{^%G;dow^"@Nhil^2H(^%?Z^"?O$"ahj^"Fa^&!{^<L|^!Q131.0^<K*22,31.5^=KW3.51,32.38^>KV61,31.1^#PF^8S528,30.2^<!p39.70,30^?Zl8.96,29.1^<!p38.28,27.1^=Yo7^!Qw4.1^=Z=8.07,23.1^=YB8.56,21.9^=YB9.73,23^>Z?41.49,2^!!L^=S:14,25^>Yq41.17,28^>Z?4^!y429.2^=QA^()M^-`}Moonrage Glutton^!pMnd^!+CMoonrage Darksoul^:W/^%){^1}_^#+EMoonrage Darksou^!pN|c#wenrage whe^!+)^"o;below 25% health^#os^!7nquickly whe^!+)^"o;low^+Vg^"Hjmob +Moonrage Glut^!Aj^(z-3^%\7+Moonrage Darks^!vh^@*A^++w^5!:58.39,34.79
>>Click^!+(|c#pBoat|r a^!W' ^"|H^"})docks^/}[^#+EHands of^'y_^#+1a^!;- to^#*o16^!'Dhave a 5 second melee range stun^)dI^&SZ8^(}y^1Qy^&S19 >>^#S"^&tjClues^<NH9.89,60.33^."<Crate^(Smamp^/!g These mobs cast^%:Q846^!4nFrostbolt^!KPwand flee at low^&%ePu^%%W^![Jand^!`:^"%Uone by^!=p^"w-you can safely c^!"8o^%Siat^!>}^%SZ77^(}yBorder Crossing^(S478 >>^#S"Maps^!'DRunes^"#T^!WTan Apprentice$"=\>^`FTlist^!lN^#.1^/bF^!"y^%#>^-"k^%##81^'"v^!"T's Analysis^&DH+^"jO^#}d Allis^:N0^!Us40.93^(b>3^(#A^.aZ^##J81^(#A^!"T's Analysi^(#'82^'"v^#"T's Inten^!SC^(at4^'"v^4aZ+^.aA^AcO.group^"!'^`FT$%7'9^\"S^@_5^"%E^`!d^%'9^(#w2^-#j^.#0^#"S^4&Z$"8"s^&/v^(3NAmbermill Investiga^+!/^6&Z^'(d$"i"m^4&Z$#=m&^#=`RotHide^!:>TurnI^8wK$".qH9^(%)^,:G^&'K40^''@The Engraved Ring^CoIUndea^8[y5.62,42.5^`nJKaro^!{F^#%3632^),ISupplying^!!1^(5;^#'J63^!,t^%:Nide to^!!1Undercit^'0OKaros Razok^"!'^+#<ZingeAndFaranell$"1#tfp^'"8 >> Ge^"B`^&"7 flight path^!u~^%#{fly^'!g >> Fly^C!n.^&;'^'!f^2%&^&!f,61.48,41.8^`cIGordon^+"c^!|Z^&&*^3!q^'",^!(5^%<fichael Garrett^'s>ordon Wendham^&%'Troll ^%V=^"#{ ^#V=^##t^&!f,61.15^!-5^PyT|c#b^##(^"GofLouis|r|c#b.^!hE^!WyT13514^"\GGnarled Staff^-w=^(ng030,1,47^![p^&fv5544^&!qLouis^!!9en^)m_6^4mj6^AmN1.^"[`^>!Q^+(9PyrewoodAmbush
+^&\\^"Dn14^"\GGnarled Staff^#\/2030^)\#2030,1^)m_6^4mj6^AmN1.^"[` << Orc^5!9$"/'~2394^!"mBearded Axe^9&P25^1&2^&i[^f"4^'eH^)!<^I#B2394^!"mBearded Axe^&"Y25^+"L2^!eZ^j"8^'eHTauren^5!9$"/'~30^#QNRock Hammer^:'=6^0&|6286$"#,a2.^'{_^,"Q^5ko^-%G^1kI30^#QNRock Hammer^"Q>^!Yhyou^"Y_^#UD^!fa^"#l^*s+202^!qw^h#M2.^'{_^"l)$"?"C$##3j^#"I^[&!$"N0q^"vu$">"B5343^!%!Scimita^,-w.^,-g7^0'<381^#0t^c#D8.^4-=^+"U^\%f343^!%!Scimita^%y(202^##3^&*K7^k#L8.6^HA7^'"@47.20,59.69^&GN^'"@47.20,59.69,12^&GN^'"@43.55,68.11,12^&GN^'"@45.20,71.67,1^!Op^"d8towar^"[S^!"Z^([Y^%"P|^#O.^\CP^%"P^([Y^!"Z^"K9The Apothecarium^'K*4^)f'A Recip^!F[ Death^'WEMaster Apothecary ^7"P8.84,69.25^&Bf135^)J|^!"Z's Delive^(iJ135^(eYSample^!oFHelbrim^'WEApothecary^""[^.!?50.16,67.97
.solo^d\K^%"P^([Y^!"Z^"K9The Apot^P&,^%PP5^(PG$#J%h^(Y5^(+m^"SZ^.)N^%+}Ma^0"Y85.14,10.02^`Wbnastasia^!H\rain 2137^#j3i^!6hr class spell^'VCAnastasia Hartw^!%1xp <14,1
.xp >16,1^+#)^'#J$"4"w2^%p.^N!Sxp <16,1^<5D83.86,72.06^_"YCaroly^"NV^!!U17^!%U^>!WCaroly^!=nd
.xp <14,1
.xp >16,1^61w^."w3.86,72.06^_"Y^.#>6761^U#)^)"?Warlock^/"#8.93,15.8^`!dRichard^'#762^"Ty^=#%Richard Kerwin^2"P^(*[ << Warlock^9".8.93,15.8^`!dRichard^(#7455^A#)Richard Kerwin^(%[^(*[ <<^#e0/Mage/Warl^1&m69.54,26^SlU^/@8Zane^2L*718^"<ymoldering Wand^7EB5208^+?.5^+>|8^4<<8^AAh3.^'DiZane Bradford^,_i^7+=52,69.10^_#!Mennet^(\M1886^(1yThe^"2tstalker^'!gMenn^"'8kad
.isQuestC^#;M 188^";W^'_d^7+=^q#?^%7i89^(7_^M"0TurnedI^""A^C!J54.84,76.3^`eJAndr^*db189^)}2^0"0^%7i89^(u#^7"0Andron Gant^&!dTurnedI^""A^C!J55.43,76^"m~Loot |c#pAndron's Bookshelf|r behi^#:=Andr^"db^%Aa^!#,^!HT^W"L83.53^!'t^`95^0)I^!#)^@#M97$"*&sTirisfal Glades,58^!4j8^"vI^&F2Tirisfal Glades,59.75,84.64^_%LVarimathra^)pB197^<#Q^#"eVarimathras^8"O^.'N73.19,55.1^Y{}^#3,Mary^'5D3276^'56^!2l68^"2eHeavy Linen Bandage]^'%Iary Ed^!!?skill firstaid,<40^#91^.'N73.19,55.1^Y{}^#3,Mary^'5D3274^'56Journeyman First Aid^'%Iary Ed^!!?skill firstaid,<50^+91^2cL48.32,15.9^`u?Angel^(>M116^D>?gela Curthas^:Ap^/f0$"/"a28^B;M^"!_ Curthas^0?O^":Y^1T956,18^S[<^)!kLazaru^");^">&0^)#d^7!=Father Lazarus^A=B^":Y^8<s47.56,18^S[<^:#H810^BD)^2"\^0";^*15^5`6GrimsonthePale
.abando^&;gAbando^0/-, there's no opportunity left to do i^!6!On^!.[^8.L56.2,96.^`3U^,/P^#295725^+2.Power to Destroy...^3.vdungeon RFC^,1>^/@O3.27,48.55^O!T^*9-ichael^(5Q63^!J6^%5?Michael Garrett^&"|6324^'"mReturn to Podrig^'0Yichael Garrett^1d;^-&I^m!q^*9-ichael|r
.fly^!"dSupulcher >> Fly to^!"dSepulcher^'0Yichael Garrett
.zoneskip Silverpin^!Y\^"+N^0'#^,&Znex^/+L^\!b^*9-ichael|r
.fly^!"dSupulcher >^m#b^&ca^.(t^.#%,43.43,41.6^Y7k^!!D^"&l^+'_4^('L^.&w^(+'^.#%,43.98,39^b.ZGw^"SEvendo^!#e|c#bBuy^#K74830^!8wLesser Healing Potions^+Jt if they're up^!'_^"#EEdwin Harly^+_,^5"T^.#%,56.48,45.94,1^!:KEnter the Mine^+!Z^"de^2,,^.!2,58.56,44.85
>>Kill |c#e^#,, the Pale|r. ^!G&him^!ehhis |c#lHea^!Tb^&FJ42^!5=^#!n^#,, the ^#,!roup 2^&&{ski^7%'58.12,45.5^%BS^.!2,44.29,41.09,30 >>|c#wJump onto the wooden wheel. Perform a Logout Skip by logging out^!h[back in. If you don't manage^#17this, run bac^!##^*'i|r^*!Z^\#ZDala^!!s^%n/^*+DArugal's Foll^'l'^!JM Arugal's Fol^!(W^7#v0,39.73^&%uDalar Dawnweave^+!p^I(G7.90,63.10,12^!HPsubzone 233^#9K^(u(Ambermi^!lp^)'Poo^8%B7.12,63.3^'v;^0%:7.91,62.48,5^'HP^0%:9.10,61.88,5^'HP^0%:9.79,63.08,5^'HP^/#q60.79,62.55,5^'HP^/#q61.98,62.56,5^'HP^2!J00,64.89^)!-^2!y10,65.93^)!-^2"E02,67.10^)!-^2#@5^!p{57^)!-^2#@62,65.17^)!-^;#j^!!,^(,`^!&San Protectors^'uPe^!&San^!m{s^&,Athe^",6thei^!HslPendant^!;\^'+}7^!S3mob^"&Tan^#p8mob^"&Tan Protect^!GZ^(+M^,&6Berards^!HL^&@b^0&~8^#|394,^!tN^'%@ Pyrewood Vill^!p6^'<~99^8,8^%!=Ambush^%%-the^!#d^%!=|r mobs^7#LShackle^+#+^"Z*mob^'!>Wat^"9Gmob^'!>Tailor^""a^&!=Sentry^""a^&!=Le^!Dpworker^""a^&!=Elder^""a^&!=Armorer^)!-99^%"F4^["=3.97,73.23^"3Y^'3Pinn^!#hgo ^#0.second floor^)!-4^!0i^.3?^E")2.98,73.22^)%-^(y9^"")^(8-^"7vBook|r located i^"7Fb^%bK^)){^!TW^!%.^.!2^3"<^3#_^:1n45.89,74.17^.9MChapel^8("^6!e6.50,74.3^`PbFaerle^"zH^#3/452^'DT^'%)^"'H^")S^(IA Faerleia^;#u^"!|^,'Q^6!e^!9Y74^"gs^*'@Councilman^(*`Lord Mayor Morrison|r that show up^*'A2^%'3^'!6 Smith^!bFmob ^'!6 Hendricks^""d^'!6 Th^),1^'!6 Wilhelm^""d^'!6 Hartin^""d^'!6 Higart^#"e^'!6 Brunswick^""d^'!6 Coop^%+*Lord Mayor Morrison^+&v2^,"7$"3%B^%9M^!##^%9@^K"t^+nP452^H6h45^!(b^!J5^8Bf5.66,74.90^)j?^/!344.11,73.50^)j?^/!345.41,72.42^)j?^/!346.61,73.00^)j?^/!345^!(b^"J5^"7.Finish kil^!G($#n3C^&=%T^!"H^6!:45.51,41.26,10^):O^2Fz^&CI^!Q(228^}Fa^"E5^5EU^4!8^CDc^-(h^E1i2.79,40^"uv^Z*>Renferr^*YA4^#:P^%ET Recipe^!#z^!)#^'eV^'3>Renferr^"1y^-(f^25;^E!I^"Ud40.93^`l~llist^"Lt^%"d7^)zL^&!I Investiga^!T4^&"8Shadow^#hz Allist^1%C47^*%. << Hunt^!JK^3!745.01,39.30^_#UNad^!/f>>Buy a^!TT549^"TK^!/pine Longbow|r] ^"T)er if it's^#4#llect 11304,1,438,1
.collect 2515,1200,438,1 << Hunt^(YWNadia Verno^!2Eney <0.2633
.itemStat 18,QUALITY,<7
.itemStat 18,ITEM_MOD_DAMAGE_PER_SECOND_SHORT,<10.5
.equip 18,2515^-&:Drui^3cmca^!kB9^!umCast^"#e75^"{/Teleport: Moonglade]^&&3Drui^%a-Moonglade,52.53,40.5^`6vLogana^#,vrain^"b8^=mlLoganaar^#(}^'o5^%lB^"S2 ^%l3^-,W^(7Z2^%/6^'o5^%lB^"'= ^%l3^7'/^(7Z79^#(}^'o5^%lB^#Qh^#l2^-,W^*/J^"(|^'o5^%lB^#*"^%l3^&/hF^'/\^+EU^7!H^!tj^%!)^.;e^+=Q^%&nTauren/Shaman/^%)Hhs >> Hearth^%4+Crossroads
.use 6948
.bind^!F>ion 38^!Eu^)3t380^&&o!Tauren !Shaman !^%)Hhs >> Hearth to Razor H^!VLuse 6948
.bind^!F>ion 36^!@.^)3t362
]=])
