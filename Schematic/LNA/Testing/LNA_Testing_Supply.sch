<Qucs Schematic 26.1.1>
<Properties>
  <View=-993,-571,1583,869,0.611806,0,0>
  <Grid=10,10,1>
  <DataSet=LNA_Testing_Supply.dat>
  <DataDisplay=LNA_Testing_Supply.dpl>
  <OpenDisplay=0>
  <Script=LNA_Testing_Supply_MkI.m>
  <RunScript=0>
  <showFrame=0>
  <FrameText0=Title>
  <FrameText1=Drawn By:>
  <FrameText2=Date:>
  <FrameText3=Revision:>
</Properties>
<Symbol>
</Symbol>
<Components>
  <SpicePar SpicePar1 1 -156 163 -29 16 0 0 "sw_stat_global=0" 1 "sw_stat_mismatch=0" 1>
  <NutmegEq NutmegEq2 1 64 163 -31 16 0 0 "ALL" 1 "s11_db=dB(s_1_1)" 1 "s21_db=dB(s_2_1)" 1 "s12_db=dB(s_1_2)" 1 "s22_db=dB(s_2_2)" 1 "max_gain=vecmax(s21_db)" 1>
  <.SP SP1 1 -356 143 0 50 0 0 "lin" 1 "1 MHz" 1 "3 GHz" 1 "200" 1 "yes" 0 "1" 0 "2" 0 "no" 0 "no" 0>
  <Pac P1 1 340 -160 -26 18 0 0 "1" 1 "50 Ohm" 1 "0 dBm" 0 "1 MHz" 0 "26.85" 0 "true" 0 "false" 0>
  <Vdc V1 1 340 -210 -26 -56 1 0 "1.2 V" 1>
  <GND * 1 270 -140 0 0 0 0>
  <C C1 1 430 -160 -26 17 0 0 "10 pF" 1 "" 0 "neutral" 0>
  <Idc I1 1 670 -260 18 -26 1 3 "20 uA" 1>
  <Pac P2 1 780 -110 18 -26 0 1 "2" 1 "50 Ohm" 1 "0 dBm" 0 "1 MHz" 0 "26.85" 0 "true" 0 "false" 0>
  <GND * 1 780 -80 0 0 0 0>
  <C C2 1 710 -160 -26 17 1 2 "10 pF" 1 "" 0 "neutral" 0>
  <Vdc V2 1 60 -280 -84 -26 1 1 "3.3 V" 1>
  <GND * 1 60 -230 0 0 0 0>
  <Sub SUB1 1 570 -160 -26 195 0 0 "Schematic/LNA/LNA.sch" 0>
  <GND * 1 680 10 0 0 0 0>
  <.SW SW1 1 -520 140 0 50 0 0 "SP1" 1 "lin" 1 "V2" 1 "0 V" 1 "4 V" 1 "100" 1>
  <NutmegEq NutmegEq3 1 354 153 -31 16 0 0 "ALL" 1 "delta=(s_1_1 * s_2_2) - (s_1_2 * s_2_1)" 1 "rollett=(1 - (abs(s_1_1) ^ 2) - (abs(s_2_2) ^ 2) + (abs(delta) ^ 2))  / max((2 * abs(s_1_2 * s_2_1)), 1e-12)" 1 "mu=(1 - (abs(s_1_1) ^ 2))  / ( abs((s_2_2 - (delta * conj(s_1_1)))) + abs(s_1_2 * s_2_1) )" 1 "min_rollett=minimum(rollett)" 1>
  <Idc I2 1 190 -280 -77 -26 0 3 "16 uA" 1>
  <SpiceInclude SpiceInclude1 1 -536 -517 -37 16 0 0 "/foss/pdks/gf180mcuD/libs.tech/ngspice/design.ngspice" 1 "" 0 "" 0 "" 0 "" 0>
  <SpiceLib SpiceLib1 1 -560 -341 -14 16 0 0 "/foss/pdks/gf180mcuD/libs.tech/ngspice/sm141064.ngspice" 1 "bjt_typical" 1>
  <SpiceLib SpiceLib2 1 -560 -251 -14 16 0 0 "/foss/pdks/gf180mcuD/libs.tech/ngspice/sm141064.ngspice" 1 "cap_mim" 1>
  <SpiceLib SpiceLib3 1 -560 -161 -14 16 0 0 "/foss/pdks/gf180mcuD/libs.tech/ngspice/sm141064.ngspice" 1 "mimcap_typical" 1>
  <SpiceLib SpiceLib4 1 -560 -71 -14 16 0 0 "/foss/pdks/gf180mcuD/libs.tech/ngspice/sm141064.ngspice" 1 "res_typical" 1>
  <SpiceLib SpiceLib5 1 -560 -431 -14 16 0 0 "/foss/pdks/gf180mcuD/libs.tech/ngspice/sm141064.ngspice" 1 "typical" 1>
  <SpiceLib SpiceLib6 1 -560 19 -14 16 0 0 "/foss/pdks/gf180mcuD/libs.tech/ngspice/sm141064.ngspice" 1 "diode_typical" 1>
  <Vdc V3 1 680 -20 18 -26 0 1 "3 V" 1>
</Components>
<Wires>
  <370 -210 490 -210 "" 0 0 0 "">
  <460 -160 490 -160 "" 0 0 0 "">
  <270 -210 310 -210 "" 0 0 0 "">
  <270 -210 270 -160 "" 0 0 0 "">
  <570 -330 670 -330 "" 0 0 0 "">
  <570 -330 570 -250 "" 0 0 0 "">
  <670 -330 670 -290 "" 0 0 0 "">
  <650 -210 670 -210 "" 0 0 0 "">
  <670 -230 670 -210 "" 0 0 0 "">
  <780 -160 780 -140 "" 0 0 0 "">
  <740 -160 780 -160 "" 0 0 0 "">
  <650 -160 680 -160 "" 0 0 0 "">
  <270 -160 310 -160 "" 0 0 0 "">
  <270 -160 270 -140 "" 0 0 0 "">
  <370 -160 400 -160 "" 0 0 0 "">
  <190 -110 490 -110 "" 0 0 0 "">
  <190 -250 190 -110 "" 0 0 0 "">
  <60 -330 60 -310 "" 0 0 0 "">
  <60 -330 190 -330 "" 0 0 0 "">
  <190 -330 570 -330 "" 0 0 0 "">
  <190 -330 190 -310 "" 0 0 0 "">
  <60 -250 60 -230 "" 0 0 0 "">
  <650 -70 680 -70 "" 0 0 0 "">
  <680 -70 680 -50 "" 0 0 0 "">
  <650 -110 650 -110 "Bias" 680 -100 0 "">
</Wires>
<Diagrams>
  <Rect 360 824 772 464 3 #c0c0c0 1 00 0 2 0.2 4 0 -20 5 40 1 -1 0.2 1 315 0 225 1 0 0 "" "" "">
	<"ngspice/ac.max_gain" #0000ff 1 3 0 0 0>
  </Rect>
  <Rect -490 828 772 468 3 #c0c0c0 1 00 1 0 0.2 4 1 1000 1000 6326.68 1 -1 0.2 1 315 0 225 1 0 0 "" "" "">
	<"ngspice/ac.min_rollett" #0000ff 1 3 0 0 0>
  </Rect>
</Diagrams>
<Paintings>
</Paintings>
