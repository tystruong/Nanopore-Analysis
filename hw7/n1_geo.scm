
;; Defined Parameters:

;; Contact Sets:
(sdegeo:define-contact-set "source" 6 (color:rgb 1 0 0 )"##" )
(sdegeo:define-contact-set "drain" 6 (color:rgb 0 1 0 )"##" )
(sdegeo:define-contact-set "gate" 6 (color:rgb 0 0 1 )"##" )

;; Work Planes:
(sde:workplanes-init-scm-binding)

;; Defined ACIS Refinements:
(sde:refinement-init-scm-binding)

;; Reference/Evaluation Windows:
(sdedr:define-refeval-window "BaseLine.Source" "Line" (position -0.03 0 0) (position 0 0 0))
(sdedr:define-refeval-window "BaseLine.Drain" "Line" (position 0.05 0 0) (position 0.08 0 0))
