# Create Project
create_project lab1 ./ -part xc7z020clg400-1 -force
set_property board_part tul.com.tw:pynq-z2:part0:1.0 [current_project]

# Add files
add_files [ glob ./src/design/* ]
add_files -fileset sim_1 [ glob ./src/sim/* ]
add_files -fileset constrs_1 ./src/lab1.xdc

# Add HDMI IP
set_property ip_repo_paths ./hdmi_tx_ip/ [current_project]
update_ip_catalog

create_ip -name hdmi_tx -vendor realdigital.org -library realdigital -version 1.1 -module_name hdmi_tx_0

# Add clk_wiz
create_ip -name clk_wiz -vendor xilinx.com -library ip -version 6.0 -module_name clk_wiz_0
set_property -dict [list \
  CONFIG.CLKIN1_JITTER_PS {80.0} \
  CONFIG.CLKOUT1_JITTER {253.016} \
  CONFIG.CLKOUT1_PHASE_ERROR {233.292} \
  CONFIG.CLKOUT1_REQUESTED_OUT_FREQ {30.000} \
  CONFIG.CLKOUT2_JITTER {193.443} \
  CONFIG.CLKOUT2_PHASE_ERROR {233.292} \
  CONFIG.CLKOUT2_REQUESTED_OUT_FREQ {150.000} \
  CONFIG.CLKOUT2_USED {true} \
  CONFIG.CLK_IN1_BOARD_INTERFACE {sys_clock} \
  CONFIG.MMCM_CLKFBOUT_MULT_F {42.000} \
  CONFIG.MMCM_CLKIN1_PERIOD {8.000} \
  CONFIG.MMCM_CLKOUT0_DIVIDE_F {35.000} \
  CONFIG.MMCM_CLKOUT1_DIVIDE {7} \
  CONFIG.MMCM_DIVCLK_DIVIDE {5} \
  CONFIG.NUM_OUT_CLKS {2} \
  CONFIG.PRIM_IN_FREQ {125.000} \
] [get_ips clk_wiz_0]
