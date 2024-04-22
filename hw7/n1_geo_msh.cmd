Title ""

Controls {
}

IOControls {
	EnableSections
}

Definitions {
	Constant "Const.Channel" {
		Species = "ArsenicActiveConcentration"
		Value = 1e+18
	}
	AnalyticalProfile "Gauss.Source" {
		Species = "ArsenicActiveConcentration"
		Function = Gauss(PeakPos = 0, PeakVal = 1e+19, ValueAtDepth = 1e+18, Depth = 0.01)
		LateralFunction = Gauss(Factor = 0.7)
	}
	AnalyticalProfile "Gauss.Drain" {
		Species = "ArsenicActiveConcentration"
		Function = Gauss(PeakPos = 0, PeakVal = 1e+19, ValueAtDepth = 1e+18, Depth = 0.01)
		LateralFunction = Gauss(Factor = 0.7)
	}
	Refinement "Si_Mesh" {
		MaxElementSize = ( 0.0005 0.0005 )
		MinElementSize = ( 1e-05 1e-05 )
		RefineFunction = MaxLenInt(Interface("Silicon","Oxide"), Value=0.001, factor=1.2, DoubleSide)
		RefineFunction = MaxTransDiff(Variable = "DopingConcentration",Value = 1)
	}
	Refinement "Ox_Mesh" {
		MaxElementSize = ( 0.0001 0.0001 )
		MinElementSize = ( 5e-05 5e-05 )
	}
}

Placements {
	Constant "PlaceRF.Channel" {
		Reference = "Const.Channel"
		EvaluateWindow {
			Element = region ["R.Channel"]
		}
	}
	AnalyticalProfile "PlaceAP.Source" {
		Reference = "Gauss.Source"
		ReferenceElement {
			Element = Line [(-0.03 0) (0 0)]
			Direction = positive
		}
	}
	AnalyticalProfile "PlaceAP.Drain" {
		Reference = "Gauss.Drain"
		ReferenceElement {
			Element = Line [(0.05 0) (0.08 0)]
			Direction = positive
		}
	}
	Refinement "Si_RF" {
		Reference = "Si_Mesh"
		RefineWindow = material ["Silicon"]
	}
	Refinement "Ox_RF" {
		Reference = "Ox_Mesh"
		RefineWindow = material ["Oxide"]
	}
}

