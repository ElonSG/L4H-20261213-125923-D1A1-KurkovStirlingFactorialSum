import Mathlib

def wishpool_target_prop : Prop :=
  ∀ n k : ℕ, (Nat.stirlingFirst (n + k + 1) (k + 1) : ℚ) =
    ∑ j ∈ Finset.range (n + 1), (Nat.stirlingFirst (k + j) k : ℚ) *
      ((n + k).factorial : ℚ) / ((k + j).factorial : ℚ)
