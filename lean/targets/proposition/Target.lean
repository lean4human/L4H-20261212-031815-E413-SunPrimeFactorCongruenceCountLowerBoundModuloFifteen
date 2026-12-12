import Mathlib

def wishpool_target_prop : Prop :=
  ∀ x : ℝ, 77 ≤ x →
    x / 15 <
      (((Finset.Icc 1 (Nat.floor x)).filter
        (fun k : ℕ => (15 : ℤ) ∣ (k : ℤ) - ((Nat.primeFactorsList k).length : ℤ))).card : ℝ)
