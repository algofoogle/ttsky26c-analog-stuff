v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {PFET deliberately weak to
help NFET pulling down} 280 -370 0 0 0.2 0.2 {}
N 210 -290 210 -200 {lab=Y}
N 170 -320 170 -170 {lab=A}
N 70 -250 170 -250 {lab=A}
N 210 -250 300 -250 {lab=Y}
N 210 -320 280 -320 {lab=VPB}
N 210 -170 280 -170 {lab=VNB}
C {lab_pin.sym} 210 -140 0 0 {name=p1 sig_type=std_logic lab=VGND}
C {lab_pin.sym} 210 -350 2 1 {name=p2 sig_type=std_logic lab=VPWR}
C {iopin.sym} 80 -370 0 1 {name=p3 lab=VPWR}
C {ipin.sym} 70 -250 0 0 {name=p4 lab=A}
C {opin.sym} 300 -250 0 0 {name=p5 lab=Y}
C {iopin.sym} 80 -350 0 1 {name=p6 lab=VGND}
C {iopin.sym} 80 -330 0 1 {name=p7 lab=VPB}
C {iopin.sym} 80 -310 0 1 {name=p8 lab=VNB}
C {sky130_fd_pr/nfet_01v8.sym} 190 -170 0 0 {name=M3
W=1.0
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
C {sky130_fd_pr/pfet_01v8.sym} 190 -320 0 0 {name=M4
W=0.5
L=2.0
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
C {lab_pin.sym} 280 -320 2 0 {name=p9 sig_type=std_logic lab=VPB}
C {lab_pin.sym} 280 -170 2 0 {name=p10 sig_type=std_logic lab=VNB}
