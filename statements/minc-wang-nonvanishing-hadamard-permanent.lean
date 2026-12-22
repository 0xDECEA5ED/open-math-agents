import Mathlib

/-!
# Nonvanishing of the permanent of Hadamard matrices of order greater than two

Source: https://yair-lavi.com/mincs-list/problem-5/
Credit: @0xDECEA5ED

Wang's conjecture: for every integer `n > 2`, every `n × n` Hadamard
matrix `H` (entries in `{+1, -1}` with `H * Hᵀ = n • 1`) has
nonzero permanent. The permanent is Mathlib's `Matrix.permanent`.
The theorem body stays `sorry`: a person reviews the translation
before merging.
-/

namespace OMA.S_minc_wang_nonvanishing_hadamard_permanent

theorem main : ∀ n : ℕ, 2 < n → ∀ H : Matrix (Fin n) (Fin n) ℤ,
    (∀ i j, H i j = 1 ∨ H i j = -1) →
    H * H.transpose = (n : ℤ) • (1 : Matrix (Fin n) (Fin n) ℤ) →
    Matrix.permanent H ≠ 0 := by
  sorry

end OMA.S_minc_wang_nonvanishing_hadamard_permanent
