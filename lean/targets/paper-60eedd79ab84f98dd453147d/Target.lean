import Mathlib

-- Written proof of reconstruction by Haobo Ma and Wenlin Zhang.
-- A381353, revision 19, gives Paul D. Hanna's source series.
-- A381355, revision 13, EXAMPLE, gives Hanna's reconstruction identity.
noncomputable def wishpool_target_prop : Prop :=
  let coefficient : ℕ → PowerSeries ℚ → ℚ := by
    first
    | exact fun j F => PowerSeries.coeff j F
    | exact fun j F => PowerSeries.coeff ℚ j F
  let primeAt : ℕ → ℕ := fun n => Nat.nth Nat.Prime (n - 1)
  let isSource : PowerSeries ℚ → Prop := fun F =>
    coefficient 0 F = 1 ∧ coefficient 1 F = 1 ∧
      (∀ n : ℕ, 2 ≤ n → coefficient n (F ^ (primeAt n)) = 0)
  let formalDerivative : PowerSeries ℚ → PowerSeries ℚ := fun F =>
    PowerSeries.mk (fun j => ((j + 1 : ℕ) : ℚ) * coefficient (j + 1) F)
  let formalExp : PowerSeries ℚ → PowerSeries ℚ := fun S =>
    PowerSeries.mk (fun j =>
      (Finset.range (j + 1)).sum (fun k =>
        coefficient j (S ^ k) / (Nat.factorial k : ℚ)))
  ∀ F : PowerSeries ℚ, isSource F →
    let L := formalDerivative F * F⁻¹
    -- The offset-one term a_(j+1) has degree j in L.
    let aSucc : ℕ → ℚ := fun j => coefficient j L
    let S : PowerSeries ℚ := PowerSeries.mk (fun
      | 0 => 0
      | j + 1 => aSucc j / ((j + 1 : ℕ) : ℚ))
    F = formalExp S
