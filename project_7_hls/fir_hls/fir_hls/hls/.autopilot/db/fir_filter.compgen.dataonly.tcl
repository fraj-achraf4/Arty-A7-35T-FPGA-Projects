# This script segment is generated automatically by AutoPilot

set axilite_register_dict [dict create]
set port_CTRL {
x { 
	dir I
	width 16
	depth 1
	mode ap_none
	offset 16
	offset_end 23
}
y { 
	dir O
	width 16
	depth 1
	mode ap_vld
	offset 24
	offset_end 31
}
ap_start { }
ap_done { }
ap_ready { }
ap_idle { }
interrupt {
}
}
dict set axilite_register_dict CTRL $port_CTRL


