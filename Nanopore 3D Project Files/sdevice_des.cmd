File {

* input files:

Grid= "@tdr@"

* output files:
Plot= "@tdrdat@"
Current="@plot@"
Output= "@log@"
Parameter= "parameter"

}

Electrode {
{ Name="source" Voltage= 0.0 }
{ Name="drain" Voltage= 0.0 }
{ Name="substrate" Voltage= 0.0 }
}

*----------------Electrolyte Case----------------*
* charges on pore
Physics(RegionInterface = "R.poreshell/R.nanopore") {
Charge( Uniform Conc = -1.4e14)
}

* This charge concentration is derived from the charge of the P DNA backbone.
Physics(Region="R.nanopore"){
EffectiveIntrinsicDensity( Bennett )
Mobility(
ConstantMobility
HighFieldSaturation
Enormal
)
Recombination(
SRH( DopingDependence )
)
}

Physics(Region="R.Reservoir"){
EffectiveIntrinsicDensity( Bennett )
Mobility(ConstantMobility HighFieldSaturation Enormal)
Recombination(SRH( DopingDependence ))
}


Physics(Region="R.source"){
EffectiveIntrinsicDensity( OldSlotboom ) * the band gap model
Mobility(PhuMob HighFieldSaturation Enormal)
Recombination(SRH( DopingDependence ))
}

Physics(Region="R.drain"){
EffectiveIntrinsicDensity( OldSlotboom ) * the band gap model
Mobility(PhuMob HighFieldSaturation Enormal)
Recombination(SRH( DopingDependence ))
}

Physics(Region="R.Substrate"){
EffectiveIntrinsicDensity( OldSlotboom ) * the band gap model
Mobility(PhuMob HighFieldSaturation Enormal)
Recombination(SRH( DopingDependence ))
}

Math {
Number_Of_Threads=maximum
Extrapolate
Iterations= 10
ExitOnFailure
RhsFactor = 1e15
}

Solve{
NewCurrentFile=""
Coupled(Iterations=100){ Poisson }
Coupled(Iterations=100){ Poisson Electron Hole }
Coupled{ Poisson Electron Hole }
Quasistationary(
InitialStep=0.01 Increment=1.35
MinStep=1e-5 MaxStep=0.1
Goal{ Name="drain" Voltage= @Vd@ }
){ Coupled{ Poisson Electron Hole } }
}

Plot{
eDensity hDensity
eCurrent hCurrent
TotalCurrent/Vector eCurrent/Vector hCurrent/Vector
eMobility hMobility
eVelocity hVelocity
eEnormal hEnormal
ElectricField/Vector Potential SpaceCharge
eQuasiFermi hQuasiFermi
Potential Doping SpaceCharge
SRH Auger
AvalancheGeneration
DonorConcentration AcceptorConcentration
Doping
eGradQuasiFermi/Vector hGradQuasiFermi/Vector
eEparallel hEparalllel
BandGap
BandGapNarrowing
Affinity
ConductionBand ValenceBand
eTrappedCharge * plots electron concentration trapped on and Acceptor traps
hTrappedCharge * plots hole concentration trapped on hNeutral and Donor traps
}

