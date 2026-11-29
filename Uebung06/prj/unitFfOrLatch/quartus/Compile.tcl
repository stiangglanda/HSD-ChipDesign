# Do all and everything

set DesignName FfOrLatch

load_package project
load_package flow

project_new -overwrite $DesignName

set_global_assignment -name FAMILY "Agilex 3"
set_global_assignment -name DEVICE A3CZ135BB18AE7S
set_global_assignment -name TOP_LEVEL_ENTITY $DesignName

set_global_assignment -name VHDL_FILE ../src/$DesignName-e.vhd
set_global_assignment -name VHDL_FILE ../src/$DesignName-Rtl-a.vhd

set_global_assignment -name PROJECT_OUTPUT_DIRECTORY output_files
set_global_assignment -name EDA_OUTPUT_DATA_FORMAT VHDL -section_id eda_simulation

#We will use the flow commands. There's no need to export assignment,
#because it is done automatically
#export_assignments

execute_flow -compile



project_close
