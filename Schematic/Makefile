TEST_DIR := LNA/Testing

default:
	echo "You need to specify a mode (validate-sch, validate-lay or extract)"

extract:

validate: s-parameters temp power supply compression linearity s-parameter-mc

s-parameters: $(TEST_DIR)/Corner_Simulation.py $(TEST_DIR)/LNA_Testing_S_Parameters.sch $(TEST_DIR)/S_Parameter_Plot.py
	python3 $(TEST_DIR)/Corner_Simulation.py -d ../ $(TEST_DIR)/LNA_Testing_S_Parameters.sch 
	python3 $(TEST_DIR)/S_Parameter_Plot.py $(TEST_DIR)/LNA_Testing_S_Parameters_corners/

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
	#python3 $(TEST_DIR)/Corner_Simulation.py -d ../ $(TEST_DIR)/LNA_Testing_Compression.sch 
	python3 $(TEST_DIR)/Compression_Plot.py $(TEST_DIR)/LNA_Testing_Compression_corners/
	
linearity:  $(TEST_DIR)/Corner_Simulation.py $(TEST_DIR)/LNA_Testing_Linearity.sch $(TEST_DIR)/Linearity_Plot.py
	#python3 $(TEST_DIR)/Corner_Simulation.py -d ../ $(TEST_DIR)/LNA_Testing_Linearity.sch 
	python3 $(TEST_DIR)/Linearity_Plot.py $(TEST_DIR)/LNA_Testing_Linearity_corners/
	
s-parameters-mc: $(TEST_DIR)/Corner_Simulation.py $(TEST_DIR)/LNA_Testing_S_Parameters_MC.sch $(TEST_DIR)/S_Parameter_MC_Plot.py
	cd .. && qucs-s -n -i Schematic/$(TEST_DIR)/LNA_Testing_S_Parameters_MC.sch -o Schematic/$(TEST_DIR)/LNA_Testing_S_Parameters_MC/LNA_Testing_S_Parameters_MC.dat.ngspice --ngspice --run
	python3 $(TEST_DIR)/S_Parameter_MC_Plot.py $(TEST_DIR)/LNA_Testing_S_Parameters_MC/mc_sp_data.csv
