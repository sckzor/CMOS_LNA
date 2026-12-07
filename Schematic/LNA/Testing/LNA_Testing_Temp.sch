<Qucs Schematic 26.1.1>
<Properties>
  <View=-984,-521,1503,869,0.633813,0,0>
  <Grid=10,10,1>
  <DataSet=LNA_Testing_Temp.dat>
  <DataDisplay=LNA_Testing_Temp.dpl>
  <OpenDisplay=0>
  <Script=LNA_Testing_Temp_MkI.m>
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
  <.SP SP1 1 -356 143 0 50 0 0 "lin" 1 "1 MHz" 1 "3 GHz" 1 "200" 1 "yes" 0 "1" 0 "2" 0 "no" 0 "no" 0>
  <.SW SW1 1 -520 140 0 50 0 0 "SP1" 1 "lin" 1 "Temp" 1 "-25 C" 1 "125 C" 1 "100" 1>
  <NutmegEq NutmegEq2 1 64 163 -31 16 0 0 "ALL" 1 "s11_db=dB(s_1_1)" 1 "s21_db=dB(s_2_1)" 1 "s12_db=dB(s_1_2)" 1 "s22_db=dB(s_2_2)" 1 "max_gain=vecmax(s21_db)" 1>
  <Pac P1 1 260 -130 -26 18 0 0 "1" 1 "50 Ohm" 1 "0 dBm" 0 "1 MHz" 0 "26.85" 0 "true" 0 "false" 0>
  <Vdc V1 1 260 -180 -26 -56 1 0 "1.2 V" 1>
  <GND * 1 190 -110 0 0 0 0>
  <C C1 1 350 -130 -26 17 0 0 "10 pF" 1 "" 0 "neutral" 0>
  <Idc I1 1 590 -230 18 -26 1 3 "20 uA" 1>
  <Pac P2 1 700 -80 18 -26 0 1 "2" 1 "50 Ohm" 1 "0 dBm" 0 "1 MHz" 0 "26.85" 0 "true" 0 "false" 0>
  <GND * 1 700 -50 0 0 0 0>
  <C C2 1 630 -130 -26 17 1 2 "10 pF" 1 "" 0 "neutral" 0>
  <Vdc V2 1 -20 -250 -84 -26 1 1 "3.3 V" 1>
  <GND * 1 -20 -200 0 0 0 0>
  <Sub SUB1 1 490 -130 -26 195 0 0 "Schematic/LNA/LNA.sch" 0>
  <GND * 1 600 40 0 0 0 0>
  <Idc I2 1 110 -250 -77 -26 0 3 "16 uA" 1>
  <NutmegEq NutmegEq3 1 354 153 -31 16 0 0 "ALL" 1 "delta=(s_1_1 * s_2_2) - (s_1_2 * s_2_1)" 1 "rollett=(1 - (abs(s_1_1) ^ 2) - (abs(s_2_2) ^ 2) + (abs(delta) ^ 2))  / max((2 * abs(s_1_2 * s_2_1)), 1e-12)" 1 "mu=(1 - (abs(s_1_1) ^ 2))  / ( abs((s_2_2 - (delta * conj(s_1_1)))) + abs(s_1_2 * s_2_1) )" 1 "min_rollett=minimum(rollett)" 1>
  <SpiceInclude SpiceInclude1 1 -606 -467 -37 16 0 0 "/foss/pdks/gf180mcuD/libs.tech/ngspice/design.ngspice" 1 "" 0 "" 0 "" 0 "" 0>
  <SpiceLib SpiceLib1 1 -630 -291 -14 16 0 0 "/foss/pdks/gf180mcuD/libs.tech/ngspice/sm141064.ngspice" 1 "bjt_typical" 1>
  <SpiceLib SpiceLib2 1 -630 -201 -14 16 0 0 "/foss/pdks/gf180mcuD/libs.tech/ngspice/sm141064.ngspice" 1 "cap_mim" 1>
  <SpiceLib SpiceLib3 1 -630 -111 -14 16 0 0 "/foss/pdks/gf180mcuD/libs.tech/ngspice/sm141064.ngspice" 1 "mimcap_typical" 1>
  <SpiceLib SpiceLib4 1 -630 -21 -14 16 0 0 "/foss/pdks/gf180mcuD/libs.tech/ngspice/sm141064.ngspice" 1 "res_typical" 1>
  <SpiceLib SpiceLib5 1 -630 -381 -14 16 0 0 "/foss/pdks/gf180mcuD/libs.tech/ngspice/sm141064.ngspice" 1 "typical" 1>
  <SpiceLib SpiceLib6 1 -630 69 -14 16 0 0 "/foss/pdks/gf180mcuD/libs.tech/ngspice/sm141064.ngspice" 1 "diode_typical" 1>
  <Vdc V3 1 600 10 18 -26 0 1 "3 V" 1>
</Components>
<Wires>
  <290 -180 410 -180 "" 0 0 0 "">
  <380 -130 410 -130 "" 0 0 0 "">
  <190 -180 230 -180 "" 0 0 0 "">
  <190 -180 190 -130 "" 0 0 0 "">
  <490 -300 590 -300 "" 0 0 0 "">
  <490 -300 490 -220 "" 0 0 0 "">
  <590 -300 590 -260 "" 0 0 0 "">
  <570 -180 590 -180 "" 0 0 0 "">
  <590 -200 590 -180 "" 0 0 0 "">
  <700 -130 700 -110 "" 0 0 0 "">
  <660 -130 700 -130 "" 0 0 0 "">
  <570 -130 600 -130 "" 0 0 0 "">
  <190 -130 230 -130 "" 0 0 0 "">
  <190 -130 190 -110 "" 0 0 0 "">
  <290 -130 320 -130 "" 0 0 0 "">
  <110 -80 410 -80 "" 0 0 0 "">
  <110 -220 110 -80 "" 0 0 0 "">
  <-20 -300 -20 -280 "" 0 0 0 "">
  <-20 -300 110 -300 "" 0 0 0 "">
  <110 -300 490 -300 "" 0 0 0 "">
  <110 -300 110 -280 "" 0 0 0 "">
  <-20 -220 -20 -200 "" 0 0 0 "">
  <570 -40 600 -40 "" 0 0 0 "">
  <600 -40 600 -20 "" 0 0 0 "">
  <570 -80 570 -80 "Bias" 600 -70 0 "">
</Wires>
<Diagrams>
  <Rect 360 824 772 464 3 #c0c0c0 1 00 1 2 0.2 4 1 -20 5 40 1 -1 0.2 1 315 0 225 1 0 0 "" "" "">
	<"ngspice/ac.max_gain" #0000ff 1 3 0 0 0>
  </Rect>
  <Rect -490 828 772 468 3 #c0c0c0 1 00 1 -25 10 125 1 1.8 0.2 3.10131 1 -1 0.2 1 315 0 225 1 0 0 "" "" "">
	<"ngspice/ac.min_rollett" #0000ff 1 3 0 0 0>
  </Rect>
</Diagrams>
<Paintings>
</Paintings>
