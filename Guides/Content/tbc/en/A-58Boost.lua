-- Tempo Suite · guía de subida de nivel. Licencia: Guides/Content/LICENSE.txt
local _, TS = ...
if TS.Guide.lang == "es" then return end
TS.Guide:Add([=[

#tbc
#wotlk
#version 7
#group TBC Guide (A)
<< Alliance
#name Boosted Character 58-60
#subgroup Alliance Boosted 58-60
#subweight -1
#title Boosted Character 58-60
#next 59-61 Hellfire Peninsula
]=], [=[
step
+As soon as you log in for the first time, finish the little tutorial section in front of your class trainer to get access to all of the boosted gear
.use 185964
.use 186051
.use 186052
.use 186053
.use 186054
.use 186055
.use 186056
.use 186057
.isQuestAvailable 64035 << Alliance
.isQuestAvailable 64052 << Horde !Druid
.isQuestAvailable 64053 << Horde Druid
step
.isOnQuest 64038
.goto Stormwind City,66.277,62.137
>>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |c#fDungar Longdrink|r
.complete^""M,1
.fly Morgan's Vigil >> Fly to Morgan's Vigil
.target ^-!=^#"a^!"EBurning Steppes,85.820,68.948^_"#Helendis Riverhorn|r
.accept 4182 >> Accept Dragonkin Menace
.target Helendis Riverhorn^""a#loop^#"GBurning Steppes,81.8,27.8,0^#"GBurning Steppes,91.4,32.6,0^#"GBurning Steppes,89.8,54.6,0^#"GBurning Steppes,90.6,43.6,0^#"GBurning Steppes,81.8,27.8,70,0^#"GBurning Steppes,91.4,32.6,70,0^#"GBurning Steppes,^'"Z^8!<^'"6^!!<>>Kill |c#eBlack Broodlings|r, |c#eBlack^#%<spawns|r, |c#eBlack Wyrmkins|r and a |c#eBlack Drake^*("4182,1
.mob +Black Broodling^('~4182,2
.mob +Black^#%<spawn^('~4182,4
.mob +Black Wyrmkin^('~4182,3
.mob +Black Drak^!*L^%)J4182$"C&}t^!!0^&%KTur^!,n^/%;^'%Q3^(%FThe True Masters^>+.^%0%TurnedI^"!o
#^%#uwith next^5#:4.333,68.32^`"sBorgus Stoutarm|r^"-mRedridge^(-VRedridge Mountains^&+.Borgus Stoutarm^&/W^!#ITurnedI^"!o^##:Redridge Mountains,29.98,44.45^_"qMagistrate Solomo^,!{^!!=^%!e^-!1^)!I4^8!<^&+.Magistrate Solomo^"*o << Mag^-*H4
.cast 3561 >>|c#wCast|r |T135763:0|t[Teleport:^'52]^!6|spell 3561
.zoneskip^,52^!!& << !Mag^'6G^D#l30.590,59.410^_#6Ariena^"52feather^%%h^'51^'%T^&51^&!AAriena^"52feather
.zoneskip^1#V1^!!&^M'P^,5147.87,31.31,^'08^,5147.87,31.31,6 >>Travel toward^!"URoyal Factor Bathrilor|r upstairs^?*q^,!S78.213,17.98^`%[Highlord Bolvar Ford^!.G^+)4^!(U^A(~5^B.+ighlord Bolvar Ford^!.G^?*q^,!S78.102,17.75^`%[Lady Katrana Presto^!#c^)0c5,1
.skipgossip^&#9Lady Katrana Prestor^?*q$"G'D^!%H^A%p6^d%G^E)H^!A(^!A!2^t@w^O1j^.?1^9*+^?!C$"B0\^!'4^?'Z22^B;J^45M^7&H$"?3?^,:5^'#g^,:5^D1Y^,:5^?"l^0:5744,69.01^b")rshal Maxwell^)!/22^<6D^&'6^*!_^<&z$"8@:Southshore >>^%7pouthshor^'JA^3>H^!"jHillsbrad Foothills,51.170,58.92^`N0Innkeeper Anders^"(6hom^!*nSet^"QwHearthstone^!7mouthshor^'JAInnkeeper Anderson
.bindloca^!S+27^#7!^0&s^_+tarla Harris|r^8%F49.338,52.272^"&0Chill^"20amp^'%}Chill^"20am^'5}Darla Harris^(*HWestern Plagueland^%*/^!%DWestern Plaguelands,42.909,84.494^`,7nchorit^!(3uen|r
^"@uSkip this ^!?uif he is not her^!KP^#-d947^-B!Mark^%YLLightbringer^'*hnchorit^!(3ue^%7~^!%DWestern Plaguelands,42.702,84.031^_!dCommander Ashlam Valorfist^(#G509^)WdClea^"bcWay^&"l^7!;^A&=67,83.546^a29gent Officer Pureheart^(#G5401^(#8Argent Dawn Commission^&.P5401^).CArgent Dawn Commission^(0jgent Officer Pureheart^1)"ADC^#G'17670 >> |c#wEqu^!#ie^#Fl3440^!FaArgent Dawn Commission] |c#wto start collecting^#Fl3447^!FaScourge^!)gs^"FE 12846^>"O3.41^!+t83^`+lNathaniel Dumah^)%[90^)9ZA^#!/ Upo^!49^'/QNathaniel Dumah^<3j^2!62.924,85.06^`)"Bibilfaz F^"6Pwhistl^!*Hfly E^!4-^*!0^(<qE^!4-^+,J^&1hibilfaz F^"6Pwhistle^(,_E^!4-^6,JE^!4-^+!079.405,63.983^`)!aretaker Al^!1&^&''28^)+WThe Restless Soul^'?u602^)+WZaeldar^"-iOutcast^'-`aretaker Al^#/`^!k/unter
#stick^!-ame 860^!-{|c#wI^#n+pet has no abilities other than^#(|227^")UGrowl]|c#w, ditch^"6"pet^!awtame a level 58^"apat|r on^"6"wa^!#5^""!wood^&1#Buy som^%)c4526^!(oDried King Bolete^&)8feed^"6"new pe^!+i^#)) 8948,2^%N5^4"*5,64.0^#&=sticky
.abandon 5211 >>Abandon Defe^!5G of Darrowshire i^!n+ have^"0sque^%33^)l&^1"741.2,25.2^&U.^1"742.1,38.2^&U.^1"732.0,35^(k\^1"733.8,25^(k\^1"729.9,23.1^&U.^1"726.5,37.5^&U.^1"720.4,20^(k\^1"731.4,29^(jK^1"741.2,25.2^)i4^1"742.1,38.2^)i4^1"732.0,35^+j)^1"733.8,25^+j)^1"72^&%Z^=!A^&%2^=!A^&#g^=!n^&#=^#n_Open^!,h|c#pLarge Termit^"JKds|r throughout^(*G. Loot them^&|_|c#l^'!. Termite^!?m^&U55903^%\}#label Egan^8!=14.448,33.74^`J3Ega^)L2^%-N^)F8^--;^#,WEga^%;Ih^!0*^"Af^,AY^!*9bBuy food/water if needed|r^!akWarrior !Rogu^-!V^-!?^#!./Rogue
.cooldown item,6948,>^!t;^:DT^.G.^%%'$'PF_8.91,80.84^).!^1!650.01,76.9^*}`Skeletal Flayer^%|k|c#eSlavering Ghoul^,,<09^'|>Skeletal Flaye^*,:09^'{sSlavering Ghou^#Sh^8!<9.2,78.^`EWMarlene Redpath^%"gfMarlene Redpath|r may also be^'j-^&:\14^)FkLittle Pamela^)T#lene Redpat^#?0^8!<$".H+^%0z^#M/^%0i^,L~^&@|1^-n"^#G{ Cauldron^(#:097^)F*ll Along^#Lytchtow^)[D^_Lf7^!".50^`"'High Priestess MacDonn^+[t521^.i)^#G{ Cauldron^(#:21^*hY^!"l: Fel^"V&Fiel^'t#High Priestess MacDonn^&[,^<GW8^{G6^%#q^#LJ^&PO^0L;^'LS^)/j^ML<^8"B0.116,71.561,-1^9"C0.038,71.713,-1^&N-^"#h|c#wUse^(O75432^!CbBeacon Torch^"CHnext to^!'"Tower entranc^!/{^),w7^&zb^6"A37.015,57.1^!jn^&."^%#J L^!nJilemaw|r^#9Ihi^+9?^+"~^&#K Key^%+.e^%#J L^!nJilemaw|r^!CGmay spawn as^!Ahapproach^%O7c#p^-#S^+#e216,1
.unitscan^&!*^*!m^@#N194,56.860
>>Click o^'@(^-!1^+*v^+oe^4*(^'*?^)-8Return^08Z^?,F326,66.105^<&72.422^!td22$"1%g2^>&h4.217,63.319^<&74.247,63.13^",.$",#13^*DZ^!_I^7!F6.681,71.13^=#f6.55^!+e156$"1#64^7Ycsubzone 31^"3/Travel^S%I$"65C^"#"^%3i^79(^%+p53^)bEScholomanc^'3"^=8b^%UE#optional^/yc5097
.destroy^'%VDestroy^",e^6%<^@"a665,83.77^aC;lchemist Arbingt^!,J^"B@Don't ^#+pthe follow up y^"V-^%!+53^*3oScholomanc^(3M537 >>^#+a^'?)ragment^(zDlchemist Arbingt^%|Y$"S8>^*)4^62m^(3)9^0=DDalson's Tea^(@%^W<v53.733,64.662^`E4ulgris Deepriver^&63Freez^)Fd^!,6cast^%,T848^!'!Flash Freeze^!b). This^#bTy stuns^!6_5 seconds. Avoid aggroing multiple a^"%,same tim^)I.498^-H|Wildlife Suffers Too^'CAulgris Deepriver^/\d^6EQ58.4^;Gb1.6,47^(a>^4B`0,4^)c{^5B`,57^(ah^;!`^=Mu1.6,47^%[V^:Bf0,4^,`G^5B`,57^+\'^53{,40.^#Mw^(=@Diseased Wolv^!Z@^"%BDiseased Wolve^%%.share^";ws ^!1`^"<>rrion Lurk^!M-. You^!J4need to kill^"Zgto forc^!:*eDiseased Wolve^![+o^";w^*2'4984^*;0Diseased Wolf^>)p7.796,50.67^!/Ic#wEnt^!nbe^,-M Bar^"1\^"@>|c#pMrs.^'-MDiary^"mlthe groun^(?D058^()aMrs.^#-M Diary^(5[58^).9Mrs.^#-M Diary^>!B7.86,49.88,2^'h;^2!68.48,51.56,2^'h;^2!67.39,51.77,2^'h;^2!66.64^!&l1,2^'h;^2!67.86,49.88^%#g^%BtW^!4Ning^#0Mon^&C)it^*Bz^"-L Outhouse^)BPwT^#BsW^!4Ning^#0Mon|r patrols a^!&u^/'b^!'K^![/Hous^#>/^"sO12738,1,5060^*(\^/!?^Q}98.109,49.654^&'D^%F3^%!`^#(|ummon^!)3Farmer^#&%^*;[5^!3b^%&1Locked Awa^?%u8.115^!"L14^)*eFarmer^#&%^6I'^#!gCabinet^#!U^&sS12739,1,5060^%Z`Farmer^#&%^@%t353,49.626^&'D^&iMocked Cabinet|r up ^"W, i^"&}^!![^(&B60^V%A6^!E252.427^7OFMalviniou^!/Z^8#7^&-Q^@NUMalviniou^%0-^AN"^5MN9^8M5Malviniou^#g9^#F4^""@^%K~^;*>176,52.009^OL=^*%B^59P^&9j20^eK28.348,31.99^'(p^("kNorthridge Lumber Mill Crat^#+|plac^!Jz^!"e^%vDBarrel^#i6then c^-"p^%vDBarrel|r after
.skipgossip^)[O^!;e^@[>638^)?g^0Zg^=>{1.923,28.0^a>KKirsta^!;-shadow^(;t60^*ZuUnfinished Busines^'?BKirsta^!;-shado^>Sw50.85,40.68,6^>8c97,44.47^=!D41.23^!6z4^>!D^'!N^*oKcarlet Medics|r,^"o)carlet Hunt^!;\,^"o)carl^!kPg^!:|^&o,carlet Knight^'<EScarlet Medic^%+l^&o,carlet Hunt^"o2^)<%^&,1Scarl^!kPg^&<.^&o,carlet Knights|r ^)<%^*+4600^!:[^"n/carlet Medic^(+26004^'n3carlet Hun^!&:^&+06004,3^%n1carl^!kPg^!wY^#+.6004,4^%n1carlet Knigh^>gq$"&#h^#-#^%*O^%,p^2*@^&*W2^)Tm^o*@6.38,34.11,5^<(>7.83,36.1^*C_Huntsman Radl^%6h^&"p23^%%!Huntsman Radle^#4_^09i^*4,valier Durg^!zl^)"t23,2
*^#;Dr^!zJa level 63 elite mob that can^%2Z^"Hw^!U#, if that's^!-Qcase just be patient^!'#wa^#;o^"3'valier Durgen^".0come do^"Aj^(1vvalier Durg^&yGisOn^!Zi 9474^9&*5.192,23.511
>>Ope^'3LHoly Coffer|r^'"Np of^'"K^3ApMark of^!"6Lightbring^!PA^'#99474^%ln^J?c54.520,23.81^*-k^/#K^"A@He^!HE^""'rolling up^!!zdow^"3L^!"F^1#<^=!A$"H)=^"'=^D'g^)~;^P-C^KEw5.7,18.8^'fd19^"A(^&fMHearthgl^?#+45.7,18.8
>>Asce^#G#Hearthglen^"gC^#%0^%N_either run straigh^&gKto^"#njump^"#ior c^!~Tyour way up^&%2^"VA^!+j^"Z8otector Lorik|r who^"*1strong E^!)~^!)troams Hearthgl^/*Q5^*>+^#Z9otector Lorik$"P#)^!([^:))^#i_C^)#*^Q(:^lm?$",e7^=b}^'C+^"BI^Hcv22^0cDWrithing Haun^%69^#i_C^)-%^<eV09,84.49^ah9nchorite Truu^"*B^##S947^*:qThe ^53T^'l0nchorite Truu^@-)3.418,84.83^`!eNathaniel Dumah^)(@^#EG^9Eo^##zNathaniel Dumah^1'9CountingTime^*@o^%lAExecution^"?0^&>Z^%lAAcolyte^'Ld^!_8^#3ci^!5ql^/lB^+K.537^%84^&lBExecutioner^"82^&lBAcolyt^>E(39.456,66.760^`zUhromie^!UA^"U;^(kf71^*KFMatter of ^!#E^&wShromi^>!B45.172,62.559^@`?858,62.040^@a>324,62.610^@a>10,63.92,2^<Gn8.06,66.^+8CTemporal Parasi^!"b^%}'627 ^"1=^+|o4229^!ltTemporal Dis^!M+r^"|H^%kzilos to mak^!M'm^"<_. I^"'Fsilo isn't pulsing blu^!!Ln i^!Bknot^%Bfny^"Jl^3"b^""=M^%s,^5"e^/Bj^&qz,^!*%once one dies, ano^!8/one^!Bjinstantl^#Ye. They will also keep casting^#"06091^!"%Slow^"!ion^!YYseverely reducing^"7Tmovem^%B.attack speed^-dQe^("U cannot swim! If^!YYget overwhelmed try to^!8+into^&t*61^!"%^"dDter|^#!jto evad^"!L^,jp71^%)"^."a^*WZ^**U^.}|4971$"5(C^&2T497^!6|^%2B^%"_ Out^8-V^=yt3^"u;^=y!2.6,73^?w-6,69^<yH49.6,63^Ay!63^<yH39.8,67^<yH3^"u;^@v52.6,73^@u:9.6,69^?vb49.6,63^Dv563^?vb^'#j^-{p$#17B53.020,65.7^!0v^Kft^"='^-f;^,<m^(=1^)TP^Ve`53.733,64.6^aBIMulgris^!@Triv^!J[^"Z*Freezing Ghoul^%ajcast^&0k48^!0`Flash ^!!/e]|c#w. This ability stuns^!&s5 seconds. ^"J;aggroing m^%48^-3h^*-~8^.@eWildlife Suffers Too^(9|8^)MuThe Wildlife Suffers Too^&-L^.!I^C-<58.8,58^<+K53.6^!6w^;Z78.8,52^<+K67.2^!{#^:(566.0,55^<+K60.8^!d&^;Z7^&#Y^<..^'#2^<..^'"g^<..^'"=^<..^'!s^<..^'!H^--`Diseased Grizzli^':;eDiseased Grizzli^&gb^)g; ^!CM^!7J^"D,Lurk^!-:. ^%Q-need to kill^",nto forc^"7LDiseased Grizzli^!7?to^"8z^,608^+O-Diseased Grizzl^>wY$#m)4^*VE^A.H6^(."Glyphed Oaken Branch <<^#n0^<-V^[UE.zoneskip Hillsbrad Foothill^#}g$"IT_^&2t^*`S^AQN^*.#^#2ZGahrr^!|+W^![:ing^@S2^<%562.573,58.573^O9C^+("^9"3^'"J^)'I^;8-^6e@Ea^/!@27.850,86.245,1^!"@Enter^!'sUndercroft cryp^*tcEa^/!@27.467^!Tc53^)-hZaeldar^"jwOut^")K^#;1hi^";'his^!:yHead^-aV^&D8Zaeldar^"jwOutcas^'Wf^%l95142^#!IEa^0<96.489,90^#9G^Z%%Pamela Redpat^)Zg514^*>lLittle ^"!.^'&{14^!ZU^#&h^"!.'s Do^!ao^"(q^*!.^#Y{^.I_5601,$"="A^!Zg^%&y14^!ZU^#&h^"!.'s Do^!ao^"(q^*!.^#Y{^8"<8.038,92.549,1^'Qw^2"69.643,92.522,1^'Qw^2"69.622,90.079
>>^!#A^!P9164^&Jo^"!.'s Doll'^!ged|r],^#P:30^&Jo^-!KLeft Side|r]^"GD^-!1^-!KR^!o%Side|r] throughou^"47buildings^'Qhy all^#Tvrandomly i^!Uj^%dS3 buildings in Darrowshir^!4)collect 12886,^!&G9,1
.collect 12887,^!&G9,1
.collect 12888,^!&G9^%w6^&W@^%W3^@!Y|c#w,^&W3^(!,^-!KLeft Side^%PUor^&W3^(!,^-!KR^!o%Side^(PUcombin^#VO^%Pv^-!N^+FT149^!7L^!WI886^%WL887^%WL888^>*4$",.j^*hB^,*Z^&*s5^)lvAunti^!jOlene^(2g4^)ckUncle Carlin^;*Khs >>^#tN to Southshore^"#|bBuy food/water if^!>:ed|r << !Warrior !Rogue^"#|bBuy food if^!>:ed|r << Warrior/Rogue
.cool^!u\item,6948,>2,1^(7e^040
.bindlocation 2^!W'^%%"^Y+gDarla Harri^!SS^!'~^0=a,49.33^!G1272
.fly^,8I >>Fl^!`~^-;O^#%@Darla Harris^<"?$"Y=I^!8b^?;e^D:g$#nsO2.70^!'#031^'dcommander Ashlam Valorfist^`f!ommander Ashlam Valorfist^)8123^!E=^#,hMission Ac^!/kished!^(%v3^"E=^#"'Mission Ac^!/kished!^>!B2.665,83.77^a#3lchemist Arbingt^+@\53^"E=^#"'^/[w^'!_lchemist Arbingto^?!C9.2,78.6^`Ij^"3-^(4&^!1Df^#3.^'4&^!Qa^!p0be^(yD^&3v^"3B^&}`^43415^)aFA Strange Historia^'2_^#3.^1=_^5fC96,76.754^&G.|c#pJoseph^%2K's Monumen^'CTit^!CF|c#lJoseph's Wedding R^!p!^*5w53^%0'^.*~$"9lY^(yD^'k91 >>^'}`^-w~^'y92 >>^#&Q^1pu^&'/3^*!L^0&H^'&d4 >>^(c%Annals of^)?9^4~e^2sb^>pI8.71,68.^<|}38.51,69.7^<o,0.63,68.4^<kw1.0^"k(^<||0.69^!|(^<na1.4^!lL8^<||2.17,68.8^<oS2.67,70.31^;kH^(%`2^<q?^(%42^<#\^(#g2^G#\2^<#\^("n2^>#\^&"@^(H<^="/2^?t5^%!F2^"beOpe^(Slmall Lockbox^1p/|c#lAndorhal Watch^'bBwThese are found inside^%4iburnt-^!<Yhous^!bB^*{?2^%*6^6Q9^4qb822,69.250,10,0^'WKthe Ruin^!,\^&"_Town Ha^?[B43.50^!z96
>>^"WGthe Ruin^!,\^&"_Town Hall^-#9Musty Tom^4w'^#"d^0,a^)"K correct^!#.Musty Tome|r will have its pages be a ^%!Ply dark-shade, or have a brown stain. If it's only half white^!LYhalf black, that is a trap^)"Kre can b^"c)s where^!KY|c#pMusty Tom^!fiare traps^!LYyou must o^##5^(g-a correct one^3fe5154^&6%$"35a^)4>2^(38^:3W4^(38^82\^&>)10^'2hBrother^-J=^+28^:B=24,85.06^`D[Bibilfaz Featherwhistl^!Pnfly^1Ll >> ^#E|^0Lk^&2ABibilfaz Featherwhistle^(EL^0Lk^=Ly81.518,59.76^`@Q^"%K^1Qq^"Ph^%&4^,PW^%Cj^!%c^%&4^-%T^&9,81^'%aVilla^#,l^28d^!%J^E_K79.405,63.983^`'aaretaker Al^*G6602^!Pf^%&4^2dg^&%Daretaker Al^+F=^1!551.41,49.^"v7xp 60-875^!-{Grind xp until you're 8750xp away from level 60^@"6106,49.937^%c{^%2-Skull of Horgus|r under^!Vh^*.O8^&U"^8"03.913,65.755^%c{^%2-Sh^!@Bed Sword of Marduk|r^%n~ground^*.O81,2$"K(L^"&+^%"m^P%{^'u1cast 3561 ^"/tC^(wS763^!\oTeleport: Stormwind]^![Fspell 356^)UT^&!E City^&"+!^""!^9%7637,59.28^`3fKhaelyn Steelw^#HQfly^'!F^(/J^&!E^&"BKhaelyn Steelw^!u!^&!*^&!E City^(!,Hellfire Peninsula
]=])
