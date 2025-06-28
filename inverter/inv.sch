v {xschem version=3.4.7RC file_version=1.2}
G {}
K {}
V {}
S {}
E {}
N 100 -120 100 -80 {lab=vout}
N 100 -20 100 20 {lab=GND}
N 60 -150 60 -50 {lab=vin}
N 20 -100 60 -100 {lab=vin}
N 100 -230 100 -180 {lab=vcc}
N 100 -150 150 -150 {lab=vcc}
N 150 -200 150 -150 {lab=vcc}
N 100 -200 150 -200 {lab=vcc}
N 100 -50 150 -50 {lab=GND}
N 150 -50 150 -10 {lab=GND}
N 100 -10 150 -10 {lab=GND}
N 100 -100 190 -100 {lab=vout}
C {vsource.sym} -260 50 0 0 {name=V1 value="pulse(0 1.8 1ns 1ns 1ns 5ns 10ns)" savecurrent=false}
C {vsource.sym} -50 50 0 0 {name=vcc value=1.8v savecurrent=false}
C {/home/suriya/Desktop/chip_design/open_pdks/sky130/sky130A/libs.tech/xschem/sky130_fd_pr/nfet_01v8.sym} 80 -50 0 0 {name=M1
W=1
L=0.15
nf=1 
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {/home/suriya/Desktop/chip_design/open_pdks/sky130/sky130A/libs.tech/xschem/sky130_fd_pr/pfet_01v8.sym} 80 -150 0 0 {name=M2
W=1
L=0.15
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {lab_pin.sym} -260 20 1 0 {name=p1 sig_type=std_logic lab=vin
}
C {lab_pin.sym} -50 20 1 0 {name=p2 sig_type=std_logic lab=vcc
}
C {lab_pin.sym} 100 -230 1 0 {name=p3 sig_type=std_logic lab=vcc
}
C {lab_pin.sym} 20 -100 0 0 {name=p5 sig_type=std_logic lab=vin
}
C {lab_pin.sym} 190 -100 2 0 {name=p6 sig_type=std_logic lab=vout
}
C {gnd.sym} -260 80 0 0 {name=l1 lab=GND}
C {gnd.sym} -50 80 0 0 {name=l2 lab=GND}
C {gnd.sym} 100 20 0 0 {name=l3 lab=GND}
C {/usr/local/share/pdk/sky130A/libs.tech/xschem/sky130_fd_pr/corner.sym} 370 -120 0 0 {name=CORNER only_toplevel=false corner=tt}
C {code_shown.sym} -360 -310 0 0 {name=s1 only_toplevel=false value=".lib /home/suriya/Desktop/chip_design/open_pdks/sources/sky130_fd_pr/models/sky130.lib.spice tt
.tran 0.1ns 100ns
.save all"}
