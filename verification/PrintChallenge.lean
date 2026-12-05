module

import Challenge

/-! Prints, fully elaborated, the definitions and the type of the theorem of `Challenge.lean`.
Run: `lake env lean verification/PrintChallenge.lean`. The two printouts are compared in
`verification/README.md`. -/

set_option pp.all true
#print OeisA394725.Rep
#print OeisA394725.IsTerm
#print OeisA394725.IsSquareTerm
#check @OeisA394725.incomparable
