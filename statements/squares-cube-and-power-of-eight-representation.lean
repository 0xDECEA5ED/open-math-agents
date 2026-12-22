import Mathlib

/-!
# Every positive integer as `x² + 2y² + z³ + 8ᵏ`

Source: https://oeis.org/A280153
Credit: @0xDECEA5ED

Zhi-Wei Sun's conjecture (part (ii) of OEIS A280153): every positive
integer `n` can be written as `x² + 2y² + z³ + 8ᵏ` with nonnegative
integers `x, y, z, k` (so `8⁰ = 1` is allowed, and any of `x, y, z`
may be zero). The theorem body stays `sorry`: a person reviews the
translation before merging.
-/

namespace OMA.S_squares_cube_and_power_of_eight_representation

theorem main : ∀ n : ℕ, 0 < n →
    ∃ x y z k : ℕ, n = x ^ 2 + 2 * y ^ 2 + z ^ 3 + 8 ^ k := by
  sorry

end OMA.S_squares_cube_and_power_of_eight_representation
