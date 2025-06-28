v {xschem version=3.4.7RC file_version=1.2}
G {}
K {}
V {}
S {}
E {}
C {vsource.sym} -80 40 0 0 {name=vin value=0 savecurrent=false}
C {vsource.sym} -150 40 0 0 {name=vcc value=1.8 savecurrent=false}
C {lab_pin.sym} -80 10 1 0 {name=p2 sig_type=std_logic lab=vin
}
C {lab_pin.sym} -150 10 1 0 {name=p3 sig_type=std_logic lab=vcc}
C {gnd.sym} -150 70 0 0 {name=l1 lab=GND}
C {gnd.sym} -80 70 0 0 {name=l2 lab=GND}
C {code_shown.sym} -340 120 0 0 {name=s1 only_toplevel=false value=".lib /home/suriya/Desktop/chip_design/open_pdks/sources/sky130_fd_pr/models/sky130.lib.spice tt
.dc vin 0 2 1m
.save all"}
C {/home/suriya/Desktop/chip_design/inverter/inv_vtc.sym} 80 20 0 0 {name=x1}
C {lab_pin.sym} 20 -40 0 0 {name=p1 sig_type=std_logic lab=vin}
C {lab_pin.sym} 80 -90 1 0 {name=p4 sig_type=std_logic lab=vcc}
C {gnd.sym} 80 10 0 0 {name=l3 lab=GND}
C {lab_pin.sym} 170 -50 2 0 {name=p5 sig_type=std_logic lab=vout}
