File {
* input files:
Grid= "n1_msh.tdr"
* output files:
Plot= "n2_des.tdr"
Current="n2_des.plt"
Output= "n2_des.log"
}
Electrode {
{ Name="source" Voltage= 0.0 }
{ Name="drain" Voltage= 0.0 }
{ Name="gate" Voltage= 0.0 }
}
Physics {
AreaFactor = 1
eQuantumPotential
Mobility( DopingDep HighFieldSat Enormal )
EffectiveIntrinsicDensity(BandGapNarrowing (OldSlotboom))
Recombination(Auger SRH(DopingDependence))
}
Plot {
eDensity hDensity
TotalCurrent/Vector eCurrent/Vector hCurrent/Vector
eMobility hMobility
eVelocity hVelocity
eQuasiFermi hQuasiFermi
eTemperature Temperature * hTemperature
ElectricField/Vector Potential SpaceCharge
Doping DonorConcentration AcceptorConcentration
SRH Band2Band * Auger
AvalancheGeneration eAvalancheGeneration hAvalancheGeneration
eGradQuasiFermi/Vector hGradQuasiFermi/Vector
eEparallel hEparallel eENormal hENormal
BandGap
BandGapNarrowing
Affinity
ConductionBand ValenceBand
eBarrierTunneling hBarrierTunneling * BarrierTunneling
eTrappedCharge hTrappedCharge
eGapStatesRecombination hGapStatesRecombination
eDirectTunnel hDirectTunnel
}
Math {
Number_Of_Threads=1
*-- Numeric/Solver Controls --*
*Extrapolate
*Method=ILS
*Iterations=100
*RelErrControl
*+Digits=5
*NotDamped=100
*Transient=BE
Iterations=100
}
Solve {
*--Bias the drain:
Coupled(Iterations=100){ Poisson }
Coupled{ Poisson Electron Hole }
*- Bias drain to target bias
Quasistationary(
InitialStep=0.001 MinStep=0.005 MaxStep=0.01
Goal{ Name="drain" Voltage=0.01 }
){ Coupled{ Poisson Electron Hole } }
*--Bias the gate:
Quasistationary(
    InitialStep=0.001 MinStep=0.005 MaxStep=0.01
    Goal { Name="gate" Voltage=-2}
  ){ Coupled { Poisson Electron Hole } }
Save(FilePrefix="vg0")
*                          
Load(FilePrefix="vg0")
NewCurrentPrefix="vg0_"
Quasistationary(
    InitialStep=0.001 MinStep=0.005 MaxStep=0.01
    Goal { Name="gate" Voltage=1.5}
  ){ Coupled { Poisson Electron Hole } }
}

