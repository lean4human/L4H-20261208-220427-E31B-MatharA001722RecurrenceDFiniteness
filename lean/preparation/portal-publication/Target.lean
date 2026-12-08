import Mathlib.Algebra.Polynomial.Taylor
import Mathlib.RingTheory.PowerSeries.Derivative

open scoped BigOperators

/-- The signed Stirling number of the first kind, as a falling-product coefficient. -/
noncomputable def MatharA001722Target.s (N K : ℕ) : ℤ :=
  (∏ i ∈ Finset.range N, (Polynomial.X - Polynomial.C (i : ℤ))).coeff K

/-- The inclusive sum in Borislav Crstici's formula for A001722. -/
noncomputable def MatharA001722Target.a (n : ℕ) : ℤ :=
  ∑ k ∈ Finset.range (n + 1),
    (-1 : ℤ) ^ (n + k) * ((k + 2).choose 2 : ℤ) * (5 : ℤ) ^ k * s (n + 2) (k + 2)

/-- The ordinary formal power series of the same sequence over ℚ. -/
noncomputable def MatharA001722Target.G : PowerSeries ℚ :=
  PowerSeries.mk (fun n => (a n : ℚ))

/-- Mathar's three-lag recurrence and D-finiteness of the ordinary series. -/
def wishpool_target_prop : Prop :=
  (∀ n : ℕ, 3 ≤ n →
    MatharA001722Target.a n + 3 * (-(n : ℤ) - 5) * MatharA001722Target.a (n - 1) +
      (3 * (n : ℤ)^2 + 27 * (n : ℤ) + 61) * MatharA001722Target.a (n - 2) -
      ((n : ℤ) + 4)^3 * MatharA001722Target.a (n - 3) = 0) ∧
  (∃ (r : ℕ) (p : ℕ → Polynomial ℚ),
    (∃ j : ℕ, j ≤ r ∧ p j ≠ 0) ∧
    (∑ j ∈ Finset.range (r + 1),
      (p j : PowerSeries ℚ) *
        (PowerSeries.derivative^[j]) MatharA001722Target.G) = 0)
