(define Ls 0.030) ; length of the Source side
(define Lg 0.050) ; length of the Channel side
(define Ld 0.030) ; length of the Drain side

(define Tsi 0.01) ; channel thickness

(define Tox 0.002) ; oxide thickness

(define Nch 1e18) ; Channel doping
(define Nsd 1e19) ; Source/Drain doping


; ----------------------Structure----------------------

; set a different material for different dielectric constant
(sdegeo:set-default-boolean "ABA")

; Source
(sdegeo:create-rectangle (position   (* -1.0 Ls) 0 0) (position   0 Tsi 0)    "Silicon" "R.Source" )

; Channel
(sdegeo:create-rectangle (position   0 0 0) (position   Lg Tsi 0)    "Silicon" "R.Channel" )

; Drain
(sdegeo:create-rectangle (position   Lg 0 0) (position   (+ Ld Lg) Tsi 0)    "Silicon" "R.Drain" )

; Top oxide
(sdegeo:create-rectangle (position   0 0 0) (position   Lg (* -1.0 Tox) 0)     "Oxide" "R.Tox" )


; ----------------------Doping----------------------

; Channel doping (low)
(sdedr:define-constant-profile "Const.Channel" "ArsenicActiveConcentration" Nch)
(sdedr:define-constant-profile-region "PlaceRF.Channel" "Const.Channel" "R.Channel")

; Source doping (high)
(sdedr:define-refinement-window "BaseLine.Source" "Line" (position (* -1.0 Ls) 0.0 0.0) (position 0 0 0.0))
(sdedr:define-gaussian-profile "Gauss.Source" "ArsenicActiveConcentration" "PeakPos" 0.0 "PeakVal" Nsd "ValueAtDepth" Nch "Depth" Tsi "Gauss" "Factor" 0.7)
(sdedr:define-analytical-profile-placement "PlaceAP.Source" "Gauss.Source" "BaseLine.Source" "Positive" "NoReplace" "Eval")

; Drain doping (high)
(sdedr:define-refinement-window "BaseLine.Drain" "Line" (position Lg 0.0 0.0) (position (+ Ld Lg) 0 0.0))
(sdedr:define-gaussian-profile "Gauss.Drain" "ArsenicActiveConcentration" "PeakPos" 0.0 "PeakVal" Nsd "ValueAtDepth" Nch "Depth" Tsi "Gauss" "Factor" 0.7)
(sdedr:define-analytical-profile-placement "PlaceAP.Drain" "Gauss.Drain" "BaseLine.Drain" "Positive" "NoReplace" "Eval")

; ----------------------Contacts----------------------

;--- define contact
(sdegeo:define-contact-set "source" 6.0
(color:rgb 1 0 0) "##") ; color is red

(sdegeo:define-contact-set "drain" 6.0
(color:rgb 0 1 0) "##") ; color is blue

(sdegeo:define-contact-set "gate" 6.0
(color:rgb 0 0 1) "##") ; color is green

;-- assign contact
(sdegeo:set-current-contact-set "gate")
(sdegeo:define-2d-contact (find-edge-id (position  0.003 (* -1.0 Tox) 0)) (sdegeo:get-current-contact-set))

(sdegeo:set-current-contact-set "source")
(sdegeo:define-2d-contact (find-edge-id (position (* -1.0 Ls) 0.003 0)) (sdegeo:get-current-contact-set))

(sdegeo:set-current-contact-set "drain")
(sdegeo:define-2d-contact (find-edge-id (position (+ Ld Lg) 0.003 0)) (sdegeo:get-current-contact-set))


; ----------------------Meshing----------------------

(sdedr:define-refinement-size "Si_Mesh" 0.0005 0.0005 0.00001 0.00001)
(sdedr:define-refinement-function "Si_Mesh" "MaxLenInt" "Silicon" "Oxide" 0.001 1.2 "DoubleSide")
(sdedr:define-refinement-function "Si_Mesh" "DopingConcentration" "MaxTransDiff" 1)
(sdedr:define-refinement-material "Si_RF" "Si_Mesh" "Silicon" )

(sdedr:define-refinement-size "Ox_Mesh" 0.0001 0.0001 0.00005 0.00005)
(sdedr:define-refinement-material "Ox_RF" "Ox_Mesh" "Oxide" )

; ---------------------------------------------------

; Meshing the device structure
(sde:build-mesh "n@node@")

(sde:save-model "n@node@_geo")
