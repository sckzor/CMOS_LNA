GDS_DIR := LNA
SCH_DIR := ../Schematic
PDK_DIR := /foss/pdks/gf180mcuD

validate: drc lvs

drc: $(GDS_DIR)/LNA.klay.gds $(GDS_DIR)/LNA.klay.klib $(GDS_DIR)/LNA.klay.lyrdb
	klayout -b -r $(PDK_DIR)/libs.tech/klayout/tech/drc/gf180mcu.drc -rd input=$(GDS_DIR)/LNA.klay.gds -rd report=LNA_auto.klay.lyrdb -rd decks="all,-density"

lvs: output-buffer-lvs input-buffer-lvs gain-stage-lvs reference-lvs

output-buffer-lvs: $(GDS_DIR)/LNA.klay.gds $(GDS_DIR)/LNA.klay.klib $(GDS_DIR)/LNA.klay.lyrdb
	klayout -b -r $(PDK_DIR)/libs.tech/klayout/tech/lvs/gf180mcu.lvs \
	  -rd input=$(GDS_DIR)/LNA.klay.gds \
	  -rd topcell=OutputBuffer \
	  -rd schematic=$(SCH_DIR)/Output\ Buffer/netlist_lvs_pass.cir \
	  -rd report=OutputBuffer_lvs.lvsdb \
	  -rd target_netlist=extracted_netlist.cir \
	  -rd schematic_simplify=true \
	  -rd combine=true \
	  -rd metal_top=11K \
	  -rd metal_level=5LM \
	  -rd mim_option=B | tee /tmp/lvs_output.txt
	if grep -Fq "search_string" file.txt; then \
	  echo "Output Buffer LVS Succeeded!" > $(GDS_CIR)/lvs_results.txt \
	else \ 
	  echo "false" \
	fi

	cat /tmp/lvs_output.txt | grep "Con

input-buffer-lvs: $(GDS_DIR)/LNA.klay.gds $(GDS_DIR)/LNA.klay.klib $(GDS_DIR)/LNA.klay.lyrdb
	klayout -b -r $(PDK_DIR)/libs.tech/klayout/tech/lvs/gf180mcu.lvs \
	  -rd input=$(GDS_DIR)/LNA.klay.gds \
	  -rd topcell=InputBuffer \
	  -rd schematic=$(SCH_DIR)/Input\ Buffer/netlist_lvs_pass.cir \
	  -rd report=InputBuffer_lvs.lvsdb \
	  -rd target_netlist=extracted_netlist.cir \
	  -rd schematic_simplify=true \
	  -rd combine=true \
	  -rd metal_top=11K \
	  -rd metal_level=5LM \
	  -rd mim_option=B

gain-stage-lvs: $(GDS_DIR)/LNA.klay.gds $(GDS_DIR)/LNA.klay.klib $(GDS_DIR)/LNA.klay.lyrdb
	klayout -b -r $(PDK_DIR)/libs.tech/klayout/tech/lvs/gf180mcu.lvs \
	  -rd input=$(GDS_DIR)/LNA.klay.gds \
	  -rd topcell=GainStage \
	  -rd schematic=$(SCH_DIR)/Gain\ Stage/netlist_lvs_pass.cir \
	  -rd report=GainStage_lvs.lvsdb \
	  -rd target_netlist=extracted_netlist.cir \
	  -rd schematic_simplify=true \
	  -rd combine=true \
	  -rd metal_top=11K \
	  -rd metal_level=5LM \
	  -rd mim_option=B
	  
reference-lvs: $(GDS_DIR)/LNA.klay.gds $(GDS_DIR)/LNA.klay.klib $(GDS_DIR)/LNA.klay.lyrdb
	klayout -b -r $(PDK_DIR)/libs.tech/klayout/tech/lvs/gf180mcu.lvs \
	  -rd input=$(GDS_DIR)/LNA.klay.gds \
	  -rd topcell=Reference \
	  -rd schematic=$(SCH_DIR)/Reference/netlist_lvs_pass.cir \
	  -rd report=Reference_lvs.lvsdb \
	  -rd target_netlist=extracted_netlist.cir \
	  -rd schematic_simplify=true \
	  -rd schematic_translate=true \
	  -rd combine=true \
	  -rd metal_top=11K \
	  -rd metal_level=5LM \
	  -rd mim_option=B
	  
	  
pex:
	kpex --pdk gf180mcuD --magic --magicrc gf180mcuD.magicrc.custom --magic_pre_flatten  --magic_mode RC --gds $(GDS_DIR)/LNA.klay.gds
