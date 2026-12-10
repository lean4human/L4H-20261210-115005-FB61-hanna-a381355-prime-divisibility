import Mathlib.RingTheory.PowerSeries.Derivative
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.NumberTheory.PrimeCounting

/-- The prime index starts at one. -/
noncomputable def hannaA381355Prime (n : ℕ) : ℕ :=
  Nat.nth Nat.Prime (n - 1)

/-- The normalized source for OEIS A381353. -/
def hannaA381355IsSource (F : PowerSeries ℚ) : Prop :=
  PowerSeries.coeff 0 F = 1 ∧ PowerSeries.coeff 1 F = 1 ∧
    ∀ n : ℕ, 1 < n → PowerSeries.coeff n (F ^ hannaA381355Prime n) = 0

/-- Source existence and Hanna's divisibility conjecture for OEIS A381355. -/
def wishpool_target_prop : Prop :=
  (∃ F : PowerSeries ℚ, hannaA381355IsSource F) ∧
    ∀ F : PowerSeries ℚ, hannaA381355IsSource F →
      ∀ n : ℕ, 1 < n →
        ∃ z : ℤ,
          PowerSeries.coeff (n - 1) (PowerSeries.derivative F * F⁻¹) =
            (hannaA381355Prime n : ℚ) * (z : ℚ)
