# Do all and everything

set DesignName TestbedRunningLight

# Quartus spreads TCL statements over packages which we have to load
# before the statements can be used
load_package project
load_package flow

# Create a new Quartus project (and delete any existing at the same time)
project_new -overwrite $DesignName

# Which FPGA will be used?
set_global_assignment -name FAMILY "Agilex 3"
set_global_assignment -name DEVICE A3CZ135BB18AE7S

set_global_assignment -name VHDL_FILE ../src/$DesignName-e.vhd
set_global_assignment -name VHDL_FILE ../src/$DesignName-OneProcessWithCase-a.vhd
# set_global_assignment -name VHDL_FILE ../src/$DesignName-TwoProcessesHandmade-a.vhd
# set_global_assignment -name VHDL_FILE ../src/$DesignName-TwoProcessesWithCase-a.vhd

set_global_assignment -name VHDL_FILE ../../unitRunningLight/src/RunningLight-e.vhd
set_global_assignment -name VHDL_FILE ../../unitRunningLight/src/RunningLight-OneProcessWithCase-a.vhd
set_global_assignment -name VHDL_FILE ../../unitRunningLight/src/RunningLight-TwoProcessesHandmade-a.vhd
set_global_assignment -name VHDL_FILE ../../unitRunningLight/src/RunningLight-TwoProcessesWithCase-a.vhd


set_global_assignment -name VHDL_FILE ../../unitResetReleaseIP/hdl/ResetReleaseIP-e.vhd
set_global_assignment -name VHDL_FILE ../../unitResetReleaseIP/hdl/ResetReleaseIP-Rtl-a.vhd

set_global_assignment -name IP_FILE ../../unitResetReleaseIP/quartus/reset_release_ip.ip

set_global_assignment -name PROJECT_OUTPUT_DIRECTORY output_files

# A command residing in the flow package is used, namely analysis &
# compilation
execute_flow -analysis_and_elaboration

# Alternatively a complete compile could be done.
execute_flow -compile

# Before the script ends close the Quartus project.
project_close
