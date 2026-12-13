import Target

theorem wishpool_solution : wishpool_target_prop := by
  intro n k
  induction n with
  | zero =>
    simp [Nat.stirlingFirst_self, div_self, Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero k)]
  | succ n ih =>
    rw [show n.succ + k = (n + k) + 1 by omega, Nat.stirlingFirst_succ_succ,
      Nat.cast_add, Nat.cast_mul, Finset.sum_range_succ]
    have hnum : (((n + k + 1).factorial : ℕ) : ℚ) =
        ((n + k + 1 : ℕ) : ℚ) * ((n + k).factorial : ℚ) := by
      rw [Nat.factorial_succ, Nat.cast_mul]
    have hlast : (Nat.stirlingFirst (k + (n + 1)) k : ℚ) *
        ((n + k + 1).factorial : ℚ) / ((k + (n + 1)).factorial : ℚ) =
        (Nat.stirlingFirst (n + k + 1) k : ℚ) := by
      rw [show k + (n + 1) = n + k + 1 by omega]
      exact mul_div_cancel_right₀ _ (Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero _))
    rw [hlast, ih, Finset.mul_sum]
    congr 1
    refine Finset.sum_congr rfl (fun j _ => ?_)
    rw [hnum, div_eq_mul_inv, div_eq_mul_inv]
    ring
