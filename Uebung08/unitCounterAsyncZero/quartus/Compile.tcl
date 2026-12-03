# Set a TCL variable with the top level entity name
set DesignName CounterAsyncZero

# Quartus spreads TCL statements over packages which we have to load
# before the statements can be used
load_package project
load_package flow

# Create a new Quartus project (and delete any existing at the same time)
project_new -overwrite $DesignName

# Which FPGA will be used?
set_global_assignment -name FAMILY "Agilex 3"
set_global_assignment -name DEVICE A3CZ135BB18AE7S

# Set the top level entity
set_global_assignment -name TOP_LEVEL_ENTITY $DesignName

# Name all (!) files which are part of the project. A relative path
# name is used starting from the directory quartus_sh is started in.
set_global_assignment -name VHDL_FILE ../../pkgGlobal/src/Global-p.vhd
set_global_assignment -name VHDL_FILE ../src/$DesignName-e.vhd
set_global_assignment -name VHDL_FILE ../src/$DesignName-Rtl-a.vhd

# SDC files
set_global_assignment -name SDC_FILE $DesignName.sdc

# Set the name of the directory there results shall be stored.
set_global_assignment -name PROJECT_OUTPUT_DIRECTORY output_files

# A command residing in the flow package is used, namely analysis &
# compilation
execute_flow -analysis_and_elaboration

# Alternatively a complete compile could be done.  
#execute_flow -compile

# Before the script ends close the Quartus project.
project_close