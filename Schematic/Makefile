TEST_DIR := LNA/Testing

default:
	echo "You need to specify a mode (validate-sch, validate-lay or lvs-net-gen)"

images:
	mkdir -p ../Images/Schematic
	cp $(TEST_DIR)/LNA_Testing_S_Parameters_corners/s_parameters_corners.svg ../Images/Schematic/
	cp $(TEST_DIR)/LNA_Testing_S_Parameters_corners/s_parameters_smith.svg ../Images/Schematic/
	cp $(TEST_DIR)/LNA_Testing_S_Parameters_corners/noise_figure_corners.svg ../Images/Schematic/
	cp $(TEST_DIR)/LNA_Testing_S_Parameters_MC/mc_sp_data.svg ../Images/Schematic/
	cp $(TEST_DIR)/LNA_Testing_Temp_corners/temp_corners.svg ../Images/Schematic/
	cp $(TEST_DIR)/LNA_Testing_Power_corners/power_corners.svg ../Images/Schematic/
	cp $(TEST_DIR)/LNA_Testing_Supply_corners/supply_corners.svg ../Images/Schematic/
	cp $(TEST_DIR)/LNA_Testing_Compression_corners/compression_corners.svg ../Images/Schematic/
	cp $(TEST_DIR)/LNA_Testing_Linearity_corners/linearity_corners.svg ../Images/Schematic/

	mkdir -p ../Images/Layout
	cp $(TEST_DIR)/LNA_Layout_Testing_S_Parameters_corners/s_parameters_corners.svg ../Images/Layout/
	cp $(TEST_DIR)/LNA_Layout_Testing_S_Parameters_corners/s_parameters_smith.svg ../Images/Layout/
	cp $(TEST_DIR)/LNA_Layout_Testing_S_Parameters_corners/noise_figure_corners.svg ../Images/Layout/
	cp $(TEST_DIR)/LNA_Layout_Testing_S_Parameters_MC/mc_sp_data.svg ../Images/Layout/
	cp $(TEST_DIR)/LNA_Layout_Testing_Temp_corners/temp_corners.svg ../Images/Layout/
	cp $(TEST_DIR)/LNA_Layout_Testing_Power_corners/power_corners.svg ../Images/Layout/
	cp $(TEST_DIR)/LNA_Layout_Testing_Supply_corners/supply_corners.svg ../Images/Layout/
	cp $(TEST_DIR)/LNA_Layout_Testing_Compression_corners/compression_corners.svg ../Images/Layout/
	cp $(TEST_DIR)/LNA_Layout_Testing_Linearity_corners/linearity_corners.svg ../Images/Layout/

validate-sch: s-parameters temp power supply compression linearity s-parameters-mc
	
s-parameters: $(TEST_DIR)/Corner_Simulation.py $(TEST_DIR)/LNA_Testing_S_Parameters.sch $(TEST_DIR)/S_Parameter_Plot.py
	python3 $(TEST_DIR)/Corner_Simulation.py -d ../ $(TEST_DIR)/LNA_Testing_S_Parameters.sch 
	python3 $(TEST_DIR)/S_Parameter_Plot.py $(TEST_DIR)/LNA_Testing_S_Parameters_corners/
	python3 $(TEST_DIR)/S_Parameter_Smith_Plot.py $(TEST_DIR)/LNA_Testing_S_Parameters_corners/
	python3 $(TEST_DIR)/Noise_Plot.py $(TEST_DIR)/LNA_Testing_S_Parameters_corners/
	
temp:  $(TEST_DIR)/Corner_Simulation.py $(TEST_DIR)/LNA_Testing_Temp.sch $(TEST_DIR)/Temp_Plot.py
	python3 $(TEST_DIR)/Corner_Simulation.py -d ../ $(TEST_DIR)/LNA_Testing_Temp.sch 
	python3 $(TEST_DIR)/Temp_Plot.py $(TEST_DIR)/LNA_Testing_Temp_corners/
	
