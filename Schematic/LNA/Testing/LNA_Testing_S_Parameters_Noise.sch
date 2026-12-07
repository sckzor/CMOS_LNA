<Qucs Schematic 26.1.1>
<Properties>
  <View=-675,-190,1597,1080,0.693753,0,0>
  <Grid=10,10,1>
  <DataSet=LNA_Testing_S_Parameters_Noise.dat>
  <DataDisplay=LNA_Testing_S_Parameters_Noise.dpl>
  <OpenDisplay=0>
  <Script=LNA_Testing_S_Parameters_Noise.m>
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
  <SpiceInclude SpiceInclude1 1 -616 -547 -37 16 0 0 "/foss/pdks/gf180mcuD/libs.tech/ngspice/design.ngspice" 1 "" 0 "" 0 "" 0 "" 0>
  <.FFT FFT1 0 -526 143 0 50 0 0 "10GHz" 1 "1MHz" 1 "hanning" 1 "2" 0 "0" 0 "yes" 0>
  <SpiceLib SpiceLib1 1 -640 -371 -14 16 0 0 "/foss/pdks/gf180mcuD/libs.tech/ngspice/sm141064.ngspice" 1 "bjt_typical" 1>
  <SpiceLib SpiceLib2 1 -640 -281 -14 16 0 0 "/foss/pdks/gf180mcuD/libs.tech/ngspice/sm141064.ngspice" 1 "cap_mim" 1>
  <SpiceLib SpiceLib3 1 -640 -191 -14 16 0 0 "/foss/pdks/gf180mcuD/libs.tech/ngspice/sm141064.ngspice" 1 "mimcap_typical" 1>
  <SpiceLib SpiceLib4 1 -640 -101 -14 16 0 0 "/foss/pdks/gf180mcuD/libs.tech/ngspice/sm141064.ngspice" 1 "res_typical" 1>
  <.SP SP1 0 -356 143 0 50 0 0 "lin" 1 "1 MHz" 1 "5 GHz" 1 "200" 1 "yes" 0 "1" 0 "2" 0 "no" 0 "no" 0>
  <Vdc V1 1 260 -190 -26 -56 1 0 "1.2 V" 1>
  <GND * 1 190 -120 0 0 0 0>
  <C C1 1 430 -140 -26 17 0 0 "10 pF" 1 "" 0 "neutral" 0>
  <Idc I1 1 670 -240 18 -26 1 3 "20 uA" 1>
  <GND * 1 780 -60 0 0 0 0>
  <C C2 1 710 -140 -26 17 1 2 "10 pF" 1 "" 0 "neutral" 0>
  <Vdc V2 1 -20 -260 -84 -26 1 1 "3.3 V" 1>
  <.DC DC1 1 -660 310 0 31 0 0 "26.85" 0 "0.001" 0 "1 pA" 0 "1 uV" 0 "no" 0 "150" 0 "no" 0 "none" 0 "CroutLU" 0>
  <GND * 1 -20 -210 0 0 0 0>
  <GND * 1 680 30 0 0 0 0>
  <SpiceLib SpiceLib5 1 -640 -461 -14 16 0 0 "/foss/pdks/gf180mcuD/libs.tech/ngspice/sm141064.ngspice" 1 "typical" 1>
  <Sub SUB1 1 570 -140 -26 195 0 0 "Schematic/LNA/LNA.sch" 0>
  <SpiceLib SpiceLib6 1 -640 -11 -14 16 0 0 "/foss/pdks/gf180mcuD/libs.tech/ngspice/sm141064.ngspice" 1 "diode_typical" 1>
  <Vac V4 1 260 -140 -26 18 0 0 "0.001 V" 1 "1 kHz" 0 "0" 0 "0" 0 "0" 0 "0" 0>
  <R R1 1 780 -90 15 -26 0 1 "50 Ohm" 1 "26.85" 0 "0.0" 0 "0.0" 0 "26.85" 0 "US" 0>
  <R R2 1 340 -140 -26 -53 0 2 "50 Ohm" 1 "26.85" 0 "0.0" 0 "0.0" 0 "26.85" 0 "US" 0>
  <NutmegEq NutmegEq1 1 100 200 -31 16 0 0 "NOISE1" 1 "Av=onoise_spectrum / inoise_spectrum" 1 "NF_dB=10*log10((onoise_spectrum^2) / ((Av^2) * 4 * 1.380649e-23 * 290 * 50))" 1 "inoise_nV=inoise_spectrum * 1e9" 1>
  <SpicePar SpicePar1 1 -156 163 -29 16 0 0 "sw_stat_global=0" 1 "sw_stat_mismatch=0" 1 "fnoicor=0" 1>
  <.NOISE NOISE1 1 -920 150 0 50 0 0 "lin" 1 "1 Hz" 1 "5 GHz" 1 "100" 1 "v(out)" 1 "V4" 1 "1" 0>
  <Idc I2 1 110 -260 -77 -26 0 3 "20 uA" 1>
  <Vdc V3 1 680 0 18 -26 0 1 "3.3 V" 1>
