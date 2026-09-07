v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
L 4 530 -350 540 -320 {}
T {Ring of 21 inverters} 190 -460 0 0 0.4 0.4 {}
T {Output buffer} 660 -460 0 0 0.4 0.4 {}
T {Isink connects to the current source
(actually, sink) for starving the
inverters, effectively their weak GND.} 60 -250 0 0 0.2 0.2 {}
T {These use VGND for
strong (fast)
pull-down} 680 -250 0 0 0.2 0.2 {}
T {Raw (unbuffered)
ring osc output} 460 -380 0 0 0.2 0.2 {}
N 260 -360 300 -360 {lab=VPWR}
N 620 -360 660 -360 {lab=VPWR}
N 800 -360 840 -360 {lab=VPWR}
N 620 -260 660 -260 {lab=VGND}
N 800 -260 840 -260 {lab=VGND}
C {roinv.sym} 280 -310 0 0 {name=xr[20:0]}
C {lab_pin.sym} 190 -310 0 0 {name=p1 sig_type=std_logic lab=ring[19:0],raw
}
C {iopin.sym} 100 -580 0 1 {name=p2 lab=VPWR}
C {lab_pin.sym} 370 -310 0 1 {name=p5 sig_type=std_logic lab=raw,ring[19:0]
}
C {iopin.sym} 100 -560 0 1 {name=p6 lab=VGND}
C {roinv.sym} 640 -310 0 0 {name=xrbuffn}
C {lab_pin.sym} 550 -310 0 0 {name=p3 sig_type=std_logic lab=raw
}
C {lab_pin.sym} 910 -310 0 1 {name=p9 sig_type=std_logic lab=osc_out
}
C {lab_pin.sym} 260 -360 3 1 {name=p10 sig_type=std_logic lab=VPWR
}
C {opin.sym} 30 -480 0 0 {name=p18 lab=osc_out}
C {lab_pin.sym} 620 -360 3 1 {name=p4 sig_type=std_logic lab=VPWR
}
C {lab_pin.sym} 620 -260 3 0 {name=p20 sig_type=std_logic lab=VGND
}
C {iopin.sym} 100 -540 0 1 {name=p14 lab=Isink}
C {lab_pin.sym} 260 -260 3 0 {name=p11 sig_type=std_logic lab=Isink
}
C {roinv.sym} 820 -310 0 0 {name=xrbuffp}
C {lab_pin.sym} 800 -360 3 1 {name=p15 sig_type=std_logic lab=VPWR
}
C {lab_pin.sym} 800 -260 3 0 {name=p17 sig_type=std_logic lab=VGND
}
C {opin.sym} 30 -460 0 0 {name=p23 lab=raw}
C {lab_pin.sym} 300 -260 3 0 {name=p7 sig_type=std_logic lab=VGND
}
