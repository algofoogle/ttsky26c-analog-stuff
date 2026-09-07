v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
L 4 20 -860 620 -860 {dash=4}
B 2 640 -890 2140 0 {flags=graph
ypos1=0
ypos2=2
divy=20
subdivy=0
unity=1
divx=20
subdivx=1
xlabmag=0.5
ylabmag=1


unitx=1
logx=0
logy=0
rainbow=1












color="4 4 4 15 15 4 4 10 11"
node="vout
vbias
\\"osc_out_raw;osc_out_raw 2.0 +\\"
\\"osc_out_buf;osc_out_buf 2.0 +\\"
\\"VbiasI ma;i(XXvbpwrmon) 1000 *\\"
\\"VbiasI ma;vpwr v(XXXDAC.VbPWR) - 1000 * 1000 *\\"
\\"out mA;i(viout) 1000 *\\"
\\"VIro mA;i(viro) 1000 *\\"
\\"VIsink mA;i(visink) 1000 *\\""
y1=-0.32528598
y2=4.2604608
x1=-5.8707878e-07
x2=1.1250295e-05
hilight_wave=-1
dataset=2
vlegend=1}
B 2 640 20 2140 910 {flags=graph,unlocked
ypos1=0
ypos2=2
divy=20
subdivy=0
unity=1
divx=20
subdivx=1
xlabmag=0.5
ylabmag=1


unitx=1
logx=0
logy=0
rainbow=1












color="18 4 4 15 4 4 7 10 15"
node="vout
vbias
\\"osc_out_raw;osc_out_raw 2.0 +\\"
\\"osc_out_buf;osc_out_buf 2.0 +\\"
\\"VbiasI ma;i(XXvbpwrmon) 1000 *\\"
\\"VbiasI ma;vpwr v(XXXDAC.VbPWR) - 1000 * 1000 *\\"
\\"out mA;i(viout) 1000 *\\"
\\"VIro mA;i(viro) 1000 *\\"
\\"VIsink mA;i(visink) 1000 *\\""
y1=-0.24508629
y2=4.4347697
x1=5.6760587e-07
x2=7.8839314e-07
dataset=0
hilight_wave=-1
vlegend=1}
B 2 -870 20 630 910 {flags=graph,unlocked
ypos1=0
ypos2=2
divy=20
subdivy=0
unity=1
divx=20
subdivx=1
xlabmag=0.5
ylabmag=1


unitx=1
logx=0
logy=0
rainbow=1












color="4 4 4 4 4 4"
node="vout
vbias
\\"osc_out;osc_out 2.0 +\\"
\\"VbiasI ma;i(XXvbpwrmon) 1000 *\\"
\\"VbiasI ma;vpwr v(XXXDAC.VbPWR) - 1000 * 1000 *\\"
\\"out mA;i(viout) 1000 *\\""
y1=0.72525683
y2=0.80206943
x1=-1.2382745e-07
x2=3.137268e-06
dataset=-1
hilight_wave=-1}
T {TTSKY26c} 20 -940 0 0 1 1 {}
T {Simple PEX "model"} 400 -650 0 0 0.35 0.35 {}
T {These stop Xschem complaining
about floating nodes} 50 -310 0 0 0.35 0.35 {}
N 330 -810 330 -790 {lab=#net1}
N 440 -480 500 -480 {lab=#net2
}
N 500 -540 560 -540 {lab=#net3
}
N 60 -670 90 -670 {lab=Iout
}
N 140 -520 140 -500 {lab=#net4}
N 140 -500 180 -500 {lab=#net4}
N 140 -400 140 -380 {lab=GND}
N 140 -400 180 -400 {lab=GND}
N 280 -640 300 -640 {lab=Vout}
N 150 -670 200 -670 {lab=Isink}
N 200 -700 200 -670 {lab=Isink}
N 200 -700 300 -700 {lab=Isink}
N 200 -640 220 -640 {lab=Isink}
N 200 -670 200 -640 {lab=Isink}
C {devices/vsource.sym} 90 -810 0 0 {name=Vvcc value="1.8" savecurrent=false}
C {devices/gnd.sym} 90 -780 0 0 {name=l2 lab=GND}
C {lab_pin.sym} 90 -840 0 0 {name=p1 sig_type=std_logic lab=VPWR}
C {devices/simulator_commands.sym} 490 -310 0 0 {name=COMMANDS2
simulator=ngspice
only_toplevel=false 
value="

* Set Vbias level (negative logic, so 0=ON, 1.8=OFF):
.param bias2=1.8
.param bias1=1.8
.param bias0=1.8
Vvbias2 bias[2] GND \{bias2\}
Vvbias1 bias[1] GND \{bias1\}
Vvbias0 bias[0] GND \{bias0\}

*NOTE: Possible ngspice bug with .IF(), so it's commented out here:
*.param singlebits=0
*.IF (singlebits == 1)
* Mode to just test each binary-weighted level:
*Vxp0 DATA[0]  GND pulse 0v 1.8v 1u 1n 1n 1u 10u
*Vxp1 DATA[1]  GND pulse 0v 1.8v 2u 1n 1n 1u 10u
*Vxp2 DATA[2]  GND pulse 0v 1.8v 3u 1n 1n 1u 10u
*Vxp3 DATA[3]  GND pulse 0v 1.8v 4u 1n 1n 1u 10u
*Vxp4 DATA[4]  GND pulse 0v 1.8v 5u 1n 1n 1u 10u
*Vxp5 DATA[5]  GND pulse 0v 1.8v 6u 1n 1n 1u 10u
*Vxp6 DATA[6]  GND pulse 0v 1.8v 7u 1n 1n 1u 10u
*Vxp7 DATA[7]  GND pulse 0v 1.8v 8u 1n 1n 1u 10u
*.ELSEIF (singlebits == 0)
* Mode to test full 0..255 range:
Vxp0 DATA[0]  GND pulse 1.8v 0v 0n 1n 1n 39n 80n
Vxp1 DATA[1]  GND pulse 1.8v 0v 0n 1n 1n 79n 160n
Vxp2 DATA[2]  GND pulse 1.8v 0v 0n 1n 1n 159n 320n
Vxp3 DATA[3]  GND pulse 1.8v 0v 0n 1n 1n 319n 640n
Vxp4 DATA[4]  GND pulse 1.8v 0v 0n 1n 1n 639n 1280n
Vxp5 DATA[5]  GND pulse 1.8v 0v 0n 1n 1n 1279n 2560n
Vxp6 DATA[6]  GND pulse 1.8v 0v 0n 1n 1n 2559n 5120n
Vxp7 DATA[7]  GND pulse 1.8v 0v 0n 1n 1n 5119n 10240n
** INVERTED test of full range (255..0):
*Vxp0 DATA[0]  GND pulse 0v 1.8v 0n 1n 1n 39n 80n
*Vxp1 DATA[1]  GND pulse 0v 1.8v 0n 1n 1n 79n 160n
*Vxp2 DATA[2]  GND pulse 0v 1.8v 0n 1n 1n 159n 320n
*Vxp3 DATA[3]  GND pulse 0v 1.8v 0n 1n 1n 319n 640n
*Vxp4 DATA[4]  GND pulse 0v 1.8v 0n 1n 1n 639n 1280n
*Vxp5 DATA[5]  GND pulse 0v 1.8v 0n 1n 1n 1279n 2560n
*Vxp6 DATA[6]  GND pulse 0v 1.8v 0n 1n 1n 2559n 5120n
*Vxp7 DATA[7]  GND pulse 0v 1.8v 0n 1n 1n 5119n 10240n
*.endif

*.options savecurrents

* 100G-ohm shunt from all nodes to GND:
.option rshunt = 1.0e11

*.options method=trap xmu=0.495
*.options method=gear

.control
	* Start with all bias[*] switches at 1.8V (disabled; active low), so lowest Vbias (min current sink):
	let biaslevel=0
	foreach bv2 1.8 0
		foreach bv1 1.8 0
			foreach bv0 1.8 0
				alterparam bias2 = $bv2
				alterparam bias1 = $bv1
				alterparam bias0 = $bv0
				reset
				echo Bias level $&biaslevel = $bv2 $bv1 $bv0
				save
				+ data[0] data[1] data[2] data[3] data[4] data[5] data[6] data[7]
				+ bias[0] bias[1] bias[2]
				+ vbias
				+ vbias_pex
				+ i(viout_pex)
				+ i(viout)
				+ i(vvpu33)
				+ vout
				+ vout_pex
				+ i(vvcc)
				+ i(VIro) i(VIsink) osc_out_raw osc_out_buf
				+ VPWR VGND Iout Isink
				+ XDAC.VPWR     XDAC.VbPWR
				+ XDAC.vbias_in
				+ "XDAC.THERMO_ROWn[0]" "XDAC.THERMO_ROWn[1]" "XDAC.THERMO_ROWn[2]" "XDAC.THERMO_ROWn[3]" "XDAC.THERMO_ROWn[4]" "XDAC.THERMO_ROWn[5]" "XDAC.THERMO_ROWn[6]" "XDAC.THERMO_ROWn[7]" "XDAC.THERMO_ROWn[8]" "XDAC.THERMO_ROWn[9]" "XDAC.THERMO_ROWn[10]" "XDAC.THERMO_ROWn[11]" "XDAC.THERMO_ROWn[12]" "XDAC.THERMO_ROWn[13]" "XDAC.THERMO_ROWn[14]"
				+ "XDAC.THERMO_COLn[0]" "XDAC.THERMO_COLn[1]" "XDAC.THERMO_COLn[2]" "XDAC.THERMO_COLn[3]" "XDAC.THERMO_COLn[4]" "XDAC.THERMO_COLn[5]" "XDAC.THERMO_COLn[6]" "XDAC.THERMO_COLn[7]" "XDAC.THERMO_COLn[8]" "XDAC.THERMO_COLn[9]" "XDAC.THERMO_COLn[10]" "XDAC.THERMO_COLn[11]" "XDAC.THERMO_COLn[12]" "XDAC.THERMO_COLn[13]" "XDAC.THERMO_COLn[14]"
				+ "XDAC.XThR.TA1" "XDAC.XThR.TA2" "XDAC.XThR.TA3" "XDAC.XThR.TAN" "XDAC.XThR.TAN2" "XDAC.XThR.TB1" "XDAC.XThR.TB2" "XDAC.XThR.TB3" "XDAC.XThR.TB4" "XDAC.XThR.TB5" "XDAC.XThR.TB6" "XDAC.XThR.TB7" "XDAC.XThR.TBN"
				+ "XDAC.XThC.TA1" "XDAC.XThC.TA2" "XDAC.XThC.TA3" "XDAC.XThC.TAN" "XDAC.XThC.TAN2" "XDAC.XThC.TB1" "XDAC.XThC.TB2" "XDAC.XThC.TB3" "XDAC.XThC.TB4" "XDAC.XThC.TB5" "XDAC.XThC.TB6" "XDAC.XThC.TB7" "XDAC.XThC.TBN"
				+ "XDAC_PEX.XThC.Tn[0]" "XDAC_PEX.XThC.Tn[1]" "XDAC_PEX.XThC.Tn[2]" "XDAC_PEX.XThC.Tn[3]" "XDAC_PEX.XThC.Tn[4]" "XDAC_PEX.XThC.Tn[5]" "XDAC_PEX.XThC.Tn[6]" "XDAC_PEX.XThC.Tn[7]" "XDAC_PEX.XThC.Tn[8]" "XDAC_PEX.XThC.Tn[9]" "XDAC_PEX.XThC.Tn[10]" "XDAC_PEX.XThC.Tn[11]" "XDAC_PEX.XThC.Tn[12]" "XDAC_PEX.XThC.Tn[13]" "XDAC_PEX.XThC.Tn[14]"
				+ "XDAC_PEX.XThR.TA1" "XDAC_PEX.XThR.TA2" "XDAC_PEX.XThR.TA3" "XDAC_PEX.XThR.TAN" "XDAC_PEX.XThR.TAN2" "XDAC_PEX.XThR.TB1" "XDAC_PEX.XThR.TB2" "XDAC_PEX.XThR.TB3" "XDAC_PEX.XThR.TB4" "XDAC_PEX.XThR.TB5" "XDAC_PEX.XThR.TB6" "XDAC_PEX.XThR.TB7" "XDAC_PEX.XThR.TBN"
				+ "XDAC_PEX.XThC.TA1" "XDAC_PEX.XThC.TA2" "XDAC_PEX.XThC.TA3" "XDAC_PEX.XThC.TAN" "XDAC_PEX.XThC.TAN2" "XDAC_PEX.XThC.TB1" "XDAC_PEX.XThC.TB2" "XDAC_PEX.XThC.TB3" "XDAC_PEX.XThC.TB4" "XDAC_PEX.XThC.TB5" "XDAC_PEX.XThC.TB6" "XDAC_PEX.XThC.TB7" "XDAC_PEX.XThC.TBN"
				tran 0.1n 11u uic
				write tb_csdac255_new2.raw
				*plot vout vbias i(viout)*1000
				set appendwrite
				reset
				let biaslevel = biaslevel + 1
			end
		end
	end
.endc
"}
C {devices/code.sym} 490 -140 0 0 {name=TT_MODELS
only_toplevel=true
format="tcleval( @value )"
value="
.lib /home/anton/asic/ciel/sky130A/libs.tech/combined/sky130.lib.spice tt
.include $::SKYWATER_STDCELLS/sky130_fd_sc_hd.spice
"
spice_ignore=false}
C {lab_pin.sym} 300 -640 0 1 {name=p41 sig_type=std_logic lab=Vout
}
C {lab_pin.sym} 60 -670 0 0 {name=p45 sig_type=std_logic lab=Iout
}
C {csdac255.sym} 440 -800 0 0 {name=XDAC}
C {lab_pin.sym} 330 -830 0 0 {name=p52 sig_type=std_logic lab=DATA[7:0]}
C {lab_pin.sym} 550 -810 0 1 {name=p53 sig_type=std_logic lab=VPWR}
C {lab_pin.sym} 550 -770 0 1 {name=p55 sig_type=std_logic lab=Vbias}
C {devices/lab_pin.sym} 270 -790 0 0 {name=p56 sig_type=std_logic lab=bias[2:0]}
C {res.sym} 300 -790 1 0 {name=Rbias2[2:0]
value=10k
footprint=1206
device=resistor
m=1}
C {lab_pin.sym} 550 -830 0 1 {name=p64 sig_type=std_logic lab=Iout}
C {capa.sym} 500 -510 0 0 {name=C7
m=1
value=83f
footprint=1206
device="ceramic capacitor"
}
C {lab_pin.sym} 500 -600 2 0 {name=p46 sig_type=std_logic lab=Iout
}
C {lab_pin.sym} 500 -420 0 0 {name=p47 sig_type=std_logic lab=Vbias
}
C {capa.sym} 530 -480 1 0 {name=C10
m=1
value=231f
footprint=1206
device="ceramic capacitor"
}
C {capa.sym} 440 -510 0 1 {name=C11
m=1
value=400f
footprint=1206
device="ceramic capacitor"
}
C {capa.sym} 560 -510 0 0 {name=C12
m=1
value=320f
footprint=1206
device="ceramic capacitor"
}
C {capa.sym} 470 -540 3 0 {name=C13
m=1
value=54f
footprint=1206
device="ceramic capacitor"
}
C {lab_pin.sym} 440 -600 2 1 {name=p70 sig_type=std_logic lab=VPWR
}
C {lab_pin.sym} 560 -420 0 1 {name=p32 sig_type=std_logic lab=GND
}
C {res.sym} 560 -450 0 0 {name=R3
value=100m
footprint=1206
device=resistor
m=1
}
C {res.sym} 440 -570 0 1 {name=R4
value=100m
footprint=1206
device=resistor
m=1
}
C {res.sym} 500 -570 0 0 {name=R11
value=100m
footprint=1206
device=resistor
m=1
}
C {res.sym} 500 -450 0 1 {name=R12
value=100m
footprint=1206
device=resistor
m=1
}
C {devices/launcher.sym} 700 -910 0 0 {name=h11
descr="tb_csdac255_new2" 
tclcommand="xschem raw_read $netlist_dir/tb_csdac255_new2.raw tran"}
C {res.sym} 250 -640 1 0 {name=R2
value=50
footprint=1206
device=resistor
m=1
}
C {ringosc.sym} 160 -450 0 0 {name=xro}
C {lab_pin.sym} 50 -450 0 0 {name=p2 sig_type=std_logic lab=Isink
}
C {lab_pin.sym} 140 -580 0 1 {name=p6 sig_type=std_logic lab=VPWR}
C {vsource.sym} 140 -550 0 0 {name=VIro value=0 savecurrent=false}
C {vsource.sym} 120 -670 1 0 {name=VIsink value=0 savecurrent=false
}
C {lab_pin.sym} 300 -700 2 0 {name=p9 sig_type=std_logic lab=Isink
}
C {lab_pin.sym} 360 -140 0 1 {name=p10 sig_type=std_logic lab=Vbias}
C {res.sym} 360 -110 0 0 {name=R5
value=100G
footprint=1206
device=resistor
m=1
}
C {lab_pin.sym} 360 -240 0 1 {name=p12 sig_type=std_logic lab=osc_out_buf}
C {res.sym} 360 -210 0 0 {name=RdumA
value=100G
footprint=1206
device=resistor
m=1
}
C {devices/gnd.sym} 360 -180 0 0 {name=l1 lab=GND}
C {devices/gnd.sym} 360 -80 0 0 {name=l3 lab=GND}
C {lab_pin.sym} 550 -790 0 1 {name=p3 sig_type=std_logic lab=GND}
C {lab_pin.sym} 80 -240 0 1 {name=p7 sig_type=std_logic lab=bias[2:0]}
C {res.sym} 80 -210 0 0 {name=RdumB[2:0]
value=100G
footprint=1206
device=resistor
m=1
}
C {devices/gnd.sym} 80 -180 0 0 {name=l4 lab=GND}
C {lab_pin.sym} 80 -140 0 1 {name=p11 sig_type=std_logic lab=Vout}
C {res.sym} 80 -110 0 0 {name=R6
value=100G
footprint=1206
device=resistor
m=1
}
C {devices/gnd.sym} 80 -80 0 0 {name=l5 lab=GND}
C {lab_pin.sym} 220 -140 0 1 {name=p13 sig_type=std_logic lab=DATA[7:0]}
C {res.sym} 220 -110 0 0 {name=RdumC[7:0]
value=100G
footprint=1206
device=resistor
m=1
}
C {devices/gnd.sym} 220 -80 0 0 {name=l7 lab=GND}
C {devices/gnd.sym} 140 -380 0 0 {name=l6 lab=GND}
C {lab_pin.sym} 270 -450 0 1 {name=p4 sig_type=std_logic lab=osc_out_buf}
C {lab_pin.sym} 270 -430 0 1 {name=p5 sig_type=std_logic lab=osc_out_raw}
C {lab_pin.sym} 220 -240 0 1 {name=p8 sig_type=std_logic lab=osc_out_raw}
C {res.sym} 220 -210 0 0 {name=RdumA1
value=100G
footprint=1206
device=resistor
m=1
}
C {devices/gnd.sym} 220 -180 0 0 {name=l8 lab=GND}
