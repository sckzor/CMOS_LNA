<Qucs Schematic 26.1.1>
<Properties>
  <View=-1566,-273,728,1009,0.687117,0,0>
  <Grid=10,10,1>
  <DataSet=LNA_Layout.dat>
  <DataDisplay=LNA_Layout.dpl>
  <OpenDisplay=0>
  <Script=LNA_Layout.m>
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
  <Text -60 40 12 #000000 0 "I_{trim}">
  <Line -80 50 10 0 #000080 2 1>
  <.PortSym -80 50 7 0 Itrim>
  <.PortSym 80 -50 5 180 Ibias>
  <.PortSym 80 90 8 180 Vbias>
  <Line 70 90 10 0 #000080 2 1>
  <Text 20 80 12 #000000 0 "Vbias">
</Symbol>
<Components>
  <Port Input 1 350 220 4 12 1 2 "1" 1 "analog" 0>
  <Port BandGap 1 160 400 4 12 1 2 "2" 1 "analog" 0>
  <Port VDD 1 160 340 4 12 1 2 "3" 1 "analog" 0>
  <Port Output 1 -460 160 -23 12 0 0 "4" 1 "analog" 0>
  <Port Itrim 1 -180 280 -23 12 0 0 "7" 1 "analog" 0>
  <Port Ibias 1 -180 460 -23 12 0 0 "5" 1 "analog" 0>
  <Port Vbias 1 -180 400 -23 12 0 0 "8" 1 "analog" 0>
  <GND * 1 20 510 0 0 0 0>
  <GND * 1 -90 340 0 0 0 3>
  <SPICE X1 1 20 280 -26 -239 0 0 "/foss/designs/LNA/MkIV/Layout/output/TOP_fixed.pex.spice" 1 "_netInputBuffer,_netTbias,_netOutput,_netGainStage2,_netGainStage1,_netInput,_netiDAC2,_netDiv,_netGND,_netVDD,_netvDAC,_netBandGap,_netiDAC1" 0 "yes" 0 "none" 0 "" 0>
  <GND * 1 -330 240 0 0 0 0>
  <C C1 1 -330 210 17 -26 0 1 "2.2 pF" 1 "" 0 "neutral" 0>
  <GND * 1 270 300 0 0 0 0>
  <C C2 1 270 270 17 -26 0 1 "2.2 pF" 1 "" 0 "neutral" 0>
</Components>
<Wires>
  <50 340 160 340 "" 0 0 0 "">
  <-180 280 -10 280 "" 0 0 0 "">
  <-180 460 -10 460 "" 0 0 0 "">
  <50 400 160 400 "" 0 0 0 "">
  <-180 400 -10 400 "" 0 0 0 "">
  <-90 340 -10 340 "" 0 0 0 "">
  <20 490 20 510 "" 0 0 0 "">
  <50 220 270 220 "" 0 0 0 "">
  <-460 160 -330 160 "" 0 0 0 "">
  <-330 160 -10 160 "" 0 0 0 "">
  <-330 160 -330 180 "" 0 0 0 "">
  <270 220 350 220 "" 0 0 0 "">
  <270 220 270 240 "" 0 0 0 "">
</Wires>
<Diagrams>
</Diagrams>
<Paintings>
</Paintings>
