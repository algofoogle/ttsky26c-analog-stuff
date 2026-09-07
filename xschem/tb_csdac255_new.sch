v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
L 4 20 -680 620 -680 {dash=4}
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












color="4 4 4 4 4"
node="vout
vbias
\\"VbiasI ma;i(XXvbpwrmon) 1000 *\\"
\\"VbiasI ma;vpwr v(XXXDAC.VbPWR) - 1000 * 1000 *\\"
\\"out mA;i(viout) 1000 *\\""
y1=0
y2=1.8
x1=1e-11
x2=1.1e-05
dataset=-1
hilight_wave=-1}
T {TTSKY25b} 20 -1140 0 0 1 1 {}
T {This can be used to
simulate forcing
Vbias to a specific
voltage externally,
if you remove XXX} 20 -260 0 0 0.28 0.28 {}
T {With external Vbias pin} 20 -640 0 0 0.28 0.28 {}
T {Simple PEX "model"} 20 -670 0 0 0.35 0.35 {}
T {External pull-up voltage.
Normally 3.3V.
Can be 1.8V for on-chip-only.} 1410 -1100 0 0 0.4 0.4 {}
N 190 -160 190 -140 {lab=#net1}
N 190 -240 190 -220 {lab=VbiasXXX}
N 510 -550 510 -530 {lab=#net2}
N 510 -630 510 -610 {lab=VPU}
N 510 -470 510 -450 {lab=Vout}
N 510 -450 540 -450 {lab=Vout}
N 390 -450 510 -450 {lab=Vout}
N 160 -570 160 -550 {lab=#net3}
N 410 -180 470 -180 {lab=#net4}
N 470 -240 530 -240 {lab=#net5}
C {devices/vsource.sym} 1110 -1070 0 0 {name=Vvcc value="1.8" savecurrent=false}
C {devices/gnd.sym} 990 -1040 0 0 {name=l2 lab=GND}
C {lab_pin.sym} 1110 -1100 0 0 {name=p1 sig_type=std_logic lab=VPWR}
C {devices/vsource.sym} 1230 -1070 0 0 {name=Vvpu value="3.3" savecurrent=false}
C {lab_pin.sym} 1230 -1100 0 0 {name=p5 sig_type=std_logic lab=VAPWR}
C {devices/simulator_commands.sym} 650 -1080 0 0 {name=COMMANDS2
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
** Mode to test full 0..255 range:
*Vxp0 DATA[0]  GND pulse 1.8v 0v 0n 1n 1n 39n 80n
*Vxp1 DATA[1]  GND pulse 1.8v 0v 0n 1n 1n 79n 160n
*Vxp2 DATA[2]  GND pulse 1.8v 0v 0n 1n 1n 159n 320n
*Vxp3 DATA[3]  GND pulse 1.8v 0v 0n 1n 1n 319n 640n
*Vxp4 DATA[4]  GND pulse 1.8v 0v 0n 1n 1n 639n 1280n
*Vxp5 DATA[5]  GND pulse 1.8v 0v 0n 1n 1n 1279n 2560n
*Vxp6 DATA[6]  GND pulse 1.8v 0v 0n 1n 1n 2559n 5120n
*Vxp7 DATA[7]  GND pulse 1.8v 0v 0n 1n 1n 5119n 10240n
* INVERTED test of full range (255..0):
Vxp0 DATA[0]  GND pulse 0v 1.8v 0n 1n 1n 39n 80n
Vxp1 DATA[1]  GND pulse 0v 1.8v 0n 1n 1n 79n 160n
Vxp2 DATA[2]  GND pulse 0v 1.8v 0n 1n 1n 159n 320n
Vxp3 DATA[3]  GND pulse 0v 1.8v 0n 1n 1n 319n 640n
Vxp4 DATA[4]  GND pulse 0v 1.8v 0n 1n 1n 639n 1280n
Vxp5 DATA[5]  GND pulse 0v 1.8v 0n 1n 1n 1279n 2560n
Vxp6 DATA[6]  GND pulse 0v 1.8v 0n 1n 1n 2559n 5120n
Vxp7 DATA[7]  GND pulse 0v 1.8v 0n 1n 1n 5119n 10240n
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
				+ i(vvpu)
				+ i(vvgnd)
				+ VPWR
				+ XDAC.VPWR     XDAC.VbPWR
				+ XDAC.vbias_in
				+ "XDAC.THERMO_ROWn[0]" "XDAC.THERMO_ROWn[1]" "XDAC.THERMO_ROWn[2]" "XDAC.THERMO_ROWn[3]" "XDAC.THERMO_ROWn[4]" "XDAC.THERMO_ROWn[5]" "XDAC.THERMO_ROWn[6]" "XDAC.THERMO_ROWn[7]" "XDAC.THERMO_ROWn[8]" "XDAC.THERMO_ROWn[9]" "XDAC.THERMO_ROWn[10]" "XDAC.THERMO_ROWn[11]" "XDAC.THERMO_ROWn[12]" "XDAC.THERMO_ROWn[13]" "XDAC.THERMO_ROWn[14]"
				+ "XDAC.THERMO_COLn[0]" "XDAC.THERMO_COLn[1]" "XDAC.THERMO_COLn[2]" "XDAC.THERMO_COLn[3]" "XDAC.THERMO_COLn[4]" "XDAC.THERMO_COLn[5]" "XDAC.THERMO_COLn[6]" "XDAC.THERMO_COLn[7]" "XDAC.THERMO_COLn[8]" "XDAC.THERMO_COLn[9]" "XDAC.THERMO_COLn[10]" "XDAC.THERMO_COLn[11]" "XDAC.THERMO_COLn[12]" "XDAC.THERMO_COLn[13]" "XDAC.THERMO_COLn[14]"
				+ "XDAC.XThR.TA1" "XDAC.XThR.TA2" "XDAC.XThR.TA3" "XDAC.XThR.TAN" "XDAC.XThR.TAN2" "XDAC.XThR.TB1" "XDAC.XThR.TB2" "XDAC.XThR.TB3" "XDAC.XThR.TB4" "XDAC.XThR.TB5" "XDAC.XThR.TB6" "XDAC.XThR.TB7" "XDAC.XThR.TBN"
				+ "XDAC.XThC.TA1" "XDAC.XThC.TA2" "XDAC.XThC.TA3" "XDAC.XThC.TAN" "XDAC.XThC.TAN2" "XDAC.XThC.TB1" "XDAC.XThC.TB2" "XDAC.XThC.TB3" "XDAC.XThC.TB4" "XDAC.XThC.TB5" "XDAC.XThC.TB6" "XDAC.XThC.TB7" "XDAC.XThC.TBN"
				+ "XDAC_PEX.XThC.Tn[0]" "XDAC_PEX.XThC.Tn[1]" "XDAC_PEX.XThC.Tn[2]" "XDAC_PEX.XThC.Tn[3]" "XDAC_PEX.XThC.Tn[4]" "XDAC_PEX.XThC.Tn[5]" "XDAC_PEX.XThC.Tn[6]" "XDAC_PEX.XThC.Tn[7]" "XDAC_PEX.XThC.Tn[8]" "XDAC_PEX.XThC.Tn[9]" "XDAC_PEX.XThC.Tn[10]" "XDAC_PEX.XThC.Tn[11]" "XDAC_PEX.XThC.Tn[12]" "XDAC_PEX.XThC.Tn[13]" "XDAC_PEX.XThC.Tn[14]"
				+ "XDAC_PEX.XThR.TA1" "XDAC_PEX.XThR.TA2" "XDAC_PEX.XThR.TA3" "XDAC_PEX.XThR.TAN" "XDAC_PEX.XThR.TAN2" "XDAC_PEX.XThR.TB1" "XDAC_PEX.XThR.TB2" "XDAC_PEX.XThR.TB3" "XDAC_PEX.XThR.TB4" "XDAC_PEX.XThR.TB5" "XDAC_PEX.XThR.TB6" "XDAC_PEX.XThR.TB7" "XDAC_PEX.XThR.TBN"
				+ "XDAC_PEX.XThC.TA1" "XDAC_PEX.XThC.TA2" "XDAC_PEX.XThC.TA3" "XDAC_PEX.XThC.TAN" "XDAC_PEX.XThC.TAN2" "XDAC_PEX.XThC.TB1" "XDAC_PEX.XThC.TB2" "XDAC_PEX.XThC.TB3" "XDAC_PEX.XThC.TB4" "XDAC_PEX.XThC.TB5" "XDAC_PEX.XThC.TB6" "XDAC_PEX.XThC.TB7" "XDAC_PEX.XThC.TBN"
				tran 1n 11u uic
				write tb_csdac255_new.raw
				*plot vout vbias i(viout)*1000
				set appendwrite
				reset
				let biaslevel = biaslevel + 1
			end
		end
	end
.endc
"}
C {devices/code.sym} 770 -1090 0 0 {name=TT_MODELS
only_toplevel=true
format="tcleval( @value )"
value="
.lib /home/anton/asic/ciel/sky130A/libs.tech/combined/sky130.lib.spice tt
.include $::SKYWATER_STDCELLS/sky130_fd_sc_hd.spice
"
spice_ignore=false}
C {lab_pin.sym} 990 -1100 0 0 {name=p7 sig_type=std_logic lab=VGND}
C {devices/vsource.sym} 990 -1070 0 0 {name=Vvgnd value="0" savecurrent=false}
C {devices/gnd.sym} 1230 -1040 0 0 {name=l1 lab=VGND}
C {devices/gnd.sym} 1110 -1040 0 0 {name=l3 lab=VGND}
C {devices/vsource.sym} 190 -110 0 0 {name=VpegVbias121 value="1.21" savecurrent=false}
C {lab_pin.sym} 190 -240 0 1 {name=p27 sig_type=std_logic lab=VbiasXXX}
C {res.sym} 190 -190 0 0 {name=R1
value=200
footprint=1206
device=resistor
m=1}
C {lab_pin.sym} 190 -80 0 1 {name=p28 sig_type=std_logic lab=VGND}
C {devices/vsource.sym} 1350 -1070 0 0 {name=Vvpu33 value="1.8" savecurrent=false}
C {lab_pin.sym} 1350 -1100 0 0 {name=p17 sig_type=std_logic lab=VPU}
C {devices/gnd.sym} 1350 -1040 0 0 {name=l6 lab=VGND}
C {lab_pin.sym} 540 -450 0 1 {name=p41 sig_type=std_logic lab=Vout}
C {tt_pin_model.sym} 300 -430 0 0 {name=XpinIout}
C {lab_pin.sym} 210 -430 0 0 {name=p42 sig_type=std_logic lab=VAPWR}
C {lab_pin.sym} 390 -430 0 1 {name=p43 sig_type=std_logic lab=VGND}
C {res.sym} 510 -500 0 0 {name=R7
value=500
footprint=1206
device=resistor
m=1}
C {devices/vsource.sym} 510 -580 0 0 {name=VIout value="0" savecurrent=false}
C {lab_pin.sym} 510 -630 0 1 {name=p44 sig_type=std_logic lab=VPU}
C {devices/capa.sym} 470 -420 0 0 {name=C6
m=1
value=3p
footprint=1206
device="ceramic capacitor"}
C {devices/gnd.sym} 470 -390 0 0 {name=l8 lab=VGND}
C {lab_pin.sym} 210 -450 0 0 {name=p45 sig_type=std_logic lab=Iout}
C {csdac255.sym} 270 -560 0 0 {name=XDAC}
C {lab_pin.sym} 160 -590 0 0 {name=p52 sig_type=std_logic lab=DATA[7:0]}
C {lab_pin.sym} 380 -570 0 1 {name=p53 sig_type=std_logic lab=VPWR}
C {lab_pin.sym} 380 -550 0 1 {name=p54 sig_type=std_logic lab=VGND}
C {lab_pin.sym} 380 -530 0 1 {name=p55 sig_type=std_logic lab=Vbias}
C {devices/lab_pin.sym} 100 -550 0 0 {name=p56 sig_type=std_logic lab=bias[2:0]}
C {res.sym} 130 -550 1 0 {name=Rbias2[2:0]
value=10k
footprint=1206
device=resistor
m=1}
C {lab_pin.sym} 380 -590 0 1 {name=p64 sig_type=std_logic lab=Iout}
C {capa.sym} 470 -210 0 0 {name=C7
m=1
value=83f
footprint=1206
device="ceramic capacitor"}
C {lab_pin.sym} 470 -300 2 0 {name=p46 sig_type=std_logic lab=Iout}
C {lab_pin.sym} 470 -120 0 0 {name=p47 sig_type=std_logic lab=Vbias}
C {capa.sym} 500 -180 1 0 {name=C10
m=1
value=231f
footprint=1206
device="ceramic capacitor"}
C {capa.sym} 410 -210 0 1 {name=C11
m=1
value=400f
footprint=1206
device="ceramic capacitor"}
C {capa.sym} 530 -210 0 0 {name=C12
m=1
value=320f
footprint=1206
device="ceramic capacitor"}
C {capa.sym} 440 -240 3 0 {name=C13
m=1
value=54f
footprint=1206
device="ceramic capacitor"}
C {lab_pin.sym} 410 -300 2 1 {name=p70 sig_type=std_logic lab=VPWR}
C {lab_pin.sym} 530 -120 0 1 {name=p32 sig_type=std_logic lab=VGND}
C {res.sym} 530 -150 0 0 {name=R3
value=100m
footprint=1206
device=resistor
m=1
}
C {res.sym} 410 -270 0 1 {name=R4
value=100m
footprint=1206
device=resistor
m=1
}
C {res.sym} 470 -270 0 0 {name=R11
value=100m
footprint=1206
device=resistor
m=1
}
C {res.sym} 470 -150 0 1 {name=R12
value=100m
footprint=1206
device=resistor
m=1
}
C {devices/launcher.sym} 1030 -920 0 0 {name=h11
descr="tb_csdac255_new" 
tclcommand="xschem raw_read $netlist_dir/tb_csdac255_new.raw tran"}
