import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.HahnSeries.Summable

/-- The coefficient of `x^(-k)` in Hanna's bilateral Laurent series for row `n ≥ 1`. -/
noncomputable def HannaA391810.T (n k : ℕ) : ℚ :=
  ∑ᶠ j : ℤ,
    let xj : LaurentSeries ℚ := HahnSeries.single j 1
    (xj * (1 - xj) ^ ((n : ℤ) + j)).coeff (-(k : ℤ))

/-- COMMENT (C.8) of OEIS A391810. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 ≤ n → HannaA391810.T (2 * n) (n ^ 2) = (-1 : ℚ) ^ (n - 1) * (n : ℚ)
