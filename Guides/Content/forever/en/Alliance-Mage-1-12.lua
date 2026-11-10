-- Tempo Suite · guía de subida de nivel. Licencia: Guides/Content/LICENSE.txt
local _, TS = ...
if TS.Guide.lang == "es" then return end
local faction = UnitFactionGroup("player")
if faction == "Horde" then return end
TS.Guide:Add([=[

#forever
#disabledungeons
<< Human Mage
#name 1-10 Elwynn Forest Mage AoE
#version 1
#group Alliance Mage
#defaultfor none Human
#next 10-12 Loch Modan Mage AoE
]=], [=[
step
#sticky
#completewith next
.goto 1429/0,-136.52,-8933.53
+You have selected a guide meant for Humans. You should choose the same starter zone that you start in << Gnome
+Note that you have selected the AoE guide. AoE is typically a lot harder than single target mage, but a LOT faster
step
>>Delete your Hearthstone
.goto 1429/0,-136.52,-8933.53
.target Deputy Willem
>>Talk to |c#fDeputy Willem|r
.accept 783 >> Accept A Threat Within
step
.goto 1429/0,-162.62,-8902.59
>>Talk to |c#fMarshal McBride|r
.turnin^%"3Turn in^."%^%"s^,!:^'";^("/Kobold Camp Cleanup^2!p^l#&5261^("/Eagan Peltskinn^%#Y^+!j68.11,-8874.67
.vendor >>Kill wolves until^'%k50c worth of vendor trash. Vendor, then buy x10 water from Brother Danil.
.collect 159,10^#!pxp 2 >> Grind to 2^3!p1.82,-8870.05^,!IEagan Peltskinner^'!+ 5261 >> Turn in Eagan Pel^&%E^%&B^&!*^&%E^%%i3^))&W^"#eAcross The Bord^4%?4.64,-8881.62,40,0^5%809.87,40,0^-",16.70,-8800.61,40,0^-%84.64,-8881.62,40,0^5%809.87,40,0^-",16.70,-8800.61,40,0
^##mYoung W^"#ein^!+Karea^!,dMeat
.^%-[ 33,1^2"109.76,-8756.63,40,0^-",89.59,-8777.46,40,0^-",09.76,-8756.63,40,0^-",89.59,-8777.46,40,0^-",09.7^P!k^##O^#,tVermi^!(%^%#8^(#'7^4"v^,(m^7'i^G(\^"'C^%((^I'6^&#h900.14^(*l^)*5^,)~more^6)n^n.Z^)(,^1,t^=-D15^('AInvestigate Echo Ridg^'!M3104^(!AGlyphic Let^&6>.xp ^!%W^&/+3^3%13.23^!'N9.78^1'l81.99,-8684.88^2'l51.41,-8726.54^3*w3.23^!'N9.78^1'l81.99,-8684.88^2'l51.41,-8726.54^1'EWorkers^(&|15^4&n20.17,-8897.82^!/53+1110 >>^&/+1110+/1400xp on^"6-way bac^!"Ptow^34T20.17,-8897.82^4#i^m#!^"(Z^%)=^5(K^<(}2^)7cSkirmish at^)(@^#<OGo upstairs^-!l75^#0u^"1Y15^0."2.65,-8865.42,15^0."8^"&%851.58^&)!Khelden Bremen^,!JKhelden Bremen^(!,^%(,^%)=^,'z.trainer^!)Arai^#"kclass spells$"&8o18^(((^#*Dhood of Thieves^1!q328.42,-9147.80,6^/+J397.84,-903^!1.6^/+J363.13^!(Q9.39,6^/+J^.!2^/+J397.84,-903^!1.6^/+J363.13^!(Q9.39,6^(+'Defias Thugs. Loot them^!6=Bandana^**j8^4*Z^,"a^<"8^%(&^!!l^%#V^4!`^3"N^%!v6^)!kounty on Garrick Padfoot^'.390^)9OMilly Os^!<K^Y)N, repai^27@^@'>^&!N673.31^1&@213.88,-8564.52^1&@^&!N673.31^1&@213.88,-8564.52^1&@^&!N673.31^1&@213.88,-8564.52^1&@^&!N673.31^1&@213.88,-8564.52^*%zLaborer^&<Emine^(%C21^&%6xp ^!-u^&/}5^"!f#era/som^,!a224.3^!,946.90^-.C^)!s^)*g^#"&^%#;^+!t^&-L^*!s^()1^):#^!!/'s Harvest^#"Qsom
#phase 3-6^<"C^3!7^e"#^+"P>>^%+_ Buckets of Grap^'BHfield^-'z56.19,-9082.99^)B1904^3+8460.31,-9055.21^%#>^%)Aand loot his Head^(#!6^*"p+117^("d^15g1175+/2800x^-'{^-"4^w"P^*6k^-'v^>(G5 >>^%@/rape Manif^&'i^u6!^#!+^!/k^&0M^6/\^l:}^"9>^%&A^491^=9b5^)(&Report to Goldshir^#8y^(&&^(8n^"*;ain ^!8icas^.U=86.1^%:c45^27{^&Dy95.51^37{1^"Oy902.1^'&d^%H[Neals^,%0^%H[Neals^+(95 >>^&<p^>'847.28,-9043.64^&#:Falkhaan Isenstrid^.JYFalkhaan Isenstrid^"J7^&?O5^);(Rest^!*KRelaxatio^#Aj#softcore^Fb&164.44,-9339.91,200 >> Die^!*Krespawn a^",!Spirit Healer, or run^0"a^*!188.08,-9464.89^(4_^*U\^84D74.02,-9465.52^4%0Dugha^)=)^")s^%'%^1)e^-*7^"!2^';~^![Z^#%HThe Fargodeep Min^1"V46.43^!!S0.26^"(5>>O^&BCose left as^!\sgo^%1dInn^+!i33.14^!!S0.7^'PsWilliam Pestle^,!IWilliam Pestl^!*l^%;|^!#;^-aAndl^2@a16.20^!!S2.6^'PsInnkeeper Farley^,!IInnkeeper Farley^(!,^%%P^%'%^1%A.home >> Se^!e|^*dQ^1"exp^"+~^&5y6^0!n18.66,-9476.47,12^-.,36^#(O71.84^*HNGo U^#/3.^HHB74^##<97.3^'92Remy "Two Times"^,"sRemy "Two Times"^(#}4^)g@Gold Dust Exchan^%J|^3*tBoarMeat1
>>S^!l3killing some boar^"&,see^"Choa^'\I^"cl769,4^0!4338.47,-9889.69^&#0"Auntie" Bernice Stone^"7S^+"q"Auntie" Bernice Stone^!7S^(#}8^)ShLost Necklac^,.v332^"&U894.99--c:Elwynn Forest,34.660,84.482^(-d^7"dMa^4"6^)1WPrincess Must Die!^9%S^%*k>> Get^"#z^#*k^"\jnearby^#*t^)Ik60^%<4^&%Llabel^&*l^00|>> Get^"#z^'%h^!\inearby^#*t^)Ik4^&aE#label^!%d
^%UEmobs east through^!,0outside of^(BL^*!_8.38,-9923.6^-78B^!9gMaclur^)6v^"!}^%)K^,!n^%3u^!9gMaclur^'6*8^)G~Pi^##filly^#%Sl^!#M^'+,^1-m10013.4^'06Maybell^&!U^-'Yybell^)"9^%T-0^)!B^"jmLover^1,{63.78,-10008^+L_^%pHbuy as much milk^%23ca^&7.^66w^#BW^\*h499.72,-9930.05^/(629.840,85.997^,"MTommy Jo^-)-^%Ne0^*=|^"jmLov^!_%^#!dTommy Jo^*)Y^&T.1^*YDpeak ^!%@Gramma^12s07.40,-9918.55
>>Finish off getting^"I|^)#q^#*e8^'H,^904^J/K^%).^*"<^+(7^A/t^&(L^)AqB^#G[^((/^+'n22.5^!.A80.48--c:1429,34.945,83.85^-v'^"!;^4"U^"!T^&BW^.!E^%"!^"!;^2!l0^)1kNot^!4e^#74^2+k^"*p^u,NGold^#0m^[1V$";0h^*@@^+%\^</+^-80too^%PW^!Gcinto^40<129.7^!%544.4^)OW62^%!8^%N}oldtooth^"&G^"&*'s^45&^%Ae744.96--??^)'k^'t`xp 7+16^!B`^"0funtil 1600+/45^!Mn^"!5hidewindow
#requires^,"#^)4?^'#v^'!9^&'s$"4<K^%%l^*vo^/#v^!!f^!'b^!&|^%Tu^(E|^!!t269^-!k269^'!U^9?.^>?3^?>P^#%l^">'^&K;^/=u^6>m^&>/^)C0A Fishy Per^2wf^6GY$""G=^""q^%#S^+"d^<L_3^)AwFur^!SFConcerns^&!*^"L<^%#S^0L/^%"{7^)9kThe Jasperlode^5L!^bNF^,Jq^=JG^#!(^"I}^.~V^"(q^4Jb^&J(^*5Yhipmen^!LnStormwind^&!*^#0:^%#S^-0,^'5e^!L;C^"7king Kel^#);.xp ^!@6^&GI8^#!nmoney <0.125^,Lo8.25^1%bBuy a 6 slot bag^"49Brog$"LM9^-OC^&%TBuy level 5 Water up to 4^#+G^%,%Murlocs toward^!1B^!3\^&eG^&sqKelp Frond.^!Iw^",Ho^"Q'island if^">"till nee^",N^-[/1^!ta-9404.7^3l'48.59,-9434.80,5^/l#4^#?6939^!#~5^/l#422^!o!9481.10,5^0tY31.8^!"/85.73^#!6^'zZ1^(6i^!7G^&7@,^!#`keep follow^%@Vmiddle path^,!1609.56,-9189.46^1"H560.97,-9101.50^(5p7^3@8-1032.06,-9610.2^-z)Guard Thoma^*b5^*H"^0-(^#<Suard Thomas^'->^)7hF^!(:he^"GsGuards^'dz^)Z3Protec^"_!Frontie^#+4^3DHProwlers^%6aProwlers^%D[do ^"b?quest^):#5^&6i^4P@ears^%6a^!!.^4!u. ^!!&any^%It^+![2^1%u987^!y_9335.28^'%/^*/&^:#44^)3+Discover Rolf's Fat^11p-1289.2^"4B9.8^'YISupervisor Raelen^,%LSupervisor Raele^!3y^%"{54^)3+A Bundl^!?8Troubl^11p-1355.7^!'o69.5^)Jz^81?^4!Du^%AFKeep an ey^!?@^!*Ethe bu^"A2of logs^%dwbas^&?8tree^!!\^"IV13872,^#.*^%Sj^#"*^-%f34^"yO224.18,^"6/Go^)0\guard's corps^4%m34^"yO224.18
>>^"'S^!0&surround^%,ycorpse. Pull^!!B2^"0'in front^%!Ehuts, move away^!-,sheep one whils^'_c^!E9ther, then^"0,the sheepe^!EM. ^&zicarcas^&0"ground
>> Be careful as this^"'\ can be difficult^'9k^**y^2&%^&83^)5I^'hV^#*G^!!&^-/T30.1^!&u83.88,4^/,@1369.67,-9314.45,4^/,@^i!m^Y!m^%edrunning^!D*, f^'SL^((c^B(32^,!0^o+O^%ni^#*P^'?T^4*@^#'y^&/".xp 9^*:)9^+(!^!-|^+!/1222^"S`531.76^'+?ara Timberlai^.+&ara Timberlai^)*a83^*"Ad Linen Good^4)!26.71,-9689.41^2&w230.84^!2q6.89^3&w10^"&\717.1^3&y126.71,-9689.41^2&w230.84^!2q6.89^3&w10^"&\717.1^#&y^#3pthe last^"+~for^35O^,4E^?36^T7I^"5_^&Wn^15M^%#H^")>^/uT^%6=^:6J^!"\^%2!eliver^#)('^#!o^&!\Deputy R^!D!^.K1Haggard^6K1^#!ZFarmer Furlbrow^&!\Farmer Saldea^-(SFarmer Salde^"K[^&[p^)!;^(|Cryan Stoutmant^&)s^4;+^"mT^44mWestfall Deed^"Dwthe Defias (lucky drop)^(+o972,1,184^'FF^*_}Furlbrow's Deed^28}11.52,-9735.70^1>0828^"+2733.39^1>0831.69,-9823.65^1>0921.9^!UY12.08^1>0$"S"W$"D"W^%2Bcirc^&74farm,^&78^##d^%H9^#73^"H-Bandana^)@A83,1
.isOnQ^!6*83^,/s^#%=^+!/873.34,-9772.73^'@k^"%=. Use a Lesse^!}Hl Potio^!7om before if^!GNed^#6fher^&:[Collar
>>Y^"l2 also jump^"_uand forth betwee^"<Hfence^&<Kedg^&@0farm to^"<v^&{Qand^!!>^!>}^*#'8^'F-oftcore^9q~^.8d^#O4552.85,120 >>Die^!#Drespawn^%@;Spirit^!!jer^#MV're low health,^"=&wise jus^!86^"_uand handi^#s'^.5,3.9^"4t4.33^Y4i^%`N^!4"^'.s^+3p.is^!"lC^'#"^+)h33^!0+741.68,-9644.29
.zone Redridge Mountains^&_Ten rou^"ZG^%!B^H&U+Di^!ZF^!PQobs her^'T7^#!c813^"Oh710.17^-&U>>R^8%S^,!l2022.3^!>D94.52,1^!h|R^8%S^-&U^+!k2235.11^!SV5.06
.fp^3!C^!mvth^2!Dflight^"PG^#hZard^!&I>>Run^)E#Flight Path. Be exceedingly^&B.to not aggro or di^!ZFany^#m.^!!&te. Try ^!&C^!*3^"jlroad^&Piing^(1!^,!l2235.11^q#v.h^!#SHearth^+k[^@dODon't wai^"6ihis rp even^'9_^,c9^Dd.^#b'^%)7^3a}^)*D70^"~\462.58^Egb^":&^&GE^59t^#:l^*zQ^1eM^<fv2^*:&Westbrook Garrison Needs Help!^1e:7.87,-9456^!dp^%0!mith Argu^'@BVerner Osgoo^-slVerner Osgoo^!s>^'=u^)[gElmore's Task^uni^,&O^U&!^&h+^);nThe Escap^#&g^")oou^&OJinn^!(Kgo sou^-`7^#ew10013.45^("4ybell^&y9^-#Sybell^0y{11^*yeThe Escap^3&g2.4^!6l94.99--c:Elwynn Forest,34.660,84.482^("i^7ztMa^4zE^!mZ^'G*^#8lMust Die^1(=695^"{=663.9^'"j^+EK^+"L^*EK^("/^#(l^%!z^B(\^';U^!A{^%./6/0,916^"I)852.67^6Dj^2D6^%A_^)"/^"Al^(d@^7AZ36/0,919.5^!IK53.04^*'ba^'DY^/'Ga^&A`^(#{3^)qT^&B[Stew^,4a6/0,1042^!3s10112.11^(;vlma^4J8Salma^)Iw^%0(^*/J^0!=^J>7^!"F1207.17,-105^!#e,15^!`o^A=D, or^!<Sto Sentinel Hil^,|`^!"F1045^!CO10508.80^'U_^/IG^,MN^-IF^)#&^"Ib^/LO^4IG^&!*6/0,1021.6^!Mf500.61^4,4^&"2Quartermaster Lewis^,!wQuartermast^%!C^((K618^)bcA Swift Messa^&?Kphase 3-6^>'~xp 11+37^"%h^&Z}3750+/8800x^,6e^#"-35^!*b10627^!Anfp^+%/^)9A^*%.^*9"^+!:Tho^)+i618^*SJA Swift Messag^'4~Tho^'(J628^)bcContinue T^*|Kfly^'|J >> Fly^+|M^*":53/0,625.49,-8857.89
>>Choose rockets. These have very good damag^#sF^#cMuse^!E= splitpu^!H'^'-korgan^311^*!=^*%:^)%+Shipmen^!)Z^,"n#era/som^,"`1^!OD-8796.05
.tr^!1u^!%+rain 1h Swor^-a?^!"T382^!fP8701.9^'GtOsric Strang^,!0Osric Strang^)%:^##P^'='^##@^*"q>>V^"(mand R^)no^7,F^""T84.64,-8387.3^'-eGrimand^#8d^,!0Grimand^#8d^+)}^*s#^88c^""T84.64,-8387.3^'-eGrimand^#8d^,!0Grimand^#8d^).S5^)g[^!%,pike^!5[^!Ajy^9_4^/#S521.98,-8353.25,^!OGEnte^"QqDeeprun Tram^%<ITake^#tfam when it arrives^#pWget^!kWwhen it arriv^'Q-^"{(sid^(A)onty^.(1nty^)-~6^"'e^&aleprun Rat Roundu^#,T>>Use your flute^%Q+rats scattered a^"o}^'PI6661^%P=^'(Fnty^.(1nty^)%T6^+'eDeeprun Rat Roundu^,,T55^"Oa^#Ie4838.32,30 >>Enter Ironfor^%-Q^&"&5^"kj5^"nG4821.1^"2%^&!:^)1m^&!:^0Mv^/3>^"!`928^!nF4614.46^0,d^!#Iclass spell^#,E^AV~6^"_'2^!}25022.97^%OI^'B6^4!:26^"kj57^!k:5604.12,5^*\m6^"!\05.59,-5512.18^&"gRudra Amberstill^,"VRudra Amberstill^)("^*BW^#hj^%\5Her^%-5^@V}6^"U!66.19,-5528.60,14^)\l6^"U!61.27,-5499.05,^"I#Run up^"}Qpar^&H+m^#Q"^%*O^!bPVagash^%ani^"c\his F^"1eKite hi^!`_^!}p^!mw^!Gs^%H*ranch. Make sur^!*E do 51%+^#4d to him
>>^H}b^,!E80^!WE5390.7^/!H89.83,-5669.78^!#g^&)v314^&)h^|#b^%>w^+Fe^6"G^%Yaa little^&SS^-!G576^!DC5673.07^(:j^"0k, buy food+wat^%V!^-!j81^!8e5715^)O7Senator Mehr^"K3hall^.FaSenator Mehr^"K3hall^*F@43^)3fThe Public Servant^"!'^,!j600.30,-5726.59^'BGForem^"A<ne^1H1orem^"A<ne^,FB43^!'~^&NEose Blasted Troggs^-JV^"!a674^"%H735.45,3^0*b684.82,-5627.10,3^0*b738.9^!#G41.73,3^0*b788.2^!*n20.53,3^0*b674^"%H735.45,3^0*b684.82,-5627.10,3^0*b^W"\^#-N^"#k i^"63cave^(*w43^+}t433^&l)^&?"xp 10+63^!D[^")(until 6350+/7600$")&?^#)[^#%,^'SY^6#y^?/!591^""3712.4^)(J ^@Vn^"!'^~'n^#)[^#,W^)ZN^1,D^%&N--xpgate^#J\^3"A^6.N^+"Vbuy x30 level 5 drink^"tyKazan^08KCoo^!h2^!twGhilm. You'll^!th^"1tto pick up 2 extra^"1ns l^5."2329^!Lj5163.76^&!zPilot Hammerfoot^,!TPilot Hammerfoot^)+.1^)b@The Lost Pilo^2,7212^"_95065^"aO^"!'41^*MNThe Lost Pilot^'+,1^)`OA Pilot's Reven^%7'^#'6Mangeclaw^038Claw^."d37.92,-5072.22^),n17^36e^m%&^&"?^*G/^4!_^-%454.62,-4898.20,25 >>Go through^"D2unne^!npLoch Modan
]=])
TS.Guide:Add([=[

#forever
#disabledungeons
<< Gnome Mage
#name 1-10 Dun Morogh Mage AoE
#version 1
#group Alliance Mage
#defaultfor none Gnome
#next 10-12 Loch Modan Mage AoE
]=], [=[
step
#era/som
#sticky
#completewith next
.goto 1426/0,328.18,-6214.85
+You have selected a guide meant for Gnomes and Dwarves. You should choose the same starter zone that you start in << Human
+Note that you have selected the AoE guide. AoE is typically a lot harder than single target mage, but a LOT faster
step
#phase 3-6
#sticky
#completewith next
.goto 1426/0,328.18,-6214.85
+You have selected a guide meant for Gnomes and Dwarves. You should choose the same starter zone that you start in << Human
+Note $"'%U^!"ythe recent 100% quest xp changes, is also slow^%#@>>Delete your Hearthstone^;"n.^##_Sten Stoutarm
>>Talk to |c#fSten Stoutarm|r
.accept 179 >> Accept^#!zn Outfitters^"#>>>Kill Wol^!!tLoot them^!",Mea^-"o88.61,-6333.02
.^%## 179,1^"#>.xp 2 >> Grind to 2^"#>^,"m4.5^!"Y24.67
>>vendor trash. Buy 15 Water. Grind extra wolves if^!!>don't^""Henough money
.collect 159,15^2"0^+%[^<%5turnin^%#kTurn in^1#[^3%K^%#s233^(#gColdridge Valley Mail Delivery^&#t3114^(#gGlyphic Memorandum^1"039.36^%%V2^&%LBalir Frosthammer^,%6Balir Frosthammer^*#v0^(#gA New Threat^#*6^2*#Rockjaw^%#ANormal Rockjaw Troggs^((;ee^*"[0^&"K^)")477.26,-6264.07,30,0^+!C565.91,-6244.3^"!'^?!C^+!C565.91,-6244.3^"!'^%"+Burly^,!z^,!Z^1)'688.9^"(i2.47^,#<Talin Keeneye^(&o^#%}^%&[^=%m^##UTalin Keeneye^'"v8^)%{The Boar Hunte^'"w23^)%?^<%m^/!G708.73,-6257.50,40,0^+!C792.4^!!021.38,40,0^+!C762.91,-6142.58,40,0^+!C679^"'<162.2^2!i$"9"=^#!C^%&boars in^!2Narea^)&C83^2(@^-%}^3#n^C%k^##L^%%:^-#>^&/43+86^!)`^&/&860+/1400x^-&/69.33^!/N9^4!E10.2^:"9437.86,-6382.27^1!B69.33^!/N9^4!E10.2^:"9^2"0^"/Llabe^&.z^+!/567.09,-6362.99^,%@Grelin Whitebeard^*+V^!*-^L+CGrelin Whitebeard^(*b^!54^(*NTroll Cave^0%~570.8^!!d72.4^'0WNori Pridedrift^,%@Nori Pridedrift^(/w336^)*-Scalding Mornbrew^')g>> Once ^"*6ed, a 5 minute timer will^":'. Relax^!:ifollow^!&:^!9F^10}^%5`421^"4aGo up here^!:ikill^%.o^"4('re not done^&>Wm by now^34Q^35A^%#)1
>>I^"9~were to^">(^""1ail^#?Ktimed^">A, go^!!Dpick it up again^:%?,0$"1%!^,!q3.68,-6057.2^'%"Durnan Furcutt^.67Durnan Furcutt^"5s^#&d^%#8^%&S^8#)^)'a^%#)1^-!s3.68,-6057.22^,#eDurnan Furcutt^"5s^#&d^H"Q^6#<^(%45^(%(Bring Back^!&bMug
.^#@H>> ^)@H^4(n17^!!U6.1^'%sMarryk Nurribi^-%WMarryk Nurribi^!%8^#!(^%=2^%"I^0=".trainer^!"Mrain^"Cdclass spell^&B-Run back ou^!Ao bunker^~<g^#!(^#;Z^%"I^/;J^:@k.^#@H>>V^!@G, buy 10 wa^!'6^*EN^#3U^+,206.8^!.P77.48^0?'684.1^!.P80.7^1?(772.7^!3f62.5^1?(684.1^!.P80.7^1?(772.7^!3f62.5^1?(684.1^!.P80.7^1?(772.7^!3f62.5^+>a^!"9man^%1EWhelp^*><82^.-N^"({^!&g^w12^'(&^!''^%!y^0&w^018^W30^#7h^)<k^(7S^?8/218^,7eStolen Journal^##Zrequires^/#D482^">[500.4^1%Y373^"#/470.92,15^-%T295.03,-6513.60
>>Ent^!Q!^%#|cave. ^!%,Grik'nir, then loot hi^"My^"!='s journal^(#l218^%#\>>^"<=a bit^"*Qto^!4M^4E1365^/K0^9!=218^-<oStolen Journal^@802^*7gSenir's Observation^&*a^#B8some mobs up^3#1153.00,-6235.86^-1sountaineer Thalos^)"C^+'v^2!=^&2.ountaineer Thalos^&!U42^)Ma^7!=^*#(132.5^"Jt7.6^'V:Hands Springsprocke^-)aHands Springsprocke^)7?21^"B=^%!Dupplies to Tannok^0(l122.6^"E>7.95,2^0@*^"?q044.08,20 ^!:Nthr^!Qg^!8hunne^%&n^29NBoarMeat44
>>^"%4b^!D9to get 4^"BWMea^"Zml^%4&^#*P317^;?SRibs^3!G6^"!0Ribs^!!&l^+4&2886,6^%(#g^!'v^"!>north-east to Kharanos^+"M9.38,-5942.30,4^.+k-54.64,-5863^!F*^.+k-359.99,-5705.90^!H@5+241^!/+^'[!415/+28^!H!^#!poftco^-'\-512.67,-5686.2,1^"%{Di^"@>respawn a^"6>Spirit Healer, or run to Kharanos. Make sur^#_gsub^!b'is NOT^(DDPas^1%V-499^!8656^!Pi^'W1enir^)(\^,W~^,!@^(,o^#+u^:,[^"#Z^<iV-497.89,-5633^+:>^<>S-502.82,-5597.5^'+-Ragnar Thunderbrew^,!1Ragnar Thunderbrew^)C38^)C%Beer Basted^''&^1!q576.6^!%048.58^!%&6^*#w^#&\^,#I23.35,-5590^);m^")z^8;Z^")z^4;8^%*8^&,[^4*(>>Upstair^,&0-537.29,-5587.70^GBq^-!>2.3^!(S00.83
.home >> Se^!bK^*kW^!![^'%E Distill^!EK^'D\Buy as much level 5 drink as^!J{can afford^2(o64.4^!"o73.78^'"eharek Black^"kN^,"Eharek Black^!kN^(%;40^)03Tool^",wSteelgril^#.j^+!>632.15,-5466.540
>>DON'T^"L1bears en rout^'9IPilot Bellowfiz^,"FPilot Bellowfiz^)%;17^)02tocking Jetstea^1dg-641.8^!+Z73.1^'%F^""%Stonegea^-)?^""%Stonegea^)iW31^-d6Grizzled Den^2!C80.12,-5489.2^'IwBeldin^)#@^,GAeldin^(#@^)-c^"#W^&:y^6#H^#B/^(4A^,!=64.5^!"y99.7^(IyLoslor Rudg^-%,Loslor Rudg^)#g5541^)iGmmo^!#DRumblesho^1FU-758.9^!,!22.03^0Ys-734^"(%646.8^1Yt-665.34^!.I6.8^1Yt-655.4^!-u48^!7\^/!8561^#"502.3^2"*571.77,-5416.9^1bS-340^#!m^!-#^2")$"3"7^!-u48^!7\^/!8561^#"502.3^2"*571.77,-5416.9^1bS-340^#!m^!-#^2")$"3"7^!-u48^!7\^/!8$#h#l^~#l>>Ge^";Vitem^%+?^-.F^-?W^+?W^1qo^1/q^</%^&V+^!.U^&4V^..G^558^'3+^)PcEvershin^#hJ^!Fe^%Mhthe In^,ep-507.74^&9j^0G/^/9&^T83>>Y^#7fbuy a Skinning Knife outside^""~nn^#ge want, it's bet^"N|an a staff until^!7hget a +stats weapo^22a291.0^!%o76.35^1#O286^"2E590.9^1n'-217^"@9499.05^1#O291.0^!%o76.35^1#O286^"2E590.9^1n'-2$"/"3$"/"3^1"3>> Go in^#''^(UbWendigos. Loo^!)t^"U=their Mane^)\131^&yA>>Loo^")tcrat^-H#369.84^!B%5.30^()>5541^&K8^#6searFu^,ca-197.47,-5932.45^0Vb-201^"Nl015.5^(81He^!C&^(5C^,N>e^!C&^'5C^(.A^%;[^&hH^0;I^(,0^"gb^#MPpai^(}s^!.4^&Gk7^+[p^'Y=^'A5^)!~68.48,-5728.88,5^."&29.08^!,a4.42,5^."&98^!_#5574.5^(~wundra MacGrann^-Bgundra MacGrann^*?!^*y(undra MacGrann's^%ZISt^3I|299.96,-5387^!cC^',/^"gb.^!,&^"Y320^++v^2c{^'->^*"!314.73,-5380^/[2Rejold Barley^%Ht^&.=^*bW^(!z^%OK^-!>^(#d9^)AS Favor^!'W^(!z^&#b^)sPThe Perfec^!E*u^2n215.42^!Kc2.0^'M8Marleth^(!9^/q7leth^,!9^&#b^)H3Bi^!0eRiva^%K,^#"#^!N>^'f,^4!z250.71,-5154.30,6^/Z{08.31,-5187.13,6^/eY^#|&5311.90,6^.%d531.43,-5426.82,6^.%d531.43,-5426.82,6^/eY^#mz5577.85,6^/&*$#-#?^%`iBears,^!Hfs^!-3Leopards. Go from^#_t>west->south^*0T9^,;99,2^*0T9,3^%,jFinish off getting^!07^'UA^(0S84^%/Y^.&C28^!&08.3^-mi^;(=^!';^'uC^2'-^?'b^*eARetur^!b{^'?U^""oisQuestTurnedIn 384^"2{+43^!Z>^"2[^"<H4360+/45^'d*^!2z+3735 ^%2_^"<H3735+/45^'d*.hs >>^#WE^*ec^@Y!^%={ Rhapsody Malt^!%O^#W5 Ale^"%>Bel^*AC84^"#c^#f2686^2"s-542.2^'_P,1^0>H47.63^!>07.07^"?&down^"Yo^#p?t^#"FJarven,^!%Ogive^!p4^!p`^"W4 Ale
>>Wai^"gE^!}\arrel mouseover to become "unguarded"^#p?handin^("(^*O3^++#^'13^)TE^''v^#1H$")ef^%!E^"dN^&!7^2d@>>Sell^!"(recipe whe^!a/^!fE ^"5P^'&{^!3n^&8h8^3&+^OaM>>^*hc ^!a> Polymorp^3eg^;D.^"5:3^,53^"%8^#Btkeepe^%8z^*#;^lg|^&{v^)b=^!h`mane Hol^2eF^jag^&(S^!`l^)|P^>`Z^-Ln^Wc(^%&S^+m0^6.'#era/som
>>In^&I*building^-"#53.5^'CJ^(';zzle Spry^4wARazzle Spry^0v{4^*<VOper^!lo Recombobul^!lo^1")320.59,-535^!2%2^/wn271^"VW367.72,2^!>dRun^!)Lhe ram^!)JShimmerwee^2'O212.24,-5364.43^2Fz41.7^!!,08.62^1Fz153.14,-5190.42^2Fz71^"VW003.27^"Fz>>Clear^"DNin this area. Be careful^%Nsnee^!+=clea^"//middle camp. ^%OCpu^#+w^!DMin^!#2hut^"7Oline of sight (LoS)^"Hfbeh^!+?he huts^%Nsneed 2 mor^"DO. I^"Npget unlucky,^%u}the other area^%H8boxes on^!#2ground^*6`5^'H?^'*1 Old Ic^"(#^#4Pl^%N*meat^-t_94^#P*^!_E^*!P2^26g^iI=^&,>^!(d^&,0^MH6304.8^!;I^"FA^2/P20^""I^?G-^"D>^j;_^!'J^),0^+DF^?:F4^*lZ^#'2$".D?^&#:^*S4^4:=^&0t^'I0^0%)462^"P`28^!fw^/W0580.68,-5167.4^1e1541^##n02^3Y"605^"F"321.7^1WV551.1^!M%^".0^#Vh^!D4Leper Gnome^.V>G^!v_and Cog^)BQ412^*C34^('uxp ^!AH^&7q9^0",595.46^!e`5.02,^!?BEn^"_-^"VS^0",713.66^!fs8.6^1eU753.06^!eA3^&dk>>^!D4Headhunters i^'0gcave^((%287^&\"hardcore
>>C^"1Yly g^!#)down^%_Yis nook^%0p^"!0^*%|69.3^!-S^!`3^(!,28^&iM#softcor^-Wn49^"B\568.00,^!*/^%gK^#3z^'"E#softcore
>>Jump^!BI,^!/sdie afte^,[i669.3^!-S^!`3^(!,28^&iM#softcore
.deathskip >> Die^#YWspawn a^".JSpirit Heal^%;M#hardcor^-\Q^,;7,15^!7;^#Dpif its up,^"/Swise g^!#)^%gH^9Df^-;7^?:i^#'{^#@7^%-f^,@)^6A!^&@?9^)FAThe Report^%V;^%-B$"%<H^#!(^#;9^%-f^J;+1157^"d9604.1^1`(-1305^":S512^)?SRudra Amberstill^-0Wudra Amberstill^*Vd^!Dj^#/8Protec^&N\Her^#9W^&10^%#}with^!D)^-8e266.1^!CB^"(|14^/8g261.2^(ek^!Lf^&?sis part of^#<ountai^#%-^#.DVagash^#0qhi^"0ghis Fang^!.Et^#Mq^";M^!M* ^!VI of^#?lnch. ^+Hgdo 51%+ damage to him
>>^(=Qas^"->quest^"qce difficul^/!j80.97,-5390^!I6^(9q^3U6^n#L^&3o^*Je^6"A^%Q2a little^4fl-1576^"iH673.07^(7`^#7\trash^"ci^!fvfood/water if^!<!^3?S1581.39^!~m5.7^',HSenator Meh^!;'nehallo^-:;Senator Meh^!;'nehallo^)ea43^);9^!;tublic Servan^#:~^?(~591^"E:712.4^)!p^#O}^"!\,^+mI^*!.1600.3^!~n26.59^'I|Forema^!|>nebro^-:;Forema^!|>nebro^)ea43^*jqhose Bl^"POTroggs!^1!51674^"%I735^4o@1684^"Qd627.10^2Df738.9^!#n41.7^2E/1788^"E:620.5^2E/$"H"\^#-O^""{^+96^'<?32^*e843^&we^+!/^p%9^%1a^"#9^'A~^6#*$",&G^~'~^&#i^.Wj^1,e^-"402^"0y837.2^1DG-1679.8^!!}87.98^0@z-1694.6^":Z6.8^#@zxp ^"bn^&B(10^%<?t^!#@^3":^B/), b^<[{Kazan^0_;Cooking^"[`Ghilm^!O*'ll^#OHhis to pi^">"2 extra^"2"s lat^3[K2325.07^!DO4.1^'!s^"VVHammerfo^.|c^"VVHammerfo^"|?^&GI^)t`The Los^#V{^+/[^45>212^#WO065.65^(=e^*o?^,!=^'!T^)b4A^"!5's Reveng^#Cm^#,OMangeclaw^09DClaw^-"W137.92,-5072.2^+HD^&Eu^."V9.60^!"@3.76^["7^&=c^*?{A^"!5's Reveng^#Cm^'D&through^"%vunnel^!8Ncam^"kf^-"W118^#j}^"-'^0<f2251^":W633.67^2ZE447.11^!aY9.74^-L=^#9b^"lT^0Q}^#T:^%#:^+T,^&ST^#!(^"lT^0TK^)AM^!Q+^!F{adrell
]=])
TS.Guide:Add([=[

#forever
#disabledungeons
<< Alliance Mage
#name 10-12 Loch Modan Mage AoE
#version 1
#group Alliance Mage
#defaultfor none Mage
#next 12-18 Darkshore Mage AoE
]=], [=[
step
#era/som
#completewith next
+As you quest through Loch Modan, save ALL of the Chunks of Boar Meat you get and DO NOT vendor it. You'll need it for later
step << Gnome
.goto 1432/0,-2602.54,-5832.73
.target Mountaineer Cobbleflint
>>Talk to |c#fMountaineer Cobbleflint|r
.accept 224 >> Accept In Defense of the King's Lands
step << Gnome
.goto 1432/0,-2634.59,-5842.81
>>Go into the bunker from behind
.target Captain Rugelfuss
>>Talk to |c#fCaptain Rugelfuss|r
.accept 267 >> Accept The Trogg Threat
step <<^3##818.49,-5742.10,45 >> Run ^#"N^!!5s Entrance^%!)^3##821.25,-5819.36,50,0^-"{950.8^!"d04.64,50,0^-"{846.07,-5979.40,50,0^-"{821.25,-5819.36,50,0^-"{950.8^!"d04.64,50,0^-"{846.07,-5979.40,50,0
>>Kill Stonesplinter^"!6s. Loot them^!&2their Teeth
>>Be careful as this^#'Fcan be difficult. Run if^!&cmisspull 2 mobs at once
.^%'c 224,1
.^%'c 224,2
.^%'c 267,1^%!)$"5%}turnin^%+STurn i$"t+Bturnin^%)ATurn in^7)3Human^."358.51,-4822.30
.^#-D>>V^"-Cand repai^'-!Human^."376.82,-4825.93^8!KStormpike|r
.turnin 353 >> Turn in Stormpike's Delivery^2!oStormpike^&)I30^))>Filthy Paw^'+&Human
#sticky^14Q^%+@piders in^!&bzone^!*vSpider Ichor
.collect 3174,3^%+ABears in^!&bzone^!*vBe^#3W
.collect 3173,3^%+ABoars in^!&bzone^!*v^!3ZIntestines
.collect 3172,3^;#H961.92,-536^!#(130 >>Grind^"){en route^!*vcooking^#*L^'2z
>>Run up to Thelsamar. do^!3@se^!3Pr hearth^6'9954.42,-5394.10^&!}Vidra Hearthstove^,"wVidra Hearthstov^!"O^#!Y418^+/4lsamar Blood Sausage^4!8
.abandon 133^"!l^#!+^))5Order. This is to unlock^3(u's Task^"#`^."|3.65,-5381.54^(*iBuy 1-2 6 slot bags to fill^"#5bag slot^"!E^."}72.96,-5377.86^(*i Buy food/water (try to have 40 level 5 drink, 20 level 5 food)^"#`^-1i92.97,-5405.45,80.^/1m3019.85,-5335.55,80.^/1m3006.06,-5252.77
>>Find Kadrell. He patrols along^"47^&!_roa^',I^)(tKadrell^8)yKadrell^*!{6^((eRat Catching^&!,1339^((e^?'@^3."^&""1^=-d^6(W^,-3,418^#55^4.#^&""1^;-#^6(W^,,T,418^#55^4.#^&""1^;,D^6(W^,+q,418^>55^P0q^330^\6&^%'[^%59^:'J^C4y^&-}^"'P^.-k^H4W^"!7#label^)#2^-+{23.58,-4803.910^*13some^"1'^02,,^'2d^!!K^)3B^&1!^-.@label^)#2^-)m77.77,-4984.19^*13some^"1'^02,,^'2d^!!K^)3B^&1!^9#MGear
>> ^!*%Tunnel Rat^4C#Ear^!)J^#AB416^%*P^41|^#(h^"FAGo^%F7e^#F'^%?Pcave whilst killing ra^%2'^#"iGear^51}485^!%"12^0D297.7^!#}68.29,12^0D267.44,-4892.21,12^0D283.99,-4894.05,12^0D295.02,-4941.88,12^0D278.4^!"?34.52,12^1D26.41,-4945.56,12^0D278.4^!"?34.52,12^0D295.02,-4941.88,12^0D2^A#K^A#t^A%<^1%d>>C^#/@^!&Grate^"S3find^%/pcave. ^(HWbecause^"HIis^'H7 at^#6q11^0H[e Geomancers cast Flame Ward (Fire Immunity) after a few second^)'A30^%G3^.)N81.36,-4902.88^L's>> T^"75kill^!&HVermin instead of Kobolds/Geomance^5'B^<0B2$"92\^&">$"/8E^&">^j7*^.0u2^/L86^#(f16.79,60 ^"Cabac^!4t^'Ki, grinding^,/P^F6.^#5i^,5V^/5=5^!<f4824.14^MI"^"2}^%4>^)2n^Q4N^(Jf^f9o^'6{^+'&^"%`Meat9^-"k735.74,-4684.34,4^8Wp4682.50,4^0Wp782.63,-4770.80,4^1Wp35.04,-4976.83,4^1Y915.03,-5044.89,4^1Bz80.53,-5100.08,4^0Wp735.74,-4684.34,4^8Wp4682.50,4^0Wp782.63,-4770.80,4^1Wp35.04,-4976.83,4^1Y915.03,-5044.89,4^1Bz^O#K^*.!^-0u^1Qk^2-3^"&q^!;Y^.&g873.66,-4789.1^2!82766.0^"4>6.45^3!_2^#`a232.5^4!`92.27,-5055.9^2!`3069.5,-5078.01^3"(73.66,-4789.1^2!82766.0^"4>6.45^3!_2^#`a232.5^4!`92.27,-5055.9^2!`3069.5,-5078.01^3"(73.66^&#&^,55^-'/^2Z>^)&f^-![4^#WC129.5^2!=3017.09,-5219.6^3"Q815.7^!'n47.9^3!=757.8^!<:52.9^3!=^&)-903.2^2"Q304^#WC129.5^2!=3017.09,-5219.6^3"Q815.7^!'n47.9^3!=757.8^!<:52.9^3!=^&)-903.2^2"Q304^#WC129.5^+I+^-'/^7Y&^*,bhidewindow
#requires^#2\^1,YRat^&Sm#requires^5,D$#?VM^#4L^#T#^%4=^*Sq^",Yrequires^4,D^n\f^#4L^#[i^(fN^7[U^'}M^."[2.5^%a[91^-`M^"a<s unti^(a*co^"#Ors are full. Also buy 1 Flin^"MMTinder,^!;j2 Simple Wood^'((4470^"p=^"(#4471^&-*xp 12 >> ^"N"to 12^!!&^(PE^/hm^'"n^)'3^,%~781.70,-5702.3^*`NCheck Aldren^!(7a Wise Man's Belt.^!`Bit^%q"can afford^!|(Save^9{t^'"n^)'3^,%~812^"mk694.6^'oWProspector Ironband^,!~Prospector Ironband^)~-98 >>^#?'Excavation Progress Repor^-}`#softcor^-Z~3872^"/l6^!;;
.deathskip >> Die^#Abspaw^#Bg^)(9^-"Khardcore
^#}*^%Be^(k4^!tPside^#B\ild^0"*018.7^!'S5^!9O2^2,C4.88^!l*7.0^')4Brock^#z%eeker^,!CBrock^#z%eeker^(b{6387 >>^#?'Honor Student^-suJern Hornhelm^)sO98 >>^%(>Excavation Progress Report^&!cJern Hornhelm^(Wh1 >>^%bg^!!T to^!(!forg^'\\^-'5>>$%O%T^!!T to^!(!forg^%["^@)32929.93,-5424.95
.fp^(./>> Ge^"Q2^'..flight path^,"FThorgrum Borrelson^(#t^#%P^%#b^+%B^(hs^##:^/!3^(%[9^)"w^!':^("c^(hsfly^'"b >> Fl^!T|^/'i^+z355/0,-928.25,-4614.46
.tr^!2f^!40rain^"2uclass spell^'f1skip^111+^!a>ward^!!`staircase beh^!1Hhe paladin tr^%2f^"!a^!+_^#a+room^!+Jabout halfway up, then move^!2uself^&a<dg^&a-stair^%2}it looks like you're floating. Logout, the^&,7
>>Logout ^!,M^#NJfront of^0'j^1&'810^!\d5039.71,120 >> Exit^0!4^+no^"%u1303.79,-4631.18^742^3S\1^('n^1)l^04M^/Q0302^'&}Powder^%&=^!46^%!)^"&Z^!gA^#1`^!#kThe Great Forge^#!dtake a r^!(Land g^;-@^"%u1105^#EV22.04,3^),e^"%u1120^!@B4708.^!`/^)(@Golnir Boulderto^):@^#'#^&;o^-&p^&'HGolnir Boulderto^'Q(638^(9ZGry^!`9urde^"WK^6'8026.2^!M272.56^&!DSenator Bar^!&.dston^-@bSenator Bar^!&.dston^)!u2^*!fThe^#&,^-s0^-"W52.3^!hU20.9^.Z{Gry^!`9urde^,-~^)0eGry^!`9urde^'YDGry^!`9urde^*-,^(%GReturn to^"25^",Q^*.o^#,>^58,^!#w$"\3<^')22^*,U^,#K^26Y^C7P^"+k^%%8^>+\.hs >>^#Fk to Kharano^5&>26/0,-537.29,-5587.04^F1}^(>3^01E^%"&26^#)n4.84,-52^"n|15^!-sTravel^%.d^!.hspo^"?S^(>3^%"&26^#)n^!n#-5282.3^,L}26^"&#72.6^!GH2^!Z0^*L{26^!&#20^#NA32^!Z0^*L{26^!&#212^!oA526^/S[^%"692.3^!!919.97^+!/^%"603.67,-5174.^,bh^%"667.69^!Tl4^.[A^%!E36.64^#Tl7^,!0^#!E433.64,-458^!-T^*!.^#!E438.57,-4287^.c3^#!E428.72,-4231.6^,aO^#!E473^"bK205.42^+!/^#!E492^"a6156.17^+!/37^"!C41.48,-4000.12,5^)!-37^#"Z1^!KY4013.9^-bh7^"-\84.33,-3947.7^-St7^"-\14^!b'391^!SY^*!.37^!4%89^!PW3809.9^#cV>>Open^"sclink^!0Vfollow it on another screen.
>>D^"*"Deathless Dun Morogh -> Wetlands^"=<>>Avoi^"<`Crocodiles when crossi^#V/sea^<!\8^,*0Menethil Harbo^#oP^/K3^!#Y309^![@5108.33,^"*1Ru^!-Nher^%Ag^.K2^!#Y280.2^!wo63.87,15^#phup^!*!m^#UE north^%Y<^-K1^!#Y206.3^!3I^"bt15 >>Follow it u^!:Sher^%Ag^.K2^!#Y1^"h=^"hh15,15^-#f1^"h=-4704.48,15^/!`69^!)I3344.13,6^!!a^)JdKeep running stra^!<Q^!#B, drop down^!(%di^%<e^#PJ^-"N^80g^"!I914.78,-3435.0^#wk Swim to sho^%"P.money <0.08^-!S19^!-B3691.42^2!Y07^!#l3716.22^2!Y27.94,-3724.49^2!Y34^!)_3711.29--c:1437,10.760,56.72^*YDI^"Tphave 8s,^#UBfor Bronze Tub^!@Jm Neal Allen^!(%b^&Tyit's t^'"S.money <0^!1C^*!P724^!)_3699.69^/UMDewi^"U6Heal Potions,^!W\dow^!%:1^#6n^,!{82.4^!#U93.40^!Lz^,+z^)Lj^,+z^*LQ^+ai^&g+^*&~Dark^!&:1
+Wait^!)I^!!A^!;=oat. M^"BNCampfir^#"_^!7"^!6tboo^"-ystart cook^%,Ychunks of boar meat^!#&saved^""\earlier. You need at least 10 skill now^"`950^"[B (so cook all of it)^,!|583.9^!#U27.25^,aj^#g"Dark^!&:1
.zone Dark^!&: >>Get on^%~Moat^",fit comes. Tak^![Jto Dark^!&:.^##)'ve finished cooking food, start conjuring as much level 5 w^!#Vas possibl^'/Tm
#phase 3-6$"!"lS^=!A^!#Vas possible
]=])
