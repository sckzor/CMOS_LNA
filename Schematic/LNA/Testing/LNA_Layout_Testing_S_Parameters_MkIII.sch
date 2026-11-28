<Qucs Schematic 26.1.1>
<Properties>
  <View=-1811,-701,3176,2088,0.315997,0,0>
  <Grid=10,10,1>
  <DataSet=LNA_Layout_Testing_S_Parameters_MkIII.dat>
  <DataDisplay=LNA_Layout_Testing_S_Parameters_MkIII.dpl>
  <OpenDisplay=0>
  <Script=LNA_Layout_Testing_S_Parameters_MkIII.m>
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
  <.TR TR1 0 -666 143 0 50 0 0 "lin" 1 "0" 1 "0.02 us" 1 "2000" 0 "Trapezoidal" 0 "2" 0 "1 ns" 0 "1e-16" 0 "150" 0 "0.001" 0 "1 pA" 0 "1 uV" 0 "26.85" 0 "1e-3" 0 "1e-6" 0 "1" 0 "CroutLU" 0 "no" 0 "yes" 0 "0" 0>
  <SpiceInclude SpiceInclude1 1 -616 -647 -37 16 0 0 "/foss/pdks/gf180mcuD/libs.tech/ngspice/design.ngspice" 1 "" 0 "" 0 "" 0 "" 0>
  <.FFT FFT1 0 -526 143 0 50 0 0 "10GHz" 1 "1MHz" 1 "hanning" 1 "2" 0 "0" 0 "yes" 0>
  <SpiceLib SpiceLib1 1 -640 -471 -14 16 0 0 "/foss/pdks/gf180mcuD/libs.tech/ngspice/sm141064.ngspice" 1 "bjt_typical" 1>
  <SpiceLib SpiceLib2 1 -640 -381 -14 16 0 0 "/foss/pdks/gf180mcuD/libs.tech/ngspice/sm141064.ngspice" 1 "cap_mim" 1>
  <SpiceLib SpiceLib3 1 -640 -291 -14 16 0 0 "/foss/pdks/gf180mcuD/libs.tech/ngspice/sm141064.ngspice" 1 "mimcap_typical" 1>
  <SpiceLib SpiceLib4 1 -640 -201 -14 16 0 0 "/foss/pdks/gf180mcuD/libs.tech/ngspice/sm141064.ngspice" 1 "res_typical" 1>
  <.SP SP1 1 -356 143 0 50 0 0 "lin" 1 "1 MHz" 1 "5 GHz" 1 "200" 1 "yes" 0 "1" 0 "2" 0 "no" 0 "no" 0>
  <NutmegEq NutmegEq3 1 334 163 -31 16 0 0 "ALL" 1 "delta=(s_1_1 * s_2_2) - (s_1_2 * s_2_1)" 1 "rollett=(1 - (abs(s_1_1) ^ 2) - (abs(s_2_2) ^ 2) + (abs(delta) ^ 2))  / max((2 * abs(s_1_2 * s_2_1)), 0.000000001)" 1 "mu=(1 - (abs(s_1_1) ^ 2))  / ( abs((s_2_2 - (delta * conj(s_1_1)))) + abs(s_1_2 * s_2_1) )" 1>
  <SpicePar SpicePar1 1 -156 163 -29 16 0 0 "sw_stat_global=0" 1 "sw_stat_mismatch=0" 1 "fnoicor=1" 1>
  <GND * 1 670 -370 0 0 0 3>
  <C C1 1 820 -370 -26 17 0 0 "10 pF" 1 "" 0 "neutral" 0>
  <Pac P2 1 1310 -430 -26 18 1 2 "2" 1 "50 Ohm" 1 "0 dBm" 0 "1 MHz" 0 "26.85" 0 "true" 0 "false" 0>
  <GND * 1 1340 -430 0 0 0 1>
  <C C2 1 1190 -430 -26 17 1 2 "10 pF" 1 "" 0 "neutral" 0>
  <GND * 1 390 -390 0 0 0 0>
  <GND * 1 1440 -400 0 0 0 0>
  <Vdc V2 1 1440 -430 18 -26 0 1 "2.5 V" 1>
  <GND * 1 580 0 0 0 0 0>
  <Vdc V4 1 580 -30 18 -26 0 1 "3.3 V" 1>
  <Pac P1 1 700 -370 -26 18 0 0 "1" 1 "50 Ohm" 1 "0 dBm" 0 "1 MHz" 0 "26.85" 0 "true" 0 "false" 0>
  <NutmegEq NutmegEq2 1 64 163 -31 16 0 0 "SP1" 1 "s11_db=dB(s_1_1)" 1 "s21_db=dB(s_2_1)" 1 "s12_db=dB(s_1_2)" 1 "s22_db=dB(s_2_2)" 1 "nf_db=log( cy_2_2 / ( boltz * 10 * (y_2_1 ^ 2) )) / 10" 1>
  <SpiceLib SpiceLib6 1 -640 -101 -14 16 0 0 "/foss/pdks/gf180mcuD/libs.tech/ngspice/sm141064.ngspice" 1 "diode_typical" 1>
  <SpiceLib SpiceLib7 1 -640 -1 -14 16 0 0 "/foss/pdks/gf180mcuD/libs.tech/ngspice/sm141064.ngspice" 1 "moscap_typical" 1>
  <Vdc V1 1 390 -420 18 -26 0 1 "1.2 V" 1>
  <Idc I1 1 580 -380 -82 -26 1 1 "20 uA" 1>
  <SpiceLib SpiceLib5 1 -640 -561 -14 16 0 0 "/foss/pdks/gf180mcuD/libs.tech/ngspice/sm141064.ngspice" 1 "typical" 1>
  <Idc I2 1 680 -130 -26 -56 1 0 "20 uA" 1>
  <SPICE X1 1 1060 -250 -26 -299 0 0 "/foss/designs/LNA/MkIII/Layout/LNA/output/LNAMkVII__TOP/magic_RC/TOP.pex.spice" 1 "_netBandGap,_netvDAC,_netiDAC1,_netOutput,_netInput,_netGND,_netVDD,_netTbias,_netDiv,_netGainStage1,_netGainStage2,_netInputBuffer,_netiDAC2,_netI1_default_B,_netI1_default_C,_netI1_default_S,_netI1_default_E" 0 "yes" 0 "none" 0 "" 0>
  <GND * 1 1060 40 0 0 0 0>
