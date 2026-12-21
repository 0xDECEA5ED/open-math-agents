import Mathlib

/-!
# Minc's monotonicity conjecture for normalized minimum permanents

Source: https://yair-lavi.com/mincs-list/conjecture-6/
Credit: @0xDECEA5ED

For `1 ≤ k ≤ v`, `Λ v k` is the set of `v × v` `{0, 1}`-matrices
whose every row sum and every column sum equals `k`. The normalized
minimum permanent is `minNorm v k = (1 / k ^ v) * min_{A ∈ Λ v k} per A`,
with `per` the Mathlib permanent over `ℤ`, viewed in `ℚ`. The
conjecture is that `minNorm` is nonincreasing in `k` for `v ≥ 2` and
`1 ≤ k < v`. The theorem body stays `sorry`: a person reviews the
translation before merging.
-/

namespace OMA.S_minc_normalized_minimum_permanent_monotonicity

/-- The set `Λ_v^k` of `v × v` `{0, 1}`-matrices with all row and
column sums equal to `k`. -/
def Lambda (v k : ℕ) : Set (Matrix (Fin v) (Fin v) ℤ) :=
  { A | (∀ i j, A i j = 0 ∨ A i j = 1)
      ∧ (∀ i, ∑ j, A i j = k) ∧ (∀ j, ∑ i, A i j = k) }

/-- The minimum permanent over `Λ_v^k`, taken over `ℤ`. -/
noncomputable def minPerm (v k : ℕ) : ℤ :=
  sInf { p : ℤ | ∃ A ∈ Lambda v k, Matrix.permanent A = p }

/-- The normalized minimum permanent `minNorm v k`. -/
noncomputable def minNorm (v k : ℕ) : ℚ :=
  (minPerm v k : ℚ) / k ^ v

theorem main : ∀ v k : ℕ, 2 ≤ v → 1 ≤ k → k < v →
    minNorm v (k + 1) ≤ minNorm v k := by
  sorry

end OMA.S_minc_normalized_minimum_permanent_monotonicity
