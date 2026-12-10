import Mathlib.Data.Complex.Basic
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic

/-- The four coefficients and all nine seed entries are one. -/
def beluhovIsUnitSomos9 (s : ℤ → ℂ) : Prop :=
  (∀ j : Fin 9, s (j.val : ℤ) = 1) ∧
  (∀ i : ℤ, s i ≠ 0) ∧
  ∀ i : ℤ, s i * s (i + 9) =
    s (i + 1) * s (i + 8) + s (i + 2) * s (i + 7) +
      s (i + 3) * s (i + 6) + s (i + 4) * s (i + 5)

/-- The minor at diagonal offsets d and anti-diagonal offsets e of the same parity. -/
noncomputable def beluhovSomos9HalfDiamondMinor {k : ℕ}
    (s : ℤ → ℂ) (d e : Fin k → ℤ) : ℂ :=
  (Matrix.of fun i j : Fin k =>
    s ((d i + e j) / 2) * s ((e j - d i) / 2)).det

/-- Every positive size admits a nonzero half-diamond minor. -/
def wishpool_target_prop : Prop :=
  ∀ s : ℤ → ℂ, beluhovIsUnitSomos9 s →
    ∀ r : ℕ, ∃ d e : Fin (r + 1) → ℤ,
      Function.Injective d ∧ Function.Injective e ∧
      (∀ i j, d i % 2 = e j % 2) ∧
      ((∀ i j, d i % 4 = d j % 4) ∨ (∀ i j, e i % 4 = e j % 4)) ∧
      beluhovSomos9HalfDiamondMinor s d e ≠ 0
