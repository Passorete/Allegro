-- Tempo Suite · guía de subida de nivel. Licencia: Guides/Content/LICENSE.txt
local _, TS = ...
if TS.Guide.lang == "es" then return end
local faction = UnitFactionGroup("player")
if faction == "Horde" then return end
TS.Guide:Add([=[

#classic
#tbc
<< Human Mage
#name 1-10 Elwynn Forest Mage AoE
#version 1
#group Alliance Mage
#defaultfor Human
#next 10-12 Loch Modan Mage AoE
]=], [=[
step
#sticky
#completewith next
.goto Elwynn Forest,48.171,42.943
+You have selected a guide meant for Humans. You should choose the same starter zone that you start in << Gnome
+Note that you have selected the AoE guide. AoE is typically a lot harder than single target mage, but a LOT faster
step
>>Delete your Hearthstone
.goto Elwynn Forest,48.171,42.943
.target Deputy Willem
>>Talk to |c#fDeputy Willem|r
.accept 783 >> Accept A Threat Within
step
.goto Elwynn Forest,48.923,41.606
>>Talk to |c#fMarshal McBride|r
.turnin^%"7Turn in^.")^%"w^,!:^'"?^("3Kobold Camp Cleanup^:!u^h#&5261^("3Eagan Peltskinn^%#c^2!n6.2,40.4
.vendor >>Kill wolves until^'%t50c worth of vendor trash. Vendor, then buy x10 water from Brother Danil.
.collect 159,10^#!uxp 2 >> Grind to 2^;!u,40.2^,!IEagan Peltskinner^'!+ 5261 >> Turn in Eaga^+%F^%&>^/%J^%%e3^))*W^"#`Across The Bord^<%;1,40.7,40,0^7%437.6,40,0^3"'7.6,37^!#z,0^5%41,40.7,40,0^7%437.6,40,0^3"'7.6,37^!#z,0
^##hYoung W^"#`in^!+Tarea^!,lMeat
.^%-i 33,1^8",7.4,35.3,40,0^3"'9.7,3^"#{,0^3"'7.4,35.3,40,0^3"'9.7,3^"#{,0^3"'^N!k^##Q^#-"Vermi^!(+^%#:^(#)7^:"y^&(m^7'o^G(d^"'I^%(.^P'<^!%&1.5^(*s^)*;^,*'more^6)u^s.k^)(2^1-"^=-O15^('GInvestigate Echo Ridg^'!M3104^(!AGlyphic Let^&6T.xp ^!%\^&/33^:%55,36^:'s6.6,32^:(:8.6,34.0^:(85,36^:'s6.6,32^:(:8.6,34.0^1'IWorkers^('"15^<)t7,41.4^!/=3+1110 >>^&/31110+/1400xp on^"6Bway bac^!"Ptow^94h7.7,41^*0p^)#b^q#&^"(b^%)C^5(Q^<)&2^)7sSkirmish at^)(F^#<nGo upstairs^5.+3^"1f15^7.-5,40.0,15^7.-661,39.40^',iKhelden Bremen^,!JKhelden Bremen^(!,^%(2^%)C^,(".trainer^!)Grai^#"oclass spells$"*9'18^((.^#*Nhood of Thieves^7!v53.7,52.2,6^5+K55.7^"456^5+K54^")39,6^5+K53.7,52.2,6^5+K55.7^"456^5+K54^")39,6^(+(Defias Thugs. Loot them^!6DBandana^**k8^<3-^("N^<"-^%("^!!a^%#N^4!Q^3"C^%!j6^)!`ounty on Garrick Padfoot^'.690^)9\Milly Os^!<W^7!;^=)5, repai^87O^@'5^!!A31.7^8&=0.4,27.0^7&=^!!A31.7^8&=0.4,27.0^7&=^!!A31.7^8&=0.4,27.0^7&=^!!A31.7^8&=0.4,27.0^*%vLaborer^&<Umine^(%@21^&%3xp ^!-{^&0)5^"!_#era/som^3&80.7,39^.@~^*!l^)*h^#!|^%#4^+!l^&-Q^+!7^')"^):)^!!8's Harvest^#"Dsom
#phase 3-6^<"6^&!*^*!7^e!s^+"C>>^%+S Buckets of Grap^'BQfield^5'k5,49.4^)B:904^9+/57.5,48^!!v^!#.^%)4and loot his Head^("p6^*"c+117^("T^15j1175+/2800x^4'l^&!}^w"C^*6t^-'v^>(G5 >>^%@Arape Manif^&'i^z6*^#!+^!/k^&0M^6/\^p;0^"9J^%&A^49=^=9n5^)(&Report to Goldshir^#9(^(&&^(8|^"*;ain ^!8vcas^4Uh9^"CK6^88*^!E,1.3^:>"471^!IB86^&"~^%HbNeals^,#s^%HbNeals^+((5 >>^&<g^E''5.6^!1!^&"~Falkhaan Isenstrid^.J`Falkhaan Isenstrid^"J<^&?J5^):wRest^!*:Relaxatio^#Ai#softcore^Mb@39.5,60.5,200 >> Die^!*:respawn a^"+lSpirit Healer, or run^0"D^2!;^!0w5.9^(4J^*Ug^?4342.105^!!j27^4*hDugha^)Bq^")M^%&Y^1)@^-)qDughan^';c^![[^#%!The Fargodeep Min^9".2.9,65^%D>>>O^&B2ose left as^!\tgo^%1GInn^3!<3.283,65.721^&%{William Pestle^,%ZWilliam Pestl^!*G^%;a^!"o^-aGndl^9@H43.771,65.80^',AInnkeeper Farley^,%ZInnkeeper Farley^**F^"%(^%&Y^1#w.home >> Se^!f-^*dc^1)8xp^"1[^&;Z6^;"{,66.4,12^5-j3.2,66^!8{^'H>Go U^#.q.^PH52.1,67.^'"ORemy "Two Times"^,"5Remy "Two Times"^(#D4^)gJGold Dust Exchan^%Jq^3*MBoarMeat1
>>S^!lEkilling some boar^"%Wsee^"CToa^'\J^"cq769,4^7"{34.486,84.25^'"O"Auntie" Bernice Stone^"7=^+"4"Auntie" Bernice Stone^!7=^(#D8^)ZbLost Necklac^34Q34.660,84.48^(>va^7!eMa^3!78^)1!Princess Must Die!^9#Z^%*!>> Get^"#"^#*!^"\Vnearby^#**^)ID60^%;h^&#Slabel^&*"^00B>> Get^"#"^'#n^!\Unearby^#**^)ID4^&a4#label^!#j
^%U.mobs east through^!+Houtside of^(B%^3'%132,85.72^-:6B^!9<Maclur^)6B8^*Q~Lost Necklac^'2v^*!T^'&V^)MGPi^#)billy^*"u^'*2^6,y89.^'96Maybell^%!N^.&yybell^)!N^%Se0^)MG^"jZLover^;,&4,8^!Bk^&4P^%p;buy as much milk^%1Kca^&6Q^66>^#B/^e)n29.840,85.99^-3gTommy Jo^-(.^%N:0^*=K^"jZLov^!\i^#'0Tommy Jo^*(Z^&Sf1^*a!peak ^!#EGramma^8/92.5,85.5
>>Finish off getting^"IG^)"~^#)z8^'GU^>/2^J.D^%(;^*!e^+'D^A.l^&'[^)A6B^#G*^('<^""_1429,34.945,83.855^,":Gramm^-,`^%!n1^+B#peak ^!#EGramma^&!HGramm^*,~^&!*0^)0iNot^!3i^#6>^2+"^"*(^u+eGold^#0C^[1/$"A0>^*?u^+%@^<.W^-7Ltoo^%PE^!GFinto^</q0.5,82.3^)!E2^%!8^%Njoldtooth^"&-^"%k's^;4=^!A;78.1^)'S^'texp 7+16^!B=^"0<until 1600+/45^!M[^"!5hidewindow
#requires^,"#^)3t^'#u^'!9^&'y$"9;p^%%k^*vv^/#u^!!f^!'g^!'#^%Th^(EU^!!t269^-!k269^'!U^;>Q^@>W^?=v^#%k^"=H^&K"^/=:^6>3^&=P^)BaA Fishy Per^:wp^0G5$")F~^""{^%#\^+"l^<LJ3^)AHFur^!S?Concerns^&!*^"L+^%#\^0K{^%#&7^)9PThe Jasperlode^=Kl^dN5^*JS^=J.^#!(^"Ib^.~p^")'^4JE^&Ij^*5[hipmen^!L[Stormwind^&!*^#0P^%#\^-0B^'5g^!L*C^"7Oing Kel^#)L.xp ^!@&^&G*8^#!umoney <0.125^4LF4.0^-%UBuy a 6 slot bag^"4KBrog^#!($"QLj^+N{^&%MBuy level 5 Water up to 40^+,fMurlocs toward^!1N^!3p^&eH^&swKelp Frond.^!II^",Po^"Pkisland if^"=btill nee^",W^5lE6,63.3^8l'1.4,64.6,5^6l%7.6,62.8,5^6l%6.4,66^:!e3.8,66^&!>^'z[1^(6p^!7O^&7H,^!#?keep follow^%@Nmiddle path^2!761.8,5^!'O^5!:60.4,50.2^(5{7^:@173.973,72.179^-=Yuard Thoma^*b&^*G`^0,}^#<duard Thomas^'-6^)7pF^!(*he^"GPGuards^'dm^)YvProtec^"\lFrontie^#+*^3D(Prowlers^%6hProwlers^%D9do ^"b0quest^):25^&6p^4Onea^'!|Bea^6!j. ^!!vany^%Ig^+!M^#p.^2%e2^!z.^!Y1^##}^*/*^:#(4^)37Discover Rolf's Fat^81~81.38^!,D11^'SdSupervisor Raelen^,%@Supervisor Raele^!4(^%"m54^)37A Bundl^!?\Troubl^81~8^!)96.1^C1U^4!8u^%AlKeep an ey^!?f^!*<the bu^"AUof logs^%d{bas^&?\tree^!!N^"II13872,^#4&^%Sa^#!z^2&~9.8,55^!k4^#2-^(0Qguard's corps^8#'79.8,5^"Lj^"'G^!/{surround^%,ocorpse. Pull^!!52^"/|in front^%!8huts, move away^!-#sheep one whils^'_G^!E`ther, then^"0#the sheepe^!Eu. ^&z}carcas^&/wground
>> Be careful as this^"'O can be difficult^'9z^**l^2%v^&8@^)5N^'hQ^#*<^7'&6.8,62.4,4^5,883.7,59.4,4^5,8^g!k^O!k^%eYrunning^!DS, f^'Sm^((e^B(52^2!6^l+M^%nu^#*Q^'?t^4*A^#'{^&/'.xp 9^*:=9^+(#^!."^1!579.457,68.789^'+@ara Timberlai^.+'ara Timberlai^)*b83^*"Ed Linen Good^;)!7,7^!{=^6'A9.7^"&b^7&|2.0^"'*^9'B7,7^!{=^6'A9.7^"&b^7&|2.0^"'*^#&T^!,Mthe last^"+~for^35O^,4E^F36^O7E^"5_^&Y'^15M^%#K^")>^/u\^%6=^:6J^!"a^%2!eliver^#)('^#!p^&!_Deputy R^!D)^.KGHaggard^6KG^#![Farmer Furlbrow^&!_Farmer Saldea^-(PFarmer Salde^"Kt^&\A^)!<^(|Hryan Stoutmant^&)t^4;)^"m[^44iWestfall Deed^"E&the Defias (lucky drop)^(+t972,1,184^'FU^*`2Furlbrow's Deed^8#C0.5,7^!@>^6>/8.1,77^!38^5>.8.2,8^!@e^6&*0.8,80.9^7>1$"S"W$">"W^%2Kcirc^&77farm,^&7;^##j^%H?^#76^"H3Bandana^)@D83,1
.isOnQ^!6-8^#VH^&/s^#%C^1!569.4,79.2^'@n^"%C. Use a Lesse^!}Dl Potio^!7sm before if^!GUed^#6iher^&:\Collar
>>Y^"l5 also jump^"`Dand forth betwee^"<Ofence^&<Sedg^&@5farm to^"<~^&{dand^!!H^!?&^*#18^'F4oftcore^9s(^48p6,69.7,120 >>Die^!#Nrespawn^%@@Spirit^!!uer^#Mc're low health,^"=-wise jus^!8C^"`Dand handi^#s.^42+5,68.^Z4q^%a!^!4*^'.~^+3y.is^!"wC^'#-^))sRedridge Mountains,7.87,73.85
.zone Redridge Mountains^&`'en rou^"Sj^%!H^H&a+Di^!!&^!P\obs her^%T@^0!p11.2,78.^#y*^'&Y>>R^8%`^7!y20.8,56.6,1^!iNR^8%`^-&a^6!w30.6^!>K
.fp^3!I^!nNth^2!Jflight^"PP^#i0ard^!&S>>Run^)E)Flight Path. Be exceedingly^&B4to not aggro or di^!!&any^#mf^#!,. Try ^!&L^!*<^"k?road^&Psing^(1+^7!y^q#{.h^!#WHearth^+l6^Fd{Don't wai^"6~his rp even^'9s^,c[^DdN^#bG^%)L^3b@^0*Z42.2^!_/^Eh/^":9^&GV^5:+^#;#^*z{^1e{^<gB2^*:9Westbrook Garrison Needs Help!^;ef06,65.544^'0Amith Argu^'@aVerner Osgoo^-tMVerner Osgoo^!t"^'>4^)\#Elmore's Task^;!?^`o(^*&O^U&#^&hT^)<.The Escap^#&o^")}ou^&Ofinn^!(Ygo sou^4`S^!f789.6^("4ybell^&z!^-#Sybell^0zb11^*zJThe Escap^8&o34.660,84.48^'I)Ma^7{SMa^4{(^!n'^'GC^#9*Must Die^8(;24.2,74.5^&!*^+Eh^+";^*Eh^(!{^#(j^%!g^B(Z^';q^!B7^!!J^%Bw,60.0,1^!-w^#!(^-D|^2DO^%Az^)!{^"B*^(dW^5Av^%Bw,59.918,19.41^'"VVerna^'Du^/'?a^&A{^(#i3^)s*^&BwStew^)!Q^%Bw^!gu16,30.51^)<4lma^4JOSalma^)J2^%0#^*/F^0!G^H>N^'!.1.7,49.4,15^!a'^A=`, or^!<nto Sentinel Hil^*}9^)!.327,47.520^'LN^.Ia^,Mi^-Ia^)#0^"I{^/Lj^4Ib^-!47.002,47.16^5,)^&"<Quartermaster Lewis^,"%Quartermaster Lewi^!ML^&v@8^)[&A Swift Messa^&?nphase 3-6^<(6xp 11+37^"&*^&[B3750+/8800x^*6n^)%26,52.6^!9k^*%K^)9P^*%K^*92^+!`Tho^)+|^%!0^'\%Swift Messag^'5(Tho^(!:2^*!.Continue T^*}"fly^'}! >> Fly^+}%^("\^&|~Classic,56.2^!uS
>>Choose rockets. These have very good damag^#sl^#cpuse^!Ec splitpu^!HI^'.!organ^31*Morgan^0~1^*%IShipmen^!)o^,#0#era/som^6#!7.1,57.7
.tr^!1z^!%Hrain 1h Swor^+aQ^."w74.3,47.^'3zOsric Strang^,!IOsric Strang^)!-^##q^'="^##a^*#3>>V^")'and R^)o#^5,P^/"w1.8,12.^'75Grimand^#8U^.*Timand^#8U^+*3^*s6^68T^/"w1.8,12.^'75Grimand^#8U^.*Timand^#8U^).\5^)gf^!"#pike^!5Z^!AYy^9_@^9#\63.9,8.3,^!OUEnte^"S!Deeprun Tram^%<,Take^#tmam when it arrives^#pcget^!kiwhen it arriv^'Q9^"{1sid^(@vonty^.(Anty^).-6^"'v^&azeprun Rat Roundu^#,e>>Use your flute^%Q7rats scattered a^"p)^'PV6661^%PI^'(Wnty^.(Anty^)%_6^+'vDeeprun Rat Roundu^*,eIronforge,77.0,51.0,30 >>Enter Ironfor^%-a^""*Ironforge^!z+01,47.742^!2;^&!*^)2)^&!*^0Mv^-3M^&!*,27.17,8.5^1,u^!#Iclass spell^#,U^>'JDun Morogh,53.5,34.9^%OM^'Ay^&!*^)!6Dun Morogh,60.1^!2@,5^'\~Dun Morogh,63.1,49.8^&"gRudra Amberstill^,"VRudra Amberstill^)(&^*B<^#h{^%\DHer^%-H^='IDun Morogh,62.3,50.3,14^&\}Dun Morogh,62.2^#7y^!HuRun up^"vgpar^&Asm^#Pw^%*K^!b_Vagash^%a{i^"cihis F^"1lKite hi^!`j^!}z^!n&^!GP^%!)ranch. Make sur^!*A do 51%+^#4t to him
>>^H}j^0![6,46.1^2!_78,54.^"dt^&)q314^&)d^w#n^%>w^+FB^6"Y^%Yia little^&SN^0!_8.6,54.7^(:v^"0s, buy food+wat^%V!^/!\8.7,56.^'<VSenator Mehr^"K*hall^.FYSenator Mehr^"K*hall^*F:43^)3aThe Public Servant^5!J9.084^!B[3^'!+Forem^"AAne^1H+orem^"AAne^,F<43^!(5^&N"ose Blasted Troggs^*JL^(!>7^!YG6.6,3^2*j^!jM53.3,3^2*j71.9,50.7,3^2*j72.9,53.1,3^2*j7^!YG6.6,3^2*j^!jM53.3,3^2*j71.9,50.7,3^2*j72.9,53.1,3^(wb^"%0 i^"6"cave^(+.43^+}v433^&l(^&?&xp 10+63^!D\^")?until 6350+/7600$"(&b^#)u^#%L^'S,^6%<^B/&8.9,5^+VU ^=VF$"&(7^#)u^#''^)S,^1&p^%?'--xpgate^#Dh^7(C^..u^+#Sbuy x30 level 5 drink^"u*Kazan^08TCoo^!h1^!u)Ghilm. You'll^!tw^"23to pick up 2 extra^"2.s l^8.M83.892,39.18^'0`Pilot Hammerfoot^,"UPilot Hammerfoot^)+a1^)b3The Lost Pilo^5,i79.7,36^!Cw^#"(1^*M\The Lost Pilot^'+_1^)`<A Pilot's Reven^%72^#(.Mangeclaw^03TClaw^/!680.0,36.4^)'`17^61&83.892,39.^`%i^&#8^*G%^4"U^/!<4.4,31.1,25 >>Go through^"C~unne^!n_Loch Modan
]=])
TS.Guide:Add([=[

#classic
#tbc
<< Gnome Mage
#name 1-10 Dun Morogh Mage AoE
#version 1
#group Alliance Mage
#defaultfor Dwarf/Gnome
#next 10-12 Loch Modan Mage AoE
]=], [=[
step
#era/som
#sticky
#completewith next
.goto Dun Morogh,29.927,71.201
+You have selected a guide meant for Gnomes and Dwarves. You should choose the same starter zone that you start in << Human
+Note that you have selected the AoE guide. AoE is typically a lot harder than single target mage, but a LOT faster
step
#phase 3-6
#sticky
#completewith next
.goto Dun Morogh,29.927,71.201
+You have selected a guide meant for Gnomes and Dwarves. You should choose the same starter zone that you start in << Human
+N$"+%W^!"vthe recent 100% quest xp changes, is also slow^%#>>>Delete your Hearthstone^="l.^##[Sten Stoutarm
>>Talk to |c#fSten Stoutarm|r
.accept 179 >> Accept^#!un Outfitters^"#<>>Kill Wol^!!oLoot them^!"(Mea^1"m8.7,74.8
.^%#! 179,1^"#<.xp 2 >> Grind to 2^"#<^."k30.0,71.5
>>vendor trash. Buy 15 Water. Grind extra wolves if^!!:don't^""Denough money
.collect 159,15^4".^+%V^<%1turnin^%#gTurn in^1#V^3%G^%#n233^(#cColdridge Valley Mail Delivery^&#o3114^(#cGlyphic Memorandum^4".29.^"%P^&%HBalir Frosthammer^,%2Balir Frosthammer^*#q0^(#cA New Threat^#*6^2*#Rockjaw^%#=Normal Rockjaw Troggs^((9ee^*"Y0^&"I^."u6.9,72.7,30,0^0"w5.1,72.1^5!9^=!A5.1,72.1^"!9^#";Burly^,".^,!m^5)622.601,71.433^,#MTalin Keeneye^('"^#&/^%&l^=%~^##iTalin Keeneye^'#+8^)&-The Boar Hunte^'#,23^)%N^<%~^4!Z2.2,72.5,4^3!70.5,71.4,4^3!71.1,69.0,4^3!72.8,69.6,4^3!72.2,72$"."J^%&}oars in^!2aarea^)&`83^7(Q^*&4^3%*^C&'^##g^%%Q^-#V^&/C3+86^!)q^&/5860+/1400x^1"h3.0,75^7!e4^!!&^7"J7.7,76.3^5!?3.0,75^7!e4^!!&^7"J7.7,76.3^"!?^")Ulabe^&.y^2-8076,75.71^-+}Grelin Whitebeard^*+\^!*2^L+HGrelin Whitebeard^(*g^!51^(*TTroll Cave^5&65.0,76.0^&%mNori Pridedrift^,%TNori Pridedrift^(/v336^)*2Scalding Mornbrew^')l>> Once ^"*;ed, a 5 minute timer will^":#. Relax^!:ffollow^!&O^!9C^5&6^!5T7^!4_Go up here^!:fkill^%.n^"4''re not done^&8[m by now^3.W^35F^%#N1
>>I^":&were to^">+^""Wail^#?Ntimed^">D, go^!!opick it up again^8%f,$"2%H^1";8,66.4^&%GDurnan Furcutt^.6<Durnan Furcutt^"5y^#',^%#a^%&{^8#N^!!&^#(&^%#N1^2"<8,66.4^,%/Durnan Furcutt^"5y^#',^%#a^%&{^8#N^%%F^.#i^(%g5^(%YBring Back^!'4Mug
.^#@T>> ^)@T^8)>09,66.366^&!*Marryk Nurribi^-&.Marryk Nurribi^!%k^%!_^#=:^%!L^0=,.trainer^!!Prain^"Cmclass spell^&B4Run back ou^!Aw bunker^|<p^&>d^!0U^%!L^/;V^8@u.^#@T>>V^!@S, buy 10 wa^!6=^*?_^#.*^19U3,79.2^5?02.7,79.3^5?00.9^!3J^5?02.7,79.3^5?00.9^!3J^5?02.7,79.3^5?00.9^!3J^*>k^!"hman^%1jWhelp^*>G82^.-y^")G^!'7^u1T^'(Q^!'S^%"G^0'F^71[^Q3L^#1|^)6t^(1h^?2A218^,80Stolen Journal^#%Arequires^4%-6.8,79.9^5&=9.0,79.0,15^1&:30.6,80.3
>>Ent^!Q(^%!Pcave. ^!%pGrik'nir, then loot hi^"M}^"!;'s journal^(%Q218^%%C>>^"<[a bit^"+(to^!4}^5E?5.8^I9Y18^-!bStolen Journal^@!D2^*82Senir's Observation^&+4^#<\some mobs up to^!4}^0)B3.484,71.84^-K4Mountaineer Thalos^)#5^+(_^2"/^&2aountaineer Thalos^&"F42^)Mj^7"/^1!N^!KE^'0LHands Springsprocke^-*IHands Springsprocke^)7p21^"B\^%"6upplies to Tannok^5/B4.^!Cy6,2^2'"35.7,66.0,20 ^!;!thr^!Qp^!98unne^%'U^2:!BoarMeat44
>>^"&#b^!DZto get 4^"ByMea^"Zul^%.b^#%E317^;:+Ribs
>>^"&#b^!DZto get 6^""%Ribs^+!w^"4Q2886,6^%(qg^!(g^"!/north-east to Kharanos^0#A6.4,62.9,4^3,V7.7,60.5,4^2,V43.9,55.7^!Ha5+241^!/s^'[)415/+28^!H?^#!Yoftco^1(L47.0,55.1,1^"&iDi^"@mrespawn a^"6qSpirit Healer, or run to Kharanos. Make sur^#_nsub^!b.is NOT^(DoPas^5&E46.726,53.82^'8\^!&Z^))L^,Y(enir^3*;^#&j^:'O^"!Y^@ch46.7,53^*;.^@?A46.8,52^(C(Ragnar Thunderbrew^,"ARagnar Thunderbrew^)C{8^)CkBeer Basted^'(0^5#'8.3,57.0^!&56^*&*^#'h^.!247.217,52.195^(O{nnok^8<G^"+#^4<'^%+?^&!k^4+/>>Upstair^0':47.5,52.1^G=`^.!247.4,52.5
.home >> Se^!Zo^*ez^!+(hun^#&P Distill^!F2^'EABuy as much level 5 drink as^!KWcan afford^7'N021,51.67^')QTharek Black^"kf^,#Vharek Black^!!.^(&I40^)12Tool^"-zSteelgril^#/l^/!e9.426,48.410
>>DON'T^"Lmbears en rout^':@Pilot Bellowfiz^,#WPilot Bellowfiz^)&I17^)11tocking Jetstea^5d}49.622,48.61^'2*Pilot Stonegea^-#YPilot Stonegea^)cz31^-\\Grizzled Den^4!k50.4,49^!):^#HLeldin^)%e^,H4eldin^(%e^).y^"%}^&<'^6%m^#C2^(5O^.!250.084^"%@^'BiLoslor Rudg^-&MLoslor Rudg^)&-5541^)immmo^!%iRumblesho^5GG52.0,50.1^4ZY51.5,53.9^4ZY50.1,53.9^4ZY49.9,50.9^4ZY48.0,49^6Z[48.2,46.9^4ZY43^")?^5ZZ52.0,$#O#T$#O#T$#9#T>>Ge^">>item^%.6^-1;^-B8^+B8^5tm^-2b^<1v^&YG^!1I^&7E^.1<^524^'0&^)M=Evershin^#dk^!CJ^%JHthe In^0b4^!!K52.1^4Cs^(5y^T50>>Y^#4cbuy a Skinning Knife outside^!>=inn^%}Mwant, it's bet^"K\an a staff until^!4eget a +stats weapo^5/Z42.5,54.8^5(=2^"#;2^5(=1^"(h^5um42.5,54.8^5(=2^"#;2^5(=1^"(h^5um42.5,54.8^5(=2^"#;2^5(=1^"(h^5um42.5,54.8^5(=2^"#;2^5(=1^"(h^#um>> Go in^#%!^(QBWendigos. Loo^!'n^"P~their Mane^)Wj31^&tU>>Loo^"'ncrat^1Dm4.1,56.9^('95541^&G~^#9kearFu^0f#40.6,62.6^4Z940.682,65.13^'99He^!Eq^(8<^,P|e^!Eq^'8<^(,9^%8U^&dn^08D^(*.^"d+^#J=pai^(z%^!,,^&D`7^+WM^'T}^'>.^-!S35.2,56.4,5^3Oa6.0^%04^2L%4.6,51.7^'?|undra MacGrann^-?`undra MacGrann^*;v^*t@undra MacGrann's^%V,St^7Fi3^!Kf^!_}^'*-^"d+.^!/{^"[k20^+/m^2fJ^'10^1!M2,4^/_jRejold Barley^%K_^&2/^*_6^'10^&L;ejold Barley^!L%^'"09^)>J Favor^!&#^'10^'"0^)ntThe Perfec^!A|u^8jQ186,45.53^'A"Marleth Barley^0L%Marleth Barley^-K_1^)E)Bi^!.`Riva^%G}^%}6ibs^(b`^'10^/!M1.5,38.9,6^3b18.3,39.9,6^3b18.7,43^!Y\^2!65.8^!P0^5!95.8^!P0^4!9^!p351.8^4!9^b!f8.7,43^!Y\^2!65.8^!P0^5!95.8^!P0^4!9^!p351.8^"!9^%[DBears,^!EWs^!+ULeopards. Go from^#ZN>west->south^*.s9^,9*9,2^*.s9,3^%+0Finish off getting^!.S^'Q,^(.q84^%-{^3#o9,45.725^J&z^!,&^'w~^2+t^?,I^*h5Retur^!`"^'=h^"!visQuestTurnedIn 384^"1b+43^!VJ^"1B^":b4360+/45^'a-^!1a+3735 ^%1D^":b3735+/45^'a-.hs >>^#TY^*ba^=U1^%<4 Rhapsody Malt^!#V^#TG Ale^"#DBel^*?T84^""i^#c0686^6!z47.6^!ZV,1^5<_71,52.69^"=6down^"U}^#m8t^#!JJarven,^!#Vgive^!m-^!mV^"TF Ale
>>Wai^"dC^!z;arrel mouseover to become "unguarded"^#"3handin^((>^*SZ^+0#^'0:^)Pv^''7^#0O$"&c+^%(<^"av^&yK^2ag>>Sell^!!Lrecipe whe^!\Y^!cf ^"4Y^'&;^!2y^&7j8^7#.^H\s>>^*f& ^!\j Polymorp^6c,^5BY^"4A3^,4:^"#Z^#AGkeepe^%7|^0C1^ge7^&y[^)`;^!fVmane Hol^6cE^g_a^&(J^!\i^)z8^@\V^+Ki^Wa&^%&M^+j~^6-t#era/som
>>In^&H-buildin^0}W4^!239^*'8zzle Spry^4u)Razzle Spry^0ta4^*<.Oper^!j` Recombobul^!j`^5"*3.1,45.0,2^3nb2^"!@4,2^!>ORun^!)che ram^!)aShimmerwee^6'e^!U05.3^5F`1.5,43^6Fb39.7,40.0^5F`2.1,34.3^"F`>>Clear^"D6in this area. Be careful^%N,nee^!+Jclea^"/9middle camp. ^%NZpu^#,(^!D5in^!#Chut^"7Uline of sight (LoS)^"HDbeh^!+Lhe huts^%N,need 2 mor^"D7. I^"N*get unlucky,^%t#the other area^%Gvboxes on^!#Cground^*6e5^'G~^'*A Old Ic^"(6^#.hl^%Gqmeat^1vP8^#\p^*!~2^7;n^cI#^&,Q^!(|^&,C^UH"4^"F2^2/i20^""v^?Fy^"D/^/!3^W;P^!'j^),C^+D7^?:K4^*jm^#'N$"0D0^&#<^*QL^49}^&0[^'HM^4%-27.2,43.0^4V@24.8,39.3^4V@25.6,43^6W+24.3,44.0^4V@25^"%z^&U~^!CmLeper Gnome^.UPG^!tDand Cog^)B/412^*Bl4^('vxp ^!A#^&7T9^4".24.5,50.8,^!>{En^"[w^"Uh^4".22.1,50.3^4V@21.3,52^%cK>>^!CmHeadhunters i^'0Mcave^((&287^&T;hardcore
>>C^"1Sly g^!#/down^%\iis nook^%0k^"!<^."!3^"VI^)#P28^&h1#softcor^0N423.4^"j{^!*-^%f/^#3g^'"M#softcore
>>Jump^!B(,^!/mdie afte^0Z|23^"VI^)#P28^&h1#softcore
.deathskip >> Die^#Wnspawn a^".ESpirit Heal^%;5#hardcor^1[c^):w,15^!6~^#DDif its up,^"/Mwise g^!#/^%f,^=D:^*:w^?:L^#'v^#:"^%'g^,?j^6@c^&@%9^)E|The Report^%UT^%-=$"!<-^%}E^+2V^M:n6^!pM2.6^4_<6^!:99.8^'/cudra Amberst^/}pRudra Amberst^#}L^&F(^!DG^#/5Protec^&N3Her^#9D^&1/^%%1with^!Ce^/"!62.3^")(14^1(}6^!e69^!HK >>^&9eis part of^#6nuntai^#%<^#.LVagash^#0thi^"0ihis Fang^!.Mt^#MH^";D^!L` ^!U|^%!+ranch. ^+HDdo 51%+ damage to him
>>^(=Has^"!5quest^"pEe difficul^3"&6,46.^+Uf^7Tg^f#_^&3g^*J?^6"Z^%Paa little^8e~68.6,54.7^(7Z^#7Wtrash^"c"^!f*food/water if^!;u^6?=68.7,5^!c8^''dator Meh^!:qnehallo^-:(^(!,^!:qnehallo^)dk43^);(^!;bublic Servan^#:k^B)-8.9,55.9^)=N^)"),^+lN^.!N9.084,56.3^(m}Forema^!znnebro^-:(Forema^!znnebro^)dk43^*i{hose Bl^"P!Troggs!^4!V70.6,56^6DJ70.8,53^6Dn71^"}v7^4D(72.9,53.1^4D(70.6,56^6DJ70.8,53^6Dn^L"J^#-q^"#Q^+9=^'<@32^*dh43^&vn^.!2^l%l^%1o^"#p^'Av^6#a$"+&{^v(H^%1o^"'C^*Av^0'1^.!267.1,5^"J;^1!570.7,58.2^4!871.0^!K}^#!8xp ^"bG^&B,10^%<Ot^!%@^7#>^:/N, b^<[_Kazan^0\{Cooking^"[BGhilm^!O"'ll^#OAhis to pi^">12 extra^"2Ds lat^6[183^"DK^-Y7Hammerfo^.{v^"V9Hammerfo^"{Q^&GE^)s{The Los^#V[^+0+^7/o79.7,36.2^(7|^*huThe Los^#V[^(GG^)YzA^"VZ's Reveng^#C{^#-LMangeclaw^09gClaw^0#o^!W96.4^*HE^&E~^2#n92,39.18^'74^P#G^&!p^*@*^-!1^#C{^'D2through^"'+unnel^!8qcam^"k9^2"26^"-}^3<{8^!:q3.5^4Z-86.278,48.812^-L5^#:&^"f5^0Ky^#M8^%!b^+M*^&LO^#:&^"f5^0MI^);l^!K'^!A/adrell
]=])
TS.Guide:Add([=[

#classic
#tbc
<< Alliance Mage
#name 10-12 Loch Modan Mage AoE
#version 1
#group Alliance Mage
#defaultfor Human Mage/Gnome Mage
#next 12-18 Darkshore Mage AoE
]=], [=[
step
#era/som
#completewith next
+As you quest through Loch Modan, save ALL of the Chunks of Boar Meat you get and DO NOT vendor it. You'll need it for later
step << Gnome
.goto Loch Modan,22.071,73.127
.target Mountaineer Cobbleflint
>>Talk to |c#fMountaineer Cobbleflint|r
.accept 224 >> Accept In Defense of the King's Lands
step << Gnome
.goto Loch Modan,23.233,73.675
>>Go into the bunker from behind
.target Captain Rugelfuss
>>Talk to |c#fCaptain Rugelfuss|r
.accept 267 >> Accept The Trogg Threat
step <<^6##9.9,68.2,45 >> Run ^#"N^!!5s Entrance^%!)^5##30.0,72.4,50,0^/"{34.7,71.6,50,0^/"{30.9,81.1,50,0^/"{30.0,72.4,50,0^/"{34.7,71.6,50,0^/"{30.9,81.1,50,0
>>Kill Stonesplinter^"!6s. Loot them^!&2their Teeth
>>Be careful as this^#'Fcan be difficult. Run if^!&cmisspull 2 mobs at once
.^%'c 224,1
.^%'c 224,2
.^%'c 267,1^%!)$"5%}turnin^%+6Turn i$"t+&turnin^%)%Turn in^7(sHuman^0"34.1,18.2
.^#-(>>V^"-'and repai^',aHuman^0"34.764,18.397^8!KStormpike|r
.turnin 353 >> Turn in Stormpike's Delivery^2!oStormpike^&)-30^))!Filthy Paw^'*eHuman
#sticky^1.>^%+Ppiders in^!&szone^!+*Spider Ichor
.collect 3174,3^%+QBears in^!&szone^!+*Be^#3J
.collect 3173,3^%+QBoars in^!&szone^!+*^!3LIntestines
.collect 3172,3^=#`35.1,47.8,130 >>Grind^"*.en route^!+*cooking^#*`^'2l
>>Run up to Thelsamar. do^!34se^!3Dr hearth^9-p4.828,49.283^&"4Vidra Hearthstove^,#/Vidra Hearthstov^!"g^#!o418^+/(lsamar Blood Sausage^5!L.abandon 1338^!!ebando^+"JOrder. This is to unlock^3).'s Task^"#{^2#8,48.6^(+"Buy 1-2 6 slot bags to fill^"#Nbag slot^"!b^2%o5,48.4^(+" Buy food/water (try to have 40 level 5 drink, 20 level 5 food)^"#{^/#82.6,49.9,80.^31|7.2,46.1,80.^31|6.7,41.6
>>Find Kadrell. He patrols along^"40^&!zroa^',\^))-Kadrell^8*1Kadrell^*"76^(")Rat Catching^&"51339^(")^?'`^3.;^&"T1^=-~^6(w^,-K,418^#5I^4.<^&"T1^;-<^6(w^,,o,418^#5I^4.<^&"T1^;,`^6(w^,,.,418^@5I^J1(^53D^Z0:^%(;^%5\^:(,^C5=^&.E^"(2^..5^H4}^"!z#label^)#o^/*G3.71,17.20^*1Zsome^"1L^02M,^'3*^!"1^)3g^&1G^-.ilabel^)#o^/*G9.3,27.0^*1Zsome^"1L^02M,^'3*^!"1^)3g^&1G^9%/Gear
>> ^!#aTunnel Rat^4=@Ear^!#+^#;b416^%++^32A1^&FBGo^%F5e^#F%^%?jcave whilst killing ra^%2I^##G^!!b^32A19.9,12^40D4,20.7,12^20D5.3^!A-,12^20D5.9,22.1,12^40D3^!(Z,12^20D5.7,24.3,12^4D@9,24.9,12^20D5.7,24.3,12^40D3^!(Z,12^20D5.9,22.1,12^20D5.3^!A-,12^40D4,20.7,12^20D^+&E>>C^#/t^!'.rate^"S*find^%0Dcave. ^(Hmbecause^"H`is^'HJ at^#7911^0Hpe Geomancers cast Flame Ward (Fire Immunity) after a few second^)(#30^%GF^0!49.4^!!c58^L(Q>> T^"7Zkill^!'/Vermin instead of Kobolds/Geomance^5(%^<0v2$"9322$"71p^'"<^i7W^.1M2^2LI3,17.9,60 ^"C|bac^!5I^'K|, grinding^,01^B6_^#6?^,6/^35s^!5W^MI8^"3Q^%4t^)3D^Q5(^(E#^f4I^'1W^+!E^"-uMeat9^05s6.9,10.7,4^7Y*10.6,4^2CN28.6,15.4,4^5Y*5,26.6,4^3CN3.4,30.3,4^3CN9.4,33.3,4^2CN26.9,10.7,4^7Y*10.6,4^2CN28.6,15.4,4^5Y*5,26.6,4^3CN3.4,30.3,4^3CN9.4,33.3,4^2CN26.9,10.7^*)?^-,6^1L'^2(P^"!?^!6:^0!531.9,16.4,4^2CN28.0,2^7%C33.8,40.5^4!836.2^"%J^3!739.0,32.1^4!8^=!A28.0,2^7%C33.8,40.5^4!836.2^"%J^3!739.0,32.1^4!8^&!A^,0b^-"A^2Se^)!z^.!238.0^"7I^3!737.1,39.8^4!829.8^"6@^3!727.7,25^7"u8.6,2^!Oz^3"E$"K"O^!Oz^3"E^%"O^*3y^.#;^6Y>^*(nhidewindow
#requires^#.2^1(gRat^&MG#requires^7(P$#1Oz^#6A^#T|^%62^*Tl^"#~^?#Y^k_F^#6A^#\L^(g-^7\;^'vu^/"\4.76^!ZH^)7w^!Y:^"Z0s unti^(Y{co^"!5rs are full. Also buy 1 Flin^"H`Tinder,^!7d2 Simple Wood^'%[4470^"k%^"%V4471^&*/xp 12 >> ^"I2to 12^-KS^/cV^'#Z^)#h^."\64.82,66.0^*YFCheck Aldren^!%la Wise Man's Belt.^!%'it^%q`can afford^!|ESave^9|5^E!u5.94,65^!%5^#&uProspector Ironband^,&ZProspector Ironband^)wS98 >>^#;'Excavation Progress Repor^-w*#softcor^0U+68.12,62.98
.deathskip >> Die^#=\spaw^#>_^)%~^-";hardcore
^#vT^%>[^(f&^!n:side^#>Sild^2!b37.16,46.89,2^5*"02^!ft1^&&wBrock^#sjeeker^,&Z^.!A^(%h6387^'%WHonor Student^-tZJern Hornhelm^)t7^!%Z^%,#^8%L^%!IJern Hornhelm^(Yp1^'%W^"%8 to^!%qforg^-}5^'%">>$"E"I^.!A^(%h6387^'%WHonor Student^-tZJern Hornhelm^)t7^!%Z^%,#^8%L^%!IJern Hornhelm^(Yp^@&%^E-%33.94,50.96
.fp^(1w>> Ge^"T(^'1vflight path^,":Thorgrum Borrelson^(!{^#"W^%!h^+"H^(d/^#!@Thorgrum Borrelson^("c9^)&%^!%<^(%m^(d/fly^'%l >> Fl^!O~^/%k^)t/^&%k,27.15,8.57
.tr^!0\^!2&rain^"0lclass spell^'aIskip^1/)+^!Zeward^!%9staircase^#{|^!%9paladin tr^%0\^"T(^!)[^#ZNroom^!/>about halfway up, then move^!"Iself^&bVdg^&bF^!!b^%6iit looks like you're floating. Logout, the^&0+
>>Logout^!"/^%PGfront of^F#712.24,89.17,120 >> Exit^6+b^-"{74.65,11.74^72"^3Na1^(%k^1'g^02>^1~-2^'#zPowder^%#:^!2'^++T^!b[^#/O^!!kThe Great F^!"n then take a r^!&Iand g^9+7^'%)49.59,28.96,3^'0Y^'%)51.52,26.32^,#oGolnir Boulderto^)#I^#*{^&#7^-*j^&"yGolnir Boulderto^'"Y638^(7HGry^!Z/urde^"SM^7%939.55,57.49^&"ySenator Bar^!#2dston^->HSenator Bar^!#2dston^)#I2^!*y^(=p^##0^-m<^"!'^'%)55.50,47^/#sGry^!Z/urde^,+z^)._Gry^!Z/urde^'TFGry^!Z/urde^*+(^("KReturn to^"0/^"*M^*2a^#00^5;o^!(p$"W7(^'&o2^**0^,!4^24)^C5!^")C^%!~^>)6.hs >>^#D) to Kharano^3#"Dun Morogh,47.50,52.08^F/N^(;U^0.y^""nDun Morogh,5^!fH42.85,15^!+GTravel^%2.^!22spo^"Bl^(!g^1!E5^!!/^)O|^(!?60.4,44^+Uc^(!?61.1,44^+Uc^(!?61.2,42^+PA^(!?60^"VM^*Pd^+!?0^!+6^)O|^(!?60.3,38^+O~^(!?61.7,38^+_K^(!?6^!pk1^+O~^(!?65.8,12^+VH^(!?65.6,10^+Q*^(!?66.5,10.0^)O|^(!?66.9,8^+VHWetlands^"Vo67.2,5^'&gWetlands,17.7,67^+_K^'!?6.8,6^,W@^'!?5.1,64^+"3^'!?2.1^"%-^!!,>>Open^"u(link^!4.follow it on another screen.
>>D^"'sDeathless^("& ->^&!@^":s>>Avoi^":7Crocodiles when crossi^#SLsea^#!(^'!?2.1^"%-8^,(#Menethil Harbo^#k*^-HW^("%^!d!37.5,^"(%Ru^!+?her^&}q^+HU^("%^!_(33.1,15^#l:up^!'qm^#Qf north^%UM^+HU^("%32.4,29.1,15 >>Follow it u^!8-her^&}q^+HU^("%33.0,27.2,15^1)(33.0,25.2,15^0'?^!*73.4,6^!'@^)N(Keep running stra^!:,^!"4, drop down^!&idi^%:<^#Mn^-!B^6.P^)%87,46.7^"s7 Swim to sho^%!D.money <0^!/0^,%=0.4,56.0,15^0'?0.1,5^!i75^0'?0.6,57.2,15^&'?1437^!i460,56.721^)QmI^"Q1have 8s,^#Qbfor Bronze Tub^!=}m Neal Allen^!&ib^&Q8it'^!{L^%!D.money <0^!Qp^+%=8.1,56.3^/QmDewi^"YHHeal Potions,^!!w^!&Ito 1^#4Y^,!J9.5,59.7^!JG^,*f^)J9^,*f^*J#^+_&^3{zDark^!%<1
+Wait^!(=^!"?^!9%oat. M^"@)Campfir^#"0^!4k^!4`boo^",`start cook^%+@chunks of boar meat^!"Ssaved^""/earlier. You need at least 10 skill now^"[T50^"Wb (so cook all of it)^-!K4.7,57.3^,_'^#d/Dark^!%<1
.^!{?Dark^!%< >>Get on^%y{oat^"+Kit comes. Tak^!Wjto Dark^!%<.^#"V've finished^&%)food,^&%/njuring as much level 5 w^!"|as possibl^'.0m
#phase 3-6$"!"8S^#%-njuring as much level 5 w^!"|as possible
]=])
