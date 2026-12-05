module

public import Mathlib

/-!
# Statements

The claim of this repository, isolated from its proof. This file imports only Mathlib and contains
no proofs. `Verify.lean` proves `Statements.A394725.Incomparable` from the proof module and from
`Solution.lean`, and prints the axioms used.

"Entry" means the page https://oeis.org/A394725 as read on 2026-12-05.
-/

@[expose] public section

namespace Statements

namespace A394725

/-- The sum of the proper divisors of `k`, each raised to some power greater than zero, can be
made equal to `T`. -/
def Rep (k T : ℕ) : Prop :=
  ∃ e : ℕ → ℕ, (∀ d ∈ k.properDivisors, 0 < e d) ∧ ∑ d ∈ k.properDivisors, d ^ e d = T

/-- A394725, name line: "Numbers k such that the sum of its proper divisors, each to some power
greater than zero, is equal to 2*k." -/
def IsTerm (k : ℕ) : Prop := Rep k (2 * k)

/-- The variant asked about in the comment of the entry: target k^2 instead of 2*k. -/
def IsSquareTerm (k : ℕ) : Prop := Rep k (k ^ 2)

/-- Comment of A394725: "Is this equal to the numbers that have such an exponent configuration
for k^2 instead of 2*k?  Looks like the terms for k^2 are a subsequence."  Answer: no in both
directions.  22 is a term of A394725 and not of the k^2 variant; 80 is a term of the k^2 variant
and not of A394725. Source: https://oeis.org/A394725, comments section. -/
def Incomparable : Prop :=
  (IsTerm 22 ∧ ¬ IsSquareTerm 22) ∧ (IsSquareTerm 80 ∧ ¬ IsTerm 80)

end A394725

end Statements
