<Qucs Schematic 26.1.1>
<Properties>
  <View=-718,-928,2248,721,1.36349,956,766>
  <Grid=10,10,1>
  <DataSet=LNA_Testing_S_Parameters_MC.dat>
  <DataDisplay=LNA_Testing_S_Parameters_MC.dpl>
  <OpenDisplay=0>
  <Script=LNA_Testing_S_Parameters_MC.m>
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
  <.FFT FFT1 0 -526 143 0 50 0 0 "10GHz" 1 "1MHz" 1 "hanning" 1 "2" 0 "0" 0 "yes" 0>
  <.SP SP1 0 -356 143 0 50 0 0 "lin" 1 "1 MHz" 1 "5 GHz" 1 "200" 1 "yes" 0 "1" 0 "2" 0 "no" 0 "no" 0>
  <Pac P1 1 260 -140 -26 18 0 0 "1" 1 "50 Ohm" 1 "0 dBm" 0 "1 MHz" 0 "26.85" 0 "true" 0 "false" 0>
  <Vdc V1 1 260 -190 -26 -56 1 0 "1.2 V" 1>
  <GND * 1 190 -120 0 0 0 0>
  <C C1 1 350 -140 -26 17 0 0 "10 pF" 1 "" 0 "neutral" 0>
  <Idc I1 1 590 -240 18 -26 1 3 "20 uA" 1>
  <Pac P2 1 700 -90 18 -26 0 1 "2" 1 "50 Ohm" 1 "0 dBm" 0 "1 MHz" 0 "26.85" 0 "true" 0 "false" 0>
  <GND * 1 700 -60 0 0 0 0>
  <C C2 1 630 -140 -26 17 1 2 "10 pF" 1 "" 0 "neutral" 0>
  <Vdc V2 1 -20 -260 -84 -26 1 1 "3.3 V" 1>
  <.DC DC1 0 -660 310 0 31 0 0 "26.85" 0 "0.001" 0 "1 pA" 0 "1 uV" 0 "no" 0 "150" 0 "no" 0 "none" 0 "CroutLU" 0>
  <NutmegEq NutmegEq2 0 64 163 -31 16 0 0 "SP1" 1 "s11_db=dB(s_1_1)" 1 "s21_db=dB(s_2_1)" 1 "s12_db=dB(s_1_2)" 1 "s22_db=dB(s_2_2)" 1 "nf_db=10 * log( cy_2_2 / ( boltz * 10 * (y_2_1 ^ 2) ))" 1>
  <GND * 1 -20 -210 0 0 0 0>
  <Sub SUB1 1 490 -140 -26 195 0 0 "Schematic/LNA/LNA.sch" 0>
  <GND * 1 600 30 0 0 0 0>
  <NutmegEq NutmegEq3 0 514 153 -31 16 0 0 "SP1" 1 "delta=(s_1_1 * s_2_2) - (s_1_2 * s_2_1)" 1 "rollett=(1 - (abs(s_1_1) ^ 2) - (abs(s_2_2) ^ 2) + (abs(delta) ^ 2))  / max((2 * abs(s_1_2 * s_2_1)), 1e-12)" 1 "mu=(1 - (abs(s_1_1) ^ 2))  / ( abs((s_2_2 - (delta * conj(s_1_1)))) + abs(s_1_2 * s_2_1) )" 1>
  <SpicePar SpicePar1 1 -156 163 -29 16 0 0 "sw_stat_global=1" 1 "sw_stat_mismatch=1" 1 "fnoicor=1" 1>
  <.CUSTOMSIM CUSTOM1 1 1377 -281 0 31 0 0 "cd /foss/designs/LNA/BuildValidation/CMOS_LNA/\nshell mkdir ./Schematic/LNA/Testing/LNA_Testing_S_Parameters_MC/\n\nlet idx = 0\nlet max_runs = 101\n\nunset appendwrite\nset wr_vecnames\nset wr_singlescale\n\nwhile idx <= max_runs\n  reset\n\n  sp lin 41 100Meg 3G\n\n  wrdata './Schematic/LNA/Testing/LNA_Testing_S_Parameters_MC/mc_sp_data.csv' S_1_1 S_1_2 S_2_1 S_2_2\n\n  if idx = 0\n    set appendwrite\n    unset wr_vecnames\n  end\n\n  let idx = idx + 1\nend\n\nunset appendwrite" 1 "" 0 "" 0>
  <SpiceInclude SpiceInclude1 1 -636 -527 -37 16 0 0 "/foss/pdks/gf180mcuD/libs.tech/ngspice/design.ngspice" 1 "" 0 "" 0 "" 0 "" 0>
  <SpiceLib SpiceLib1 1 -660 -351 -14 16 0 0 "/foss/pdks/gf180mcuD/libs.tech/ngspice/sm141064.ngspice" 1 "bjt_typical" 1>
  <SpiceLib SpiceLib2 1 -660 -261 -14 16 0 0 "/foss/pdks/gf180mcuD/libs.tech/ngspice/sm141064.ngspice" 1 "cap_mim" 1>
  <SpiceLib SpiceLib3 1 -660 -171 -14 16 0 0 "/foss/pdks/gf180mcuD/libs.tech/ngspice/sm141064.ngspice" 1 "mimcap_typical" 1>
  <SpiceLib SpiceLib4 1 -660 -81 -14 16 0 0 "/foss/pdks/gf180mcuD/libs.tech/ngspice/sm141064.ngspice" 1 "res_typical" 1>
  <SpiceLib SpiceLib5 1 -660 -441 -14 16 0 0 "/foss/pdks/gf180mcuD/libs.tech/ngspice/sm141064.ngspice" 1 "typical" 1>
  <SpiceLib SpiceLib6 1 -660 9 -14 16 0 0 "/foss/pdks/gf180mcuD/libs.tech/ngspice/sm141064.ngspice" 1 "diode_typical" 1>
  <Vdc V3 1 600 0 18 -26 0 1 "3 V" 1>
  <Idc I2 1 110 -260 -77 -26 0 3 "16 uA" 1>