power:  $(TEST_DIR)/Corner_Simulation.py $(TEST_DIR)/LNA_Testing_Power.sch $(TEST_DIR)/Power_Plot.py
	python3 $(TEST_DIR)/Corner_Simulation.py -d ../ $(TEST_DIR)/LNA_Testing_Power.sch 
	python3 $(TEST_DIR)/Power_Plot.py $(TEST_DIR)/LNA_Testing_Power_corners/
	
supply:  $(TEST_DIR)/Corner_Simulation.py $(TEST_DIR)/LNA_Testing_Supply.sch $(TEST_DIR)/Supply_Plot.py
	python3 $(TEST_DIR)/Corner_Simulation.py -d ../ $(TEST_DIR)/LNA_Testing_Supply.sch 
	python3 $(TEST_DIR)/Supply_Plot.py $(TEST_DIR)/LNA_Testing_Supply_corners/
	
compression:  $(TEST_DIR)/Corner_Simulation.py $(TEST_DIR)/LNA_Testing_Compression.sch $(TEST_DIR)/Compression_Plot.py
	python3 $(TEST_DIR)/Corner_Simulation.py -d ../ $(TEST_DIR)/LNA_Testing_Compression.sch 
	python3 $(TEST_DIR)/Compression_Plot.py $(TEST_DIR)/LNA_Testing_Compression_corners/
	
linearity:  $(TEST_DIR)/Corner_Simulation.py $(TEST_DIR)/LNA_Testing_Linearity.sch $(TEST_DIR)/Linearity_Plot.py
	python3 $(TEST_DIR)/Corner_Simulation.py -d ../ $(TEST_DIR)/LNA_Testing_Linearity.sch 
	python3 $(TEST_DIR)/Linearity_Plot.py $(TEST_DIR)/LNA_Testing_Linearity_corners/
	
s-parameters-mc: $(TEST_DIR)/Corner_Simulation.py $(TEST_DIR)/LNA_Testing_S_Parameters_MC.sch $(TEST_DIR)/S_Parameter_MC_Plot.py
	cd .. && qucs-s -n -i Schematic/$(TEST_DIR)/LNA_Testing_S_Parameters_MC.sch -o Schematic/$(TEST_DIR)/LNA_Testing_S_Parameters_MC/LNA_Testing_S_Parameters_MC.dat.ngspice --ngspice --run
	python3 $(TEST_DIR)/S_Parameter_MC_Plot.py $(TEST_DIR)/LNA_Testing_S_Parameters_MC/mc_sp_data.csv

validate-lay: s-parameters-lay temp-lay power-lay supply-lay compression-lay linearity-lay s-parameters-mc-lay

s-parameters-lay: $(TEST_DIR)/Corner_Simulation.py $(TEST_DIR)/LNA_Layout_Testing_S_Parameters.sch $(TEST_DIR)/S_Parameter_Plot.py
	python3 $(TEST_DIR)/Corner_Simulation.py -d ../ $(TEST_DIR)/LNA_Layout_Testing_S_Parameters.sch 
	python3 $(TEST_DIR)/S_Parameter_Plot.py $(TEST_DIR)/LNA_Layout_Testing_S_Parameters_corners/
	python3 $(TEST_DIR)/S_Parameter_Smith_Plot.py $(TEST_DIR)/LNA_Layout_Testing_S_Parameters_corners/
	python3 $(TEST_DIR)/Noise_Plot.py $(TEST_DIR)/LNA_Layout_Testing_S_Parameters_corners/

temp-lay:  $(TEST_DIR)/Corner_Simulation.py $(TEST_DIR)/LNA_Layout_Testing_Temp.sch $(TEST_DIR)/Temp_Plot.py
	python3 $(TEST_DIR)/Corner_Simulation.py -d ../ $(TEST_DIR)/LNA_Layout_Testing_Temp.sch 
	python3 $(TEST_DIR)/Temp_Plot.py $(TEST_DIR)/LNA_Layout_Testing_Temp_corners/
	
