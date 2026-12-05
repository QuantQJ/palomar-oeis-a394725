module

public import Statements
public import Solution
public import OeisA394725.Proof

/-!
# Verify

Proves the statement of `Statements.lean` from the proof module and from `Solution.lean`, proves
that the definitions of `Statements.lean` agree with the copies used there, and prints the axioms.
-/

@[expose] public section

namespace Verify

/-! ## Bridges: `Statements` and the proof module (namespace `A394725`) -/

theorem rep_eq : Statements.A394725.Rep = A394725.Rep := rfl

theorem isTerm_eq : Statements.A394725.IsTerm = A394725.IsTerm := rfl

theorem isSquareTerm_eq : Statements.A394725.IsSquareTerm = A394725.IsSquareTerm := rfl

/-! ## Bridges: `Statements` and `Solution` (namespace `OeisA394725`) -/

theorem solution_rep_eq : Statements.A394725.Rep = OeisA394725.Rep := rfl

theorem solution_isTerm_eq : Statements.A394725.IsTerm = OeisA394725.IsTerm := rfl

theorem solution_isSquareTerm_eq :
    Statements.A394725.IsSquareTerm = OeisA394725.IsSquareTerm := rfl

/-! ## The statement -/

theorem A394725_incomparable : Statements.A394725.Incomparable :=
  ⟨A394725.twentyTwo, A394725.eighty⟩

/-- The theorem of `Solution.lean` has the type recorded in `Statements.lean`. -/
theorem solution_incomparable : Statements.A394725.Incomparable :=
  OeisA394725.incomparable

end Verify

#print axioms Verify.A394725_incomparable
#print axioms Verify.solution_incomparable
#print axioms OeisA394725.incomparable
