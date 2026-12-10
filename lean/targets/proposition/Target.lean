import Mathlib

open Polynomial
open scoped BigOperators

noncomputable def wishpool_veroneseDigitPolynomial (p : ℕ) : ℕ[X] :=
  ∑ k ∈ Finset.range p, X ^ k

noncomputable def wishpool_veroneseDigitCoefficient (p m : ℕ) (k : ℤ) : ℕ :=
  if 0 ≤ k then ((wishpool_veroneseDigitPolynomial p) ^ m).coeff k.toNat else 0

/-- The values of the two `Fin` indices are one less than the paper's indices. -/
noncomputable def wishpool_veroneseDeterminingMatrix (p m r : ℕ) :
    Matrix (Fin (m - r - 1)) (Fin (m - r - 1)) ℝ :=
  Matrix.of fun i j =>
    wishpool_veroneseDigitCoefficient p m
      ((p : ℤ) * ((r : ℤ) + i.val + 1) - ((r : ℤ) + j.val + 1))

/-- The characteristic polynomial of the determining matrix has simple complex roots. -/
def wishpool_target_prop : Prop :=
  ∀ p m r : ℕ, Nat.Prime p → 0 < r → r + 1 < m →
    ∃ roots : Fin (m - r - 1) → ℂ, Function.Injective roots ∧
      ((wishpool_veroneseDeterminingMatrix p m r).map Complex.ofRealHom).charpoly =
        ∏ i, (X - C (roots i))
