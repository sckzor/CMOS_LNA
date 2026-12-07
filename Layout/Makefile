GDS_DIR := LNA
SCH_DIR := ../Schematic
PDK_DIR := /foss/pdks/gf180mcuD

default:
	echo "You need to specify a mode (validate or pex)"

validate: drc lvs

drc:
	klayout -b -r $(PDK_DIR)/libs.tech/klayout/tech/drc/gf180mcu.drc -rd input=$(GDS_DIR)/LNA.klay.gds -rd report=LNA_auto.klay.lyrdb -rd decks="all,-density" | tee /tmp/drc_output.txt
	
	if grep -Fq "DRC RESULT: SUCCESS" /tmp/drc_output.txt; then \
	  echo "DRC Succeeded!" > $(GDS_DIR)/drc_results.txt;\
	else \
	  echo "DRC Failed!" > $(GDS_DIR)/drc_results.txt;\
	fi
	
	cat $(GDS_DIR)/drc_results.txt;
	  
lvs: 
	klayout -b -r $(PDK_DIR)/libs.tech/klayout/tech/lvs/gf180mcu.lvs \
	  -rd input=$(GDS_DIR)/LNA.klay.gds \
	  -rd topcell=OutputBuffer \
	  -rd schematic="$(SCH_DIR)/Netlists/output_buffer_netlist.cir" \
	  -rd report=OutputBuffer_lvs.lvsdb \
	  -rd target_netlist=extracted_netlist.cir \
	  -rd schematic_simplify=true \
	  -rd schematic_translate=true \
	  -rd combine=true \
	  -rd metal_top=11K \
	  -rd metal_level=5LM \
	  -rd mim_option=B | tee /tmp/lvs_output.txt
	if grep -Fq "INFO : Congratulations! Netlists match." /tmp/lvs_output.txt; then \
	  echo "Output Buffer LVS Succeeded!" > $(GDS_DIR)/lvs_results.txt;\
	else \
	  echo "Output Buffer LVS Failed!" > $(GDS_DIR)/lvs_results.txt;\
	fi
	
	klayout -b -r $(PDK_DIR)/libs.tech/klayout/tech/lvs/gf180mcu.lvs \
	  -rd input=$(GDS_DIR)/LNA.klay.gds \
	  -rd topcell=InputBuffer \
	  -rd schematic="$(SCH_DIR)/Netlists/input_buffer_netlist.cir" \
	  -rd report=InputBuffer_lvs.lvsdb \
	  -rd target_netlist=extracted_netlist.cir \
	  -rd schematic_simplify=true \
	  -rd schematic_translate=true \
	  -rd combine=true \
	  -rd metal_top=11K \
	  -rd metal_level=5LM \
	  -rd mim_option=B | tee /tmp/lvs_output.txt
	if grep -Fq "INFO : Congratulations! Netlists match." /tmp/lvs_output.txt; then \
	  echo "Input Buffer LVS Succeeded!" >> $(GDS_DIR)/lvs_results.txt;\
	else \
	  echo "Input Buffer LVS Failed!" >> $(GDS_DIR)/lvs_results.txt;\
	fi

	klayout -b -r $(PDK_DIR)/libs.tech/klayout/tech/lvs/gf180mcu.lvs \
	  -rd input=$(GDS_DIR)/LNA.klay.gds \
	  -rd topcell=GainStage \
	  -rd schematic="$(SCH_DIR)/Netlists/gain_stage_netlist.cir" \
	  -rd report=GainStage_lvs.lvsdb \
	  -rd target_netlist=extracted_netlist.cir \
	  -rd schematic_simplify=true \
	  -rd schematic_translate=true \
	  -rd combine=true \
	  -rd metal_top=11K \
	  -rd metal_level=5LM \
	  -rd mim_option=B | tee /tmp/lvs_output.txt
	if grep -Fq "INFO : Congratulations! Netlists match." /tmp/lvs_output.txt; then \
	  echo "Gain Stage LVS Succeeded!" >> $(GDS_DIR)/lvs_results.txt;\
	else \
	  echo "Gain Stage LVS Failed!" >> $(GDS_DIR)/lvs_results.txt;\
	fi
	
	klayout -b -r $(PDK_DIR)/libs.tech/klayout/tech/lvs/gf180mcu.lvs \
	  -rd input=$(GDS_DIR)/LNA.klay.gds \
	  -rd topcell=Reference \
	  -rd schematic=$(SCH_DIR)/Netlists/reference_netlist.cir \
	  -rd report=Reference_lvs.lvsdb \
	  -rd target_netlist=extracted_netlist.cir \
	  -rd schematic_simplify=true \
	  -rd schematic_translate=true \
	  -rd combine=true \
	  -rd metal_top=11K \
	  -rd metal_level=5LM \
	  -rd mim_option=B | tee /tmp/lvs_output.txt
	if grep -Fq "INFO : Congratulations! Netlists match." /tmp/lvs_output.txt; then \
	  echo "Reference LVS Succeeded!" >> $(GDS_DIR)/lvs_results.txt;\
	else \
	  echo "Reference LVS Failed!" >> $(GDS_DIR)/lvs_results.txt;\
	fi
	
	cat $(GDS_DIR)/lvs_results.txt;
	  
pex:
	kpex --pdk gf180mcuD --magic --magicrc gf180mcuD.magicrc.custom --magic_pre_flatten  --magic_mode RC --gds $(GDS_DIR)/LNA.klay.gds
	kpex --pdk gf180mcuD --magic --magicrc gf180mcuD.magicrc.custom --magic_pre_flatten  --magic_mode CC --gds $(GDS_DIR)/LNA.klay.gds
	python3 Fix_LNA_BJT.py output/LNA__TOP/magic_RC/TOP.pex.spice --comment -o output/TOP_fixed.pex.spice

