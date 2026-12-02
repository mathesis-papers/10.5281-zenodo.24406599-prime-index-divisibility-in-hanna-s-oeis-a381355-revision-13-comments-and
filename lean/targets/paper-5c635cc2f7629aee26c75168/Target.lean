import Mathlib

open scoped BigOperators

def wishpool_target_prop : Prop :=
  let coeff : ℕ → PowerSeries ℚ → ℚ :=
    fun j F => PowerSeries.coeff (R := ℚ) j F
  let logCoeff : PowerSeries ℚ → PowerSeries ℚ → ℕ → ℚ :=
    fun F G j =>
      ∑ i ∈ Finset.range (j + 1),
        ((i + 1 : ℕ) : ℚ) * coeff (i + 1) F * coeff (j - i) G
  ∀ (c : ℤ) (d : ℕ → ℤ) (m : ℕ → ℕ),
    (∀ n : ℕ, 2 ≤ n → 0 < m n ∧ Nat.Coprime (m n) (Nat.factorial n)) →
    let equations : PowerSeries ℚ → Prop := fun F =>
      coeff 0 F = 1 ∧
      coeff 1 F = (c : ℚ) ∧
      (∀ n : ℕ, 2 ≤ n → coeff n (F ^ (m n)) = (m n : ℚ) * (d n : ℚ))
    ∃ F : PowerSeries ℚ,
      equations F ∧
      (∀ H : PowerSeries ℚ, equations H → H = F) ∧
      (∀ j : ℕ, ∃ z : ℤ, coeff j F = (z : ℚ)) ∧
      ∃ G : PowerSeries ℚ,
        F * G = 1 ∧
        (∀ j : ℕ, ∃ z : ℤ, coeff j G = (z : ℚ)) ∧
        (∀ j : ℕ, ∃ a : ℤ, logCoeff F G j = (a : ℚ)) ∧
        (∀ n : ℕ, 2 ≤ n → ∃ a : ℤ,
          logCoeff F G (n - 1) = (a : ℚ) ∧
          (m n : ℤ) ∣ (a - (n : ℤ) * d n))
