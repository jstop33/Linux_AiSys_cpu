set_property -quiet CLOCK_PERIOD_OOC_TARGET 12.308 [get_ports -no_traverse -quiet s_axi_aclk]
set_property -quiet IS_IP_OOC_CELL TRUE [get_cells -of [get_ports -no_traverse -quiet interrupt]]
