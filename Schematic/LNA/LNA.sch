<Qucs Schematic 26.1.1>
<Properties>
  <View=-3096,-610,955,1107,0.648827,570,0>
  <Grid=10,10,1>
  <DataSet=LNA.dat>
  <DataDisplay=LNA.dpl>
  <OpenDisplay=0>
  <Script=LNAMkIII_LVS.m>
  <RunScript=0>
  <showFrame=0>
  <FrameText0=Title>
  <FrameText1=Drawn By:>
  <FrameText2=Date:>
  <FrameText3=Revision:>
</Properties>
<Symbol>
  <.ID 0 144 SUB>
  <.PortSym -80 0 1 0 Input>
  <.PortSym -80 -50 2 0 BandGap>
  <.PortSym 0 -90 3 270 VDD>
  <.PortSym 80 0 4 180 Output>
  <Line -70 -80 140 0 #000080 2 1>
  <Line 70 -80 0 200 #000080 2 1>
  <Line -70 120 140 0 #000080 2 1>
  <Line -70 -80 0 200 #000080 2 1>
  <Text -20 -80 12 #000000 0 "VDD">
  <Text -60 -10 12 #000000 0 "Input">
  <Text 10 -10 12 #000000 0 "Output">
  <Line 0 -90 0 10 #000080 2 1>
  <Line 70 0 10 0 #000080 2 1>
  <Line -80 -50 10 0 #000080 2 1>
  <Line -80 0 10 0 #000080 2 1>
  <Text -60 -60 12 #000000 0 "BandGap">
  <Text 30 -60 12 #000000 0 "I_{bias}">
  <Line 70 -50 10 0 #000080 2 1>
  <.PortSym 80 50 6 180 1V7>
  <Line 70 50 10 0 #000080 2 1>
  <Text -60 40 12 #000000 0 "I_{trim}">
  <Line -80 50 10 0 #000080 2 1>
  <Text 30 40 12 #000000 0 "1V7">
  <.PortSym -80 50 7 0 Itrim>
  <.PortSym 80 -50 5 180 Ibias>
  <.PortSym 80 90 8 180 Vbias>
  <Line 70 90 10 0 #000080 2 1>
  <Text 20 80 12 #000000 0 "Vbias">
</Symbol>
<Components>
  <Port Input 1 -1110 180 -23 12 0 0 "1" 1 "analog" 0>
  <Port BandGap 1 -1520 20 4 -50 0 2 "2" 1 "analog" 0>
  <Port VDD 1 -1670 -270 -72 -23 0 3 "3" 1 "analog" 0>
  <Port Output 1 30 180 4 -50 0 2 "4" 1 "analog" 0>
  <Port 1V7 1 -1330 430 -23 12 0 0 "6" 1 "analog" 0>
  <Port Itrim 1 -1840 40 -72 -23 0 3 "7" 1 "analog" 0>
  <Port Ibias 1 -1840 -30 -72 -23 0 3 "5" 1 "analog" 0>
  <Sub SUB15 1 -970 180 -26 155 0 0 "Schematic/Input Buffer/InputBuffer.sch" 0>
  <Sub SUB16 1 -1670 20 -26 155 0 0 "Schematic/Reference/Reference.sch" 0>
  <Sub SUB6 1 -630 150 -26 312 0 0 "./Schematic/Gain Stage/GainStage.sch" 0>
  <Sub SUB14 1 -360 150 -26 312 0 0 "./Schematic/Gain Stage/GainStage.sch" 0>
  <Sub SUB8 1 -100 170 -26 172 0 0 "./Schematic/Output Buffer/OutputBuffer.sch" 0>
  <Port Vbias 1 -1080 -170 -23 12 0 0 "8" 1 "analog" 0>
</Components>
<Wires>
  <-770 130 -710 130 "" 0 0 0 "">
  <-460 130 -440 130 "" 0 0 0 "">
  <-280 230 -260 230 "" 0 0 0 "">
  <-770 -40 -770 130 "" 0 0 0 "">
  <-460 -40 -460 130 "" 0 0 0 "">
  <-260 230 -260 430 "" 0 0 0 "">
  <-530 230 -530 430 "" 0 0 0 "">
  <-550 230 -530 230 "" 0 0 0 "">
  <-360 -240 -100 -240 "" 0 0 0 "">
  <-360 -240 -360 90 "" 0 0 0 "">
  <-100 -240 -100 90 "" 0 0 0 "">
  <-630 -240 -630 90 "" 0 0 0 "">
  <-530 -170 -530 130 "" 0 0 0 "">
  <-550 130 -530 130 "" 0 0 0 "">
  <-280 130 -260 130 "" 0 0 0 "">
  <-20 180 30 180 "" 0 0 0 "">
  <-630 -240 -360 -240 "" 0 0 0 "">
  <-770 -40 -460 -40 "" 0 0 0 "">
  <-530 -170 -260 -170 "" 0 0 0 "">
  <-550 180 -440 180 "" 0 0 0 "">
  <-530 430 -260 430 "" 0 0 0 "">
  <-890 180 -710 180 "" 0 0 0 "">
  <-280 180 -180 180 "" 0 0 0 "">
  <-1110 180 -1050 180 "" 0 0 0 "">
  <-970 -240 -970 90 "" 0 0 0 "">
  <-1080 130 -1050 130 "" 0 0 0 "">
  <-1080 -40 -1080 130 "" 0 0 0 "">
  <-890 130 -840 130 "" 0 0 0 "">
  <-890 230 -840 230 "" 0 0 0 "">
  <-840 230 -840 430 "" 0 0 0 "">
  <-840 130 -840 230 "" 0 0 0 "">
  <-970 -240 -630 -240 "" 0 0 0 "">
  <-1080 -40 -770 -40 "" 0 0 0 "">
  <-840 430 -530 430 "" 0 0 0 "">
  <-1570 20 -1520 20 "" 0 0 0 "">
  <-260 -170 -260 130 "" 0 0 0 "">
  <-1670 -270 -1670 -240 "" 0 0 0 "">
  <-1300 430 -840 430 "" 0 0 0 "">
  <-1570 -40 -1080 -40 "" 0 0 0 "">
  <-1330 430 -1300 430 "" 0 0 0 "">
  <-1840 50 -1770 50 "" 0 0 0 "">
  <-1840 40 -1840 50 "" 0 0 0 "">
  <-1840 -10 -1770 -10 "" 0 0 0 "">
  <-1840 -30 -1840 -10 "" 0 0 0 "">
  <-1670 -240 -970 -240 "" 0 0 0 "">
  <-1670 -240 -1670 -70 "" 0 0 0 "">
  <-1570 80 -1300 80 "" 0 0 0 "">
  <-1300 80 -1300 430 "" 0 0 0 "">
  <-1080 -170 -530 -170 "" 0 0 0 "">
</Wires>
<Diagrams>
</Diagrams>
<Paintings>
  <Text -1050 290 12 #000000 0 "Input Buffer Amplifier">
  <Text -690 270 12 #000000 0 "Gain Stage">
  <Text -420 270 12 #000000 0 "Gain Stage">
  <Text -70 60 12 #000000 0 "Output Buffer Amplifier">
  <Text -1550 260 12 #000000 0 "Reference Bias Generator">
  <Text -1480 10 12 #ff0000 0 "Provided By Harness \nBand Gap Reference">
  <Text -1650 -290 12 #ff0000 0 "Provided By Harness \nVoltage Rail">
  <Text 20 110 12 #ff0000 0 "Pad Ring Pin">
  <Text -1150 230 12 #ff0000 0 "Pad Ring Pin">
  <Text -2030 -50 12 #ff0000 0 "Provided By \nHarness iDAC">
  <Text -2030 10 12 #ff0000 0 "Provided By \nHarness iDAC">
  <Text -1250 -180 12 #ff0000 0 "Provided By \nHarness vDAC">
</Paintings>
