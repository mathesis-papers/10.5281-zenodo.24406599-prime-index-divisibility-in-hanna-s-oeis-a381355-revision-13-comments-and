import Mathlib

-- Paul D. Hanna's A393866, revision 17, supplies the shifted series.
-- Hanna's A393868, revision 9, records the even-length observation.
-- Haobo Ma and Wenlin Zhang give the written finite maximal run argument.
-- The source establishes a unique rational solution with integer coefficients.
-- Its displayed prefix is 1, 1, 2, 10, so the initial maximal run is [0, 1].
-- The manuscript credits generating_coeff_pair for pairing and a393867_odd for logarithmic oddness.
-- The manuscript reports finite computational checks of pairs and completed runs.
def wishpool_target_prop : Prop :=
  let p : ℕ → ℕ := fun n => Nat.nth Nat.Prime (n - 1)
  let coeffZ : ℕ → PowerSeries ℤ → ℤ :=
    fun j U => PowerSeries.coeff (R := ℤ) j U
  let shifted : PowerSeries ℤ → Prop := fun U =>
    coeffZ 0 U = 1 ∧
      ∀ n : ℕ, 1 ≤ n →
        coeffZ n (U ^ (p n)) = (p n : ℤ) * coeffZ (n - 1) (U ^ (p n))
  let parity : PowerSeries ℤ → ℕ → ZMod 2 :=
    fun U j => (coeffZ j U : ZMod 2)
  -- The proof derives adjacent pair equality by reducing the full recurrence
  -- modulo two and inducting on k using the equation at n = 2 * k + 1.
  let finiteMaximalRun : PowerSeries ℤ → ℕ → ℕ → Prop := fun U a b =>
    a ≤ b ∧
      (∀ j : ℕ, a ≤ j → j ≤ b → parity U j = parity U a) ∧
      (0 < a → parity U (a - 1) ≠ parity U a) ∧
      parity U (b + 1) ≠ parity U b
  ∀ U : PowerSeries ℤ, shifted U →
    ∀ a b : ℕ, finiteMaximalRun U a b → Even (b + 1 - a)
