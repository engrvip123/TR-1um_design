v {xschem version=3.4.8RC file_version=1.2}
G {}
K {}
V {}
S {}
E {}
N 500 -270 550 -270 {lab=#net1}
N 500 -330 500 -270 {lab=#net1}
N 500 -390 550 -390 {lab=#net1}
N 590 -330 590 -300 {lab=#net2}
N 590 -440 590 -420 {lab=#net3}
N 590 -390 650 -390 {lab=#net3}
N 650 -440 650 -390 {lab=#net3}
N 590 -440 650 -440 {lab=#net3}
N 590 -200 590 -180 {lab=GND}
N 590 -270 650 -270 {lab=GND}
N 650 -270 650 -200 {lab=GND}
N 590 -200 650 -200 {lab=GND}
N 300 -580 300 -550 {lab=#net3}
N 300 -580 590 -580 {lab=#net3}
N 300 -330 300 -300 {lab=#net1}
N 300 -240 300 -180 {lab=GND}
N 760 -330 760 -300 {lab=#net2}
N 590 -580 590 -440 {lab=#net3}
N 590 -240 590 -200 {lab=GND}
N 590 -360 590 -330 {lab=#net2}
N 300 -330 500 -330 {lab=#net1}
N 500 -390 500 -330 {lab=#net1}
N 590 -330 760 -330 {lab=#net2}
C {MP.sym} 550 -390 0 0 {name=XM1 model=PMOS w=3.4u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0}
C {MN.sym} 550 -270 0 0 {name=M1 model=NMOS_mst w=3.4u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0}
C {vsource.sym} 300 -270 0 0 {name=V1 value="pulse(0, 3.3, 0, 100p, 100p, 2n, 4n )" savecurrent=false

}
C {vsource.sym} 300 -520 0 0 {name=V2 value=3 savecurrent=false}
C {gnd.sym} 590 -180 0 0 {name=l1 lab=GND}
C {gnd.sym} 300 -180 0 0 {name=l2 lab=GND}
C {gnd.sym} 300 -490 0 0 {name=l3 lab=GND}
C {capa-2.sym} 760 -270 0 0 {name=C1
m=1
value=1p
footprint=1206
device=polarized_capacitor}
C {gnd.sym} 760 -240 0 0 {name=l4 lab=GND}
C {code_shown.sym} 930 -380 0 0 {name=NGSPICE only_toplevel=true 
value="
.param temp=27
.control
save all 
tran 50p 20n
write inv.raw
.endc
"}
