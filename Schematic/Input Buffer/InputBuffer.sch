<Qucs Schematic 26.1.1>
<Properties>
  <View=-589,-322,1076,574,0.983227,61,0>
  <Grid=10,10,1>
  <DataSet=InputBuffer.dat>
  <DataDisplay=InputBuffer.dpl>
  <OpenDisplay=0>
  <Script=InputBufferMkI.m>
  <RunScript=0>
  <showFrame=0>
  <FrameText0=Title>
  <FrameText1=Drawn By:>
  <FrameText2=Date:>
  <FrameText3=Revision:>
</Properties>
<Symbol>
  <.ID -20 94 SUB>
  <.PortSym 0 -90 1 270 VDD>
  <.PortSym -80 0 2 0 Input>
  <.PortSym 80 -50 3 180 Bias>
  <.PortSym 80 50 4 180 Com>
  <.PortSym -80 -50 5 0 TBias>
  <Line 0 -90 0 10 #000080 2 1>
  <Line 70 0 10 0 #000080 2 1>
  <Line 80 -50 -10 0 #000080 2 1>
  <Line 70 50 10 0 #000080 2 1>
  <Line -80 -50 10 0 #000080 2 1>
  <Line -70 -80 140 0 #000080 2 1>
  <Line 70 -80 0 160 #000080 2 1>
  <Line -70 80 140 0 #000080 2 1>
  <Line -70 -80 0 160 #000080 2 1>
  <.PortSym 80 0 6 180 Output>
  <Line -80 0 10 0 #000080 2 1>
  <Text -60 -60 12 #000000 0 "TBias">
  <Text -60 -10 12 #000000 0 "Input">
  <Text 10 -10 12 #000000 0 "Output">
  <Text 30 40 12 #000000 0 "Com">
  <Text 30 -60 12 #000000 0 "Bias">
  <Text -20 -80 12 #000000 0 "VDD">
</Symbol>
<Components>
  <GND * 1 120 210 0 0 0 0>
  <GND * 1 80 380 0 0 0 0>
  <Port VDD 1 -130 -190 -72 -23 0 3 "1" 1 "analog" 0>
  <GND * 1 30 370 0 0 0 0>
  <Port Input 1 -270 270 -23 12 0 0 "2" 1 "analog" 0>
  <Port Bias 1 -270 190 -23 12 0 0 "3" 1 "analog" 0>
  <Port Com 1 -330 -20 -23 12 0 0 "4" 1 "analog" 0>
  <Port TBias 1 150 -20 4 -50 0 2 "5" 1 "analog" 0>
  <Port Output 1 150 150 4 -50 0 2 "6" 1 "analog" 0>
  <Sub SUB1 1 -130 -70 -26 135 0 0 "./Schematic/Error Amplifier/ErrorAmplifierPMOS.sch" 0>
  <MOS_SPICE X1 1 80 -70 -26 34 0 0 "X" 1 "4" 1 "pmos" 1 "pfet_03v3 L=0.28u W=10.0u nf=5 ad='int((nf+1)/2) * W/nf * 0.18u' as='int((nf+2)/2) * W/nf * 0.18u' pd='2*int((nf+1)/2) * (W/nf + 0.18u)' ps='2*int((nf+2)/2) * (W/nf + 0.18u)' nrd='0.18u / W' nrs='0.18u / W' sa=0 sb=0 sd=0" 0 "" 0 "" 0 "" 0 "" 0>
  <GND * 1 -170 380 0 0 0 0>
  <GND * 1 -20 110 0 0 0 0>
  <MOS_SPICE X2 1 80 190 -26 34 0 0 "X" 1 "4" 1 "nmos" 1 "nfet_03v3 L=0.28u W=40.00u nf=5 ad='int((nf+1)/2) * W/nf * 0.18u' as='int((nf+2)/2) * W/nf * 0.18u' pd='2*int((nf+1)/2) * (W/nf + 0.18u)' ps='2*int((nf+2)/2) * (W/nf + 0.18u)' nrd='0.18u / W' nrs='0.18u / W' sa=0 sb=0 sd=0" 0 "" 0 "" 0 "" 0 "" 0>
  <C_SPICE C3 1 -170 330 17 -26 0 1 "cap_mim_2f0fF c_width=30u c_length=30u" 0 "" 0 "" 0 "" 0 "" 0 "2" 1 "X" 1>
  <C_SPICE C4 1 -20 60 17 -26 0 1 "cap_mim_2f0fF c_width=30u c_length=30u" 0 "" 0 "" 0 "" 0 "" 0 "2" 1 "X" 1>
  <R_SPICE R2 1 80 350 15 -26 0 1 "ppolyf_u r_width=4u r_length=4u" 0 "" 0 "" 0 "" 0 "" 0 "3" 1 "X" 1>
</Components>
<Wires>
  <80 -150 130 -150 "" 0 0 0 "">
  <100 190 120 190 "" 0 0 0 "">
  <120 190 120 210 "" 0 0 0 "">
  <100 -70 130 -70 "" 0 0 0 "">
  <-260 -70 -210 -70 "" 0 0 0 "">
  <80 150 80 160 "" 0 0 0 "">
  <80 220 80 270 "" 0 0 0 "">
  <-130 -190 -130 -150 "" 0 0 0 "">
  <-50 -20 150 -20 "" 0 0 0 "">
  <-330 -20 -210 -20 "" 0 0 0 "">
  <-270 190 -170 190 "" 0 0 0 "">
  <80 270 80 320 "" 0 0 0 "">
  <-270 270 80 270 "" 0 0 0 "">
  <30 350 50 350 "" 0 0 0 "">
  <30 350 30 370 "" 0 0 0 "">
  <80 -150 80 -100 "" 0 0 0 "">
  <130 -150 130 -70 "" 0 0 0 "">
  <-130 -150 -130 -120 "" 0 0 0 "">
  <80 150 150 150 "" 0 0 0 "">
  <-170 190 -170 300 "" 0 0 0 "">
  <-170 190 50 190 "" 0 0 0 "">
  <-130 -150 80 -150 "" 0 0 0 "">
  <-260 150 80 150 "" 0 0 0 "">
  <-50 -70 -20 -70 "" 0 0 0 "">
  <-260 -70 -260 150 "" 0 0 0 "">
  <80 -40 80 150 "" 0 0 0 "">
  <-170 360 -170 380 "" 0 0 0 "">
  <-20 90 -20 110 "" 0 0 0 "">
  <-20 -70 -20 30 "" 0 0 0 "">
  <50 -70 -20 -70 "" 0 0 0 "">
</Wires>
<Diagrams>
</Diagrams>
<Paintings>
  <Text -210 20 12 #000000 0 "pMOS Error Amplifier">
</Paintings>