power-lay:  $(TEST_DIR)/Corner_Simulation.py $(TEST_DIR)/LNA_Layout_Testing_Power.sch $(TEST_DIR)/Power_Plot.py
	python3 $(TEST_DIR)/Corner_Simulation.py -d ../ $(TEST_DIR)/LNA_Layout_Testing_Power.sch 
	python3 $(TEST_DIR)/Power_Plot.py $(TEST_DIR)/LNA_Layout_Testing_Power_corners/
	
supply-lay:  $(TEST_DIR)/Corner_Simulation.py $(TEST_DIR)/LNA_Layout_Testing_Supply.sch $(TEST_DIR)/Supply_Plot.py
	python3 $(TEST_DIR)/Corner_Simulation.py -d ../ $(TEST_DIR)/LNA_Layout_Testing_Supply.sch 
	python3 $(TEST_DIR)/Supply_Plot.py $(TEST_DIR)/LNA_Layout_Testing_Supply_corners/
	
compression-lay:  $(TEST_DIR)/Corner_Simulation.py $(TEST_DIR)/LNA_Layout_Testing_Compression.sch $(TEST_DIR)/Compression_Plot.py
	python3 $(TEST_DIR)/Corner_Simulation.py -d ../ $(TEST_DIR)/LNA_Layout_Testing_Compression.sch 
	python3 $(TEST_DIR)/Compression_Plot.py $(TEST_DIR)/LNA_Layout_Testing_Compression_corners/
	
linearity-lay:  $(TEST_DIR)/Corner_Simulation.py $(TEST_DIR)/LNA_Layout_Testing_Linearity.sch $(TEST_DIR)/Linearity_Plot.py
	python3 $(TEST_DIR)/Corner_Simulation.py -d ../ $(TEST_DIR)/LNA_Layout_Testing_Linearity.sch 
	python3 $(TEST_DIR)/Linearity_Plot.py $(TEST_DIR)/LNA_Layout_Testing_Linearity_corners/
	
s-parameters-mc-lay: $(TEST_DIR)/Corner_Simulation.py $(TEST_DIR)/LNA_Layout_Testing_S_Parameters_MC.sch $(TEST_DIR)/S_Parameter_MC_Plot.py
	mkdir -p $(TEST_DIR)/LNA_Layout_Testing_S_Parameters_MC/
	cd .. && qucs-s -n -i Schematic/$(TEST_DIR)/LNA_Layout_Testing_S_Parameters_MC.sch -o Schematic/$(TEST_DIR)/LNA_Layout_Testing_S_Parameters_MC/LNA_Layout_Testing_S_Parameters_MC.dat.ngspice --ngspice --run
	python3 $(TEST_DIR)/S_Parameter_MC_Plot.py $(TEST_DIR)/LNA_Layout_Testing_S_Parameters_MC/mc_sp_data.csv
	

lvs-net-gen: 
	mkdir -p Netlists
	cd .. && qucs-s -n -i Schematic/Input\ Buffer/InputBuffer_LVS_SS.sch -o Schematic/Input\ Buffer/netlist.cir --ngspice
	python3 fix_netlist.py -i Input\ Buffer/netlist.cir -o Netlists/input_buffer_netlist.cir -n InputBuffer
	
	cd .. && qucs-s -n -i Schematic/Output\ Buffer/OutputBuffer_LVS_SS.sch -o Schematic/Output\ Buffer/netlist.cir --ngspice
	python3 fix_netlist.py -i Output\ Buffer/netlist.cir -o Netlists/output_buffer_netlist.cir -n OutputBuffer
	
	cd .. && qucs-s -n -i Schematic/Gain\ Stage/GainStage_LVS_SS.sch -o Schematic/Gain\ Stage/netlist.cir --ngspice
	python3 fix_netlist.py -i Gain\ Stage/netlist.cir -o Netlists/gain_stage_netlist.cir -n GainStage

	cd .. && qucs-s -n -i Schematic/Reference/Reference_LVS_SS.sch -o Schematic/Reference/netlist.cir --ngspice
	python3 fix_netlist.py -i Reference/netlist.cir -o Netlists/reference_netlist.cir -n Reference