</Components>
<Wires>
  <290 -190 410 -190 "" 0 0 0 "">
  <380 -140 410 -140 "" 0 0 0 "">
  <190 -190 230 -190 "" 0 0 0 "">
  <190 -190 190 -140 "" 0 0 0 "">
  <490 -310 590 -310 "" 0 0 0 "">
  <490 -310 490 -230 "" 0 0 0 "">
  <590 -310 590 -270 "" 0 0 0 "">
  <570 -190 590 -190 "" 0 0 0 "">
  <590 -210 590 -190 "" 0 0 0 "">
  <700 -140 700 -120 "" 0 0 0 "">
  <660 -140 700 -140 "" 0 0 0 "">
  <570 -140 600 -140 "" 0 0 0 "">
  <190 -140 230 -140 "" 0 0 0 "">
  <190 -140 190 -120 "" 0 0 0 "">
  <290 -140 320 -140 "" 0 0 0 "">
  <110 -90 410 -90 "" 0 0 0 "">
  <110 -230 110 -90 "" 0 0 0 "">
  <-20 -310 -20 -290 "" 0 0 0 "">
  <-20 -310 110 -310 "" 0 0 0 "">
  <110 -310 490 -310 "" 0 0 0 "">
  <110 -310 110 -290 "" 0 0 0 "">
  <-20 -230 -20 -210 "" 0 0 0 "">
  <570 -50 600 -50 "" 0 0 0 "">
  <600 -50 600 -30 "" 0 0 0 "">
  <570 -90 570 -90 "Bias" 600 -80 0 "">
</Wires>
<Diagrams>
</Diagrams>
<Paintings>
  <Text 1157 -371 20 #ff0000 10 "You need to update the file path in this \nNutmeg block to get the CSV to export!">
</Paintings>
