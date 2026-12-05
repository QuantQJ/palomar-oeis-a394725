module

public import Mathlib
public import OeisA394725.Proof

/-!
# The question in OEIS A394725: the targets 2k and k^2 give incomparable sets

OEIS A394725 (https://oeis.org/A394725, by Leo Hennig, Mar 30 2026) has the name

> Numbers k such that the sum of its proper divisors, each to some power greater than zero, is
> equal to 2*k.

For example 48 is a term: its proper divisors are 1, 2, 3, 4, 6, 8, 12, 16, 24 and
1 + 2^2 + 3^2 + 4^2 + 6 + 8 + 12 + 16 + 24 = 96. A comment of the entry (unsigned; it is in the
author's submission of Mar 30 2026) asks:

> Is this equal to the numbers that have such an exponent configuration for k^2 instead of 2*k?
> Looks like the terms for k^2 are a subsequence.

The theorem `OeisA394725.incomparable` answers no, in both directions: 22 is a term of A394725
and has no such configuration for 22^2 = 484, and 80 has such a configuration for 80^2 = 6400
and is not a term of A394725. So the two sets are different and neither contains the other.

This file is `Challenge.lean` with the proof filled in. The proof is `A394725.twentyTwo` and
`A394725.eighty` of the module `OeisA394725.Proof`, which are stated for definitions with the same
bodies in the namespace `A394725`.
-/

@[expose] public section

namespace OeisA394725

/-- `Rep k T`: the sum of the proper divisors of `k`, each raised to some power greater than
zero, can be made equal to `T`. That is, there is a choice of an exponent `e d > 0` for every
proper divisor `d` of `k` (the divisors of `k` other than `k`) such that the sum of `d ^ e d`
over the proper divisors is `T`. -/
def Rep (k T : ℕ) : Prop :=
  ∃ e : ℕ → ℕ, (∀ d ∈ k.properDivisors, 0 < e d) ∧ ∑ d ∈ k.properDivisors, d ^ e d = T

/-- A394725, name line: "Numbers k such that the sum of its proper divisors, each to some power
greater than zero, is equal to 2*k." -/
def IsTerm (k : ℕ) : Prop := Rep k (2 * k)

/-- The variant asked about in the comment of the entry: target k^2 instead of 2*k. -/
def IsSquareTerm (k : ℕ) : Prop := Rep k (k ^ 2)

/-- **Answer to the question in OEIS A394725** ("Is this equal to the numbers that have such an
exponent configuration for k^2 instead of 2*k? Looks like the terms for k^2 are a subsequence."):
no, and the terms for k^2 are not a subsequence either. 22 is a term of A394725 and not of the
k^2 variant; 80 is a term of the k^2 variant and not of A394725. -/
theorem incomparable :
    (IsTerm 22 ∧ ¬ IsSquareTerm 22) ∧ (IsSquareTerm 80 ∧ ¬ IsTerm 80) := by
  exact ⟨A394725.twentyTwo, A394725.eighty⟩

end OeisA394725