</Components>
<Wires>
  <290 -190 490 -190 "" 0 0 0 "">
  <460 -140 490 -140 "" 0 0 0 "">
  <190 -190 230 -190 "" 0 0 0 "">
  <190 -190 190 -140 "" 0 0 0 "">
  <570 -310 670 -310 "" 0 0 0 "">
  <570 -310 570 -230 "" 0 0 0 "">
  <670 -310 670 -270 "" 0 0 0 "">
  <650 -190 670 -190 "" 0 0 0 "">
  <670 -210 670 -190 "" 0 0 0 "">
  <780 -140 780 -120 "out" 810 -170 1 "">
  <740 -140 780 -140 "" 0 0 0 "">
  <650 -140 680 -140 "" 0 0 0 "">
  <190 -140 230 -140 "" 0 0 0 "">
  <190 -140 190 -120 "" 0 0 0 "">
  <290 -140 310 -140 "" 0 0 0 "">
  <110 -90 490 -90 "" 0 0 0 "">
  <110 -230 110 -90 "" 0 0 0 "">
  <-20 -310 -20 -290 "" 0 0 0 "">
  <-20 -310 110 -310 "" 0 0 0 "">
  <110 -310 110 -290 "" 0 0 0 "">
  <-20 -230 -20 -210 "" 0 0 0 "">
  <650 -50 680 -50 "" 0 0 0 "">
  <680 -50 680 -30 "" 0 0 0 "">
  <110 -310 570 -310 "" 0 0 0 "">
  <370 -140 400 -140 "" 0 0 0 "">
</Wires>
<Diagrams>
  <Rect 290 570 240 160 3 #c0c0c0 1 00 1 0 1e+09 5e+09 1 -0.910388 5 10.0143 1 -1 1 1 315 0 225 1 0 0 "" "" "">
	<"ngspice/ac.inoise_spectrum" #0000ff 0 3 0 0 0>
  </Rect>
  <Rect 640 560 240 160 3 #c0c0c0 1 00 1 0 1e+09 5e+09 1 -4.52482e-08 2e-07 5.08654e-07 1 -1 1 1 315 0 225 1 0 0 "" "" "">
	<"ngspice/ac.onoise_spectrum" #0000ff 1 3 0 0 0>
  </Rect>
  <Rect 20 1184 851 534 3 #c0c0c0 1 00 0 5e+08 5e+08 5e+09 0 0 2 20 1 -1 0.2 1 315 0 225 1 0 0 "" "" "">
	<"ngspice/ac.nf_db" #ff0000 0 3 0 0 0>
  </Rect>
  <Rect 1090 1032 1232 702 3 #c0c0c0 1 00 0 2e+08 1e+09 5e+09 0 0 2 30 1 -1 0.2 1 315 0 225 1 0 0 "" "" "">
	<"ngspice/ac.inoise_nv" #ff0000 0 3 0 0 0>
  </Rect>
</Diagrams>
<Paintings>
</Paintings>