</Components>
<Wires>
  <1220 -430 1280 -430 "" 0 0 0 "">
  <1440 -490 1440 -460 "" 0 0 0 "">
  <1090 -430 1160 -430 "" 0 0 0 "">
  <850 -370 1030 -370 "" 0 0 0 "">
  <580 -430 1030 -430 "" 0 0 0 "">
  <390 -490 390 -450 "" 0 0 0 "">
  <580 -430 580 -410 "" 0 0 0 "">
  <580 -310 1030 -310 "" 0 0 0 "">
  <580 -350 580 -310 "" 0 0 0 "">
  <730 -370 790 -370 "" 0 0 0 "">
  <580 -310 580 -130 "" 0 0 0 "">
  <1090 -490 1440 -490 "" 0 0 0 "">
  <390 -490 1030 -490 "" 0 0 0 "">
  <710 -130 1030 -130 "" 0 0 0 "">
  <580 -130 580 -60 "" 0 0 0 "">
  <580 -130 650 -130 "" 0 0 0 "">
  <1060 20 1060 30 "" 0 0 0 "">
  <1060 30 1060 40 "" 0 0 0 "">
  <1060 30 1140 30 "" 0 0 0 "">
  <1140 -370 1140 30 "" 0 0 0 "">
  <1090 -370 1140 -370 "" 0 0 0 "">
</Wires>
<Diagrams>
  <Rect -260 785 585 365 3 #c0c0c0 1 00 1 0 5e+08 5e+09 1 -21.713 5 1.96421 1 -1 0.2 1 315 0 225 1 0 0 "" "" "">
	<"ngspice/ac.s11_db" #0000ff 0 3 0 0 0>
	  <Mkr 9.05342e+08 189 -347 3 0 0>
	  <Mkr 1.7092e+09 275 -274 3 0 0>
	  <Mkr 2.01065e+09 292 -111 3 0 0>
  </Rect>
  <Rect 489 792 580 362 3 #c0c0c0 1 00 1 0 5e+08 5e+09 0 -40 20 40 1 -1 0.2 1 315 0 225 1 0 0 "" "" "">
	<"ngspice/ac.s21_db" #0000ff 0 3 0 0 0>
	  <Mkr 9.05342e+08 144 -192 3 0 0>
	  <Mkr 1.7092e+09 229 -339 3 0 0>
	  <Mkr 2.01065e+09 347 -277 3 0 0>
  </Rect>
  <Rect -253 1237 588 367 3 #c0c0c0 1 00 1 0 5e+08 5e+09 1 -13.3553 2 1.21395 1 -1 0.2 1 315 0 225 1 0 0 "" "" "">
	<"ngspice/ac.s22_db" #0000ff 0 3 0 0 0>
	  <Mkr 9.05342e+08 166 -302 3 0 0>
	  <Mkr 1.7092e+09 247 -243 3 0 0>
	  <Mkr 2.01065e+09 293 -167 3 0 0>
  </Rect>
  <Rect 1449 778 580 368 3 #c0c0c0 1 00 1 0 5e+08 5e+09 1 -11.7857 20 147.725 1 -1 0.2 1 315 0 225 1 0 0 "" "" "">
	<"ngspice/ac.nf_db" #ff0000 0 3 0 0 0>
  </Rect>
  <Rect 490 2046 585 376 3 #c0c0c0 1 00 1 0 5e+08 5e+09 1 0.8 0.2 2.62688 1 -1 0.2 1 315 0 225 1 0 0 "" "" "">
	<"ngspice/ac.mu" #0000ff 1 3 0 0 0>
  </Rect>
  <Rect -260 2041 578 361 3 #c0c0c0 1 00 1 0 5e+08 5e+09 0 0 50 500 1 -1 0.2 1 315 0 225 1 0 0 "" "" "">
	<"ngspice/ac.rollett" #0000ff 1 3 0 0 0>
  </Rect>
  <Rect 487 1237 588 367 3 #c0c0c0 1 00 1 0 5e+08 5e+09 1 -8.7474 2 0.785543 1 -1 0.2 1 315 0 225 1 0 0 "" "" "">
	<"ngspice/ac.s12_db" #0000ff 0 3 0 0 0>
	  <Mkr 9.30462e+08 133 -156 3 0 0>
	  <Mkr 1.7092e+09 253 -213 3 0 0>
	  <Mkr 2.01065e+09 347 -286 3 0 0>
  </Rect>
  <Rect 1429 1238 580 368 3 #c0c0c0 1 00 1 0 5e+08 5e+09 1 -30.3586 100 511.01 1 -1 0.2 1 315 0 225 1 0 0 "" "" "">
	<"ngspice/ac.i_3v3_ma" #0000ff 0 3 0 0 0>
  </Rect>
</Diagrams>
<Paintings>
</Paintings>
