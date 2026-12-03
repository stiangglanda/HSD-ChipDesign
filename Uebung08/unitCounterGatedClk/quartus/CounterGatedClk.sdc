# Define clocks used in design. Time spans are given in ns.
create_clock -name iClk -period 20 [get_ports {iClk}]

# Make TimeQuest calculate and apply clock skew
derive_clock_uncertainty