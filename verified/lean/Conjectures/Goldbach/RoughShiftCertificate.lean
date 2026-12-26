import Conjectures.Goldbach.RoughShiftCertificate.Energy


theorem Conjectures.Goldbach.RoughShiftCertificate : (by
  classical
  exact ∀ N : ℕ, 4 ≤ N → Even N →
    let L := Real.log (N:ℝ)
    let Y := 2 * (∏' p : Nat.Primes, if 2 < p.1 then
      1-1/((p.1:ℝ)-1)^2 else 1) *
      (∏ p ∈ N.primeFactors.filter (fun p => 2 < p), ((p:ℝ)-1)/((p:ℝ)-2)) *
      (N:ℝ)/L^2
    let z := (N:ℝ) ^ (50/309:ℝ)
    let R : Finset ℕ := (Finset.Ico 2 N).filter (fun n : ℕ => ∀ p : ℕ, p ∈ n.primeFactors → z ≤ (p:ℝ))
    let B := R.filter (fun n => ¬ n.Prime ∧ (N-n).Prime)
    let F := fun (A : Finset ℕ) =>
      ∑ a ∈ A, ∑ b ∈ A.erase a,
        (((B ×ˢ B).filter (fun uv => uv.1 + a = uv.2 + b)).card : ℝ)
    let G := (((Finset.range N).filter (fun p => p.Prime ∧ (N-p).Prime)).card:ℝ)
    0 < Y → (326/100 * Y - G) * L ≤
      (∑ n ∈ R, (Real.log n - ArithmeticFunction.vonMangoldt n) *
         ((if (N-n).Prime then (1:ℝ) else 0))) →
    (∃ A : Finset ℕ, (∀ a ∈ A, 100 * a ≤ N) ∧
      10 * (N:ℝ) ≤ (A.card:ℝ) * Y ∧
      (N:ℝ) * F A ≤ 10 * ((A.card:ℝ) * Y)^2) → Y / 50 < G) := by
  classical
  intro N hN _ L Y z R B F G hY hl h
  obtain ⟨A,ha,hw,hf⟩ := h
  have hr (u : ℕ) (hu : u ∈ R) : 2 ≤ u ∧ u < N :=
    Finset.mem_Ico.mp (Finset.mem_filter.mp hu).1
  have hb (u : ℕ) (hu : u ∈ B) : u < N := (hr u (Finset.mem_filter.mp hu).1).2
  have lp : 0 < L := Real.log_pos (by exact_mod_cast (show 1 < N by omega))
  have hsum : (326/100 * Y - G) * L ≤ (B.card : ℝ) * L := by
    apply hl.trans
    change _ ≤ (((R.filter (fun n => ¬ n.Prime ∧ (N-n).Prime)).card) : ℝ) * L
    rw [← nsmul_eq_mul, ← Finset.sum_const, Finset.sum_filter (fun u : ℕ => ¬ u.Prime ∧ (N-u).Prime)]
    refine Finset.sum_le_sum fun u hu => ?_
    by_cases hp : u.Prime
    · simp [hp, ArithmeticFunction.vonMangoldt_apply_prime hp]
    by_cases hq : (N-u).Prime
    · simp only [hp, hq, not_false_eq_true, and_self, if_true, mul_one]
      have hh := hr u hu
      exact (sub_le_self (Real.log u) (ArithmeticFunction.vonMangoldt_nonneg (n := u))).trans
        (Real.log_le_log (by exact_mod_cast (show 0 < u by omega)) (by exact_mod_cast hh.2.le))
    · simp [hq]
  have bl := le_of_mul_le_mul_right hsum lp
  by_contra! hbad
  have ht : 324/100 * Y ≤ (B.card:ℝ) := by linarith
  apply RoughCertificate.excess N ((A.card : ℝ)*Y) ((A.card:ℝ)*B.card) (F A)
    (by positivity) hw _ hf (RoughCertificate.energy N B A hb ha)
  rw [← mul_assoc, mul_comm (324/100:ℝ), mul_assoc]
  exact mul_le_mul_of_nonneg_left ht (Nat.cast_nonneg _)
