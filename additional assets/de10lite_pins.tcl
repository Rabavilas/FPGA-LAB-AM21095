# DE10-Lite: αναθέσεις pins για τα hardwired_de10 και rs_cpu_de10
# Εκτέλεση: Tools | Tcl Scripts... -> de10lite_pins.tcl -> Run

proc pins {name list} {
    set i 0
    foreach p $list {
        set_location_assignment PIN_$p -to "$name\[$i\]"
        incr i
    }
}

set_location_assignment PIN_P11 -to MAX10_CLK1_50

pins KEY  {B8 A7}
pins SW   {C10 C11 D12 C12 A12 B12 A13 A14 B14 F15}
pins LEDR {A8 A9 A10 B10 D13 C13 E14 D14 A11 B11}
pins HEX0 {C14 E15 C15 C16 E16 D17 C17 D15}
pins HEX1 {C18 D18 E18 B16 A17 A18 B17 A16}
pins HEX2 {B20 A20 B19 A21 B21 C22 B22 A19}
pins HEX3 {F21 E22 E21 C19 C20 D19 E17 D22}
pins HEX4 {F18 E20 E19 J18 H19 F19 F20 F17}
pins HEX5 {J20 K20 L18 N18 M20 N19 N20 L19}

set_instance_assignment -name IO_STANDARD "3.3-V LVTTL" -to MAX10_CLK1_50
set_instance_assignment -name IO_STANDARD "3.3 V SCHMITT TRIGGER" -to KEY*
set_instance_assignment -name IO_STANDARD "3.3-V LVTTL" -to SW*
set_instance_assignment -name IO_STANDARD "3.3-V LVTTL" -to LEDR*
set_instance_assignment -name IO_STANDARD "3.3-V LVTTL" -to HEX*

export_assignments