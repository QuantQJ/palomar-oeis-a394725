# The question in OEIS A394725: the targets 2k and k^2 give incomparable sets

Lean 4 / Mathlib proof that the two conditions compared in a question of
[A394725](https://oeis.org/A394725) are incomparable.

A394725 (by Leo Hennig, Mar 30 2026) lists the numbers k such that the sum of the proper divisors
of k, each raised to some power greater than zero, is equal to 2k. The entry asks: "Is this equal
to the numbers that have such an exponent configuration for k^2 instead of 2*k? Looks like the
terms for k^2 are a subsequence." The theorem `OeisA394725.incomparable` says:

- 22 is a term of A394725 (1 + 2^5 + 11 = 44) and has no such configuration for 22^2 = 484;
- 80 has such a configuration for 80^2 = 6400 and is not a term of A394725.

So the answer is no, and the terms for k^2 are not a subsequence either. Nothing else about the
two sets is proved.

## Files

- `Challenge.lean`: the definitions and the statement, with `sorry` in place of the proof. Imports only Mathlib.
- `Solution.lean`: the same text with the proof, which uses `OeisA394725/Proof.lean`.
- `OeisA394725/Proof.lean`: the proof, ported to Lean's module system from `lean-verified/Proofs/A394725.lean` of
  [QuantQJ/oeis-proofs](https://github.com/QuantQJ/oeis-proofs/tree/480dcbe0bea4445db630804f579a7ce58700ba2e/lean-verified) with no change to statements or proofs
  (`PORTING.md`).
- `Statements.lean`: the claim as a `Prop`, importing only Mathlib, with no proofs.
- `Verify.lean`: proves the `Prop` of `Statements.lean` from the proof and from `Solution.lean`, and prints the axioms.
- `comparator.json`, `formalization.yaml`: Palomar registry metadata. `formalization.yaml` lists the
  differences between the Lean statement and the wording of the OEIS entry (`fidelity.divergences`).
- `verification/`: record of the local build and checks.

## Building

Lean 4.35.0 (`lean-toolchain`), Mathlib v4.35.0 (`lake-manifest.json`, revision
56a005855ea17e0b0958f73ec801ae140b0a1679); no other dependency.

    lake exe cache get
    lake build

Axioms of `OeisA394725.incomparable`: `propext`, `Classical.choice`, `Quot.sound`.

## How this was made

The Lean proof was written by AI coding agents directed by the author, James Campbell Ross Stuart Kerr, and compiled
locally. It has not been reviewed by a third party, and no written proof of the statement is an
approved comment of the OEIS entry.

## Feedback

- If you know an earlier statement, proof or formalization of a result here, please [open an issue](https://github.com/QuantQJ/palomar-oeis-a394725/issues/new) with the reference.
- Reports of an error, a gap in a proof, or a statement that does not say what this README claims are welcome the same way.

## Licence

Apache-2.0 (`LICENSE`).
