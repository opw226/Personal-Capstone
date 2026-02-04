## clock
set_property PACKAGE_PIN E3 [get_ports {clk}];
create_clock -name sysclk -period 10 -waveform {0 5} [get_ports {clk}];
set_property IOSTANDARD LVCMOS33 [get_ports {clk}];

## motor pins -Right on JD
## IN3
set_property -dict {PACKAGE_PIN H4 IOSTANDARD LVCMOS33} [get_ports {MOTOR_R[0]}];
## IN4
set_property -dict {PACKAGE_PIN H1 IOSTANDARD LVCMOS33} [get_ports {MOTOR_R[1]}];
## ENB
set_property -dict {PACKAGE_PIN G1 IOSTANDARD LVCMOS33} [get_ports {MOTOR_R[2]}];
## IN1
set_property -dict {PACKAGE_PIN G3 IOSTANDARD LVCMOS33} [get_ports {MOTOR_R[0]}];
## IN2
set_property -dict {PACKAGE_PIN H2 IOSTANDARD LVCMOS33} [get_ports {MOTOR_R[1]}];
## ENA
set_property -dict {PACKAGE_PIN G4 IOSTANDARD LVCMOS33} [get_ports {MOTOR_R[2]}];


## motor pins -Left on JC
## IN3
set_property -dict {PACKAGE_PIN K1 IOSTANDARD LVCMOS33} [get_ports {MOTOR_L[0]}];
## IN4
set_property -dict {PACKAGE_PIN F6 IOSTANDARD LVCMOS33} [get_ports {MOTOR_L[1]}];
## ENB
set_property -dict {PACKAGE_PIN J2 IOSTANDARD LVCMOS33} [get_ports {MOTOR_L[2]}];
## IN3
set_property -dict {PACKAGE_PIN G6 IOSTANDARD LVCMOS33} [get_ports {MOTOR_L[0]}];
## IN4
set_property -dict {PACKAGE_PIN E7 IOSTANDARD LVCMOS33} [get_ports {MOTOR_L[1]}];
## ENB
set_property -dict {PACKAGE_PIN J3 IOSTANDARD LVCMOS33} [get_ports {MOTOR_L[2]}];


## switches for controlling the motor
##set_property -dict {PACKAGE_PIN J15 IOSTANDARD LVCMOS33} [get_ports {SWITCH[0]}];
##set_property -dict {PACKAGE_PIN L16 IOSTANDARD LVCMOS33} [get_ports {SWITCH[1]}];
##set_property -dict {PACKAGE_PIN M13 IOSTANDARD LVCMOS33} [get_ports {SWITCH[2]}];

## Reed switch input
set_property PACKAGE_PIN C17 [get_ports reed_in]
set_property IOSTANDARD LVCMOS33 [get_ports reed_in]
set_property PULLUP true [get_ports reed_in]

## PmodENC on JB (front view, as loaded on PCB)
## JB1=D14, JB2=F16, JB3=G16, JB4=H14  (signals)
## JB7=E16, JB8=F13, JB9=G13, JB10=H16 (spares)
set_property -dict { PACKAGE_PIN D14   IOSTANDARD LVCMOS33  PULLUP TRUE } [get_ports { enc_a }];
set_property -dict { PACKAGE_PIN F16   IOSTANDARD LVCMOS33  PULLUP TRUE } [get_ports { enc_b }];
set_property -dict { PACKAGE_PIN G16   IOSTANDARD LVCMOS33  PULLUP TRUE } [get_ports { enc_btn_n }];

set_property -dict { PACKAGE_PIN J15   IOSTANDARD LVCMOS33  PULLUP TRUE } [get_ports { dir_switch_r }];
set_property -dict { PACKAGE_PIN L16   IOSTANDARD LVCMOS33  PULLUP TRUE } [get_ports { dir_switch_l }];

set_property -dict { PACKAGE_PIN H17   IOSTANDARD LVCMOS33 } [get_ports { led0 }];