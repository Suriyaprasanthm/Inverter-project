v {xschem version=3.4.7RC file_version=1.2}
G {}
K {}
V {}
S {}
E {}
N 60 -110 60 -80 {lab=vout}
N 20 -140 20 -50 {lab=vin}
N 60 -210 60 -170 {lab=vcc}
N 60 -20 60 20 {lab=gnd}
N 60 -50 100 -50 {lab=gnd}
N 100 -50 100 -0 {lab=gnd}
N 60 0 100 -0 {lab=gnd}
N 60 -140 110 -140 {lab=vcc}
N 110 -190 110 -140 {lab=vcc}
N 60 -190 110 -190 {lab=vcc}
N -20 -90 20 -90 {lab=vin}
N 60 -90 140 -90 {lab=vout}
C {/home/suriya/Desktop/chip_design/open_pdks/sky130/sky130A/libs.tech/xschem/sky130_fd_pr/nfet_01v8.sym} 40 -50 0 0 {name=M1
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
C {/home/suriya/Desktop/chip_design/open_pdks/sky130/sky130A/libs.tech/xschem/sky130_fd_pr/pfet_01v8.sym} 40 -140 0 0 {name=M2
W=2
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
C {ipin.sym} -20 -90 0 0 {name=p1 lab=vin
}
C {ipin.sym} 60 -210 1 0 {name=p2 lab=vcc
}
C {ipin.sym} 60 20 3 0 {name=p3 lab=gnd}
C {opin.sym} 140 -90 0 0 {name=p4 lab=vout
}
