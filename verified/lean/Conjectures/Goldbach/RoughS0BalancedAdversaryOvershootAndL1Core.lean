import Mathlib

open Finset

set_option maxHeartbeats 2400000 in

theorem Conjectures.Goldbach.RoughS0BalancedAdversaryOvershootAndL1Core : (by
  classical
  exact
    (∀ (S ρ : ℝ), 0 < ρ → ρ < S →
      let cPlus : ℝ := 2 * S / (S - ρ)
      2 < cPlus ∧
      cPlus * ((S - ρ) / 2) - S = 0 ∧
      (cPlus - 1) * ((S - ρ) / 2) = (S + ρ) / 2 ∧
      (S + ρ) / 2 + (cPlus - 1) * ((S - ρ) / 2) = S + ρ) ∧
    (∀ (I : Finset ℕ) (isRough isEven : ℕ → Prop) (Λ ν : ℕ → ℝ) (M : ℝ),
      (∀ n ∈ I, 0 ≤ Λ n) → (∀ n ∈ I, 0 ≤ ν n) →
      (∀ n ∈ I, ¬ isRough n → ν n = Λ n) →
      (∀ n ∈ I, isRough n → ¬ isEven n → ν n = 0) →
      (∑ n ∈ I, ν n) = (∑ n ∈ I, Λ n) →
      0 < (∑ n ∈ I.filter (fun n => isRough n ∧ isEven n), Λ n) →
      (∀ n ∈ I, isRough n → isEven n → ν n ≤ M * Λ n) →
      let S : ℝ := ∑ n ∈ I.filter isRough, Λ n
      let Se : ℝ := ∑ n ∈ I.filter (fun n => isRough n ∧ isEven n), Λ n
      let So : ℝ := ∑ n ∈ I.filter (fun n => isRough n ∧ ¬ isEven n), Λ n
      S / Se ≤ M ∧ (Se < So → 2 < M)) ∧
    (∀ (I : Finset ℕ) (isRough isEven : ℕ → Prop) (Λ ν : ℕ → ℝ),
      (∀ n ∈ I, 0 ≤ Λ n) →
      let S : ℝ := ∑ n ∈ I.filter isRough, Λ n
      let Se : ℝ := ∑ n ∈ I.filter (fun n => isRough n ∧ isEven n), Λ n
      let So : ℝ := ∑ n ∈ I.filter (fun n => isRough n ∧ ¬ isEven n), Λ n
      0 < Se →
      (∀ n ∈ I, ¬ isRough n → ν n = Λ n) →
      (∀ n ∈ I, isRough n → ¬ isEven n → ν n = 0) →
      (∀ n ∈ I, isRough n → isEven n → ν n = (S / Se) * Λ n) →
      (∑ n ∈ I, |ν n - Λ n|) = 2 * So) ∧
    ((2 : ℝ) < (1 + Real.log 2) / Real.log 2 ∧
      (244 / 100 : ℝ) < (1 + Real.log 2) / Real.log 2)) := by
  classical
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro S r hr hrs
    have hp : 0 < S-r := sub_pos.mpr hrs
    dsimp only
    refine ⟨(lt_div_iff₀ hp).mpr (by linarith), ?_, ?_, ?_⟩ <;> field_simp <;> ring
  · intro I isRough isEven Λ ν M _ _ hout hodd htot hpos hcap S Se So
    change 0 < Se at hpos
    have hrest : (∑ n ∈ I.filter (fun n => ¬ isRough n), ν n) =
        ∑ n ∈ I.filter (fun n => ¬ isRough n), Λ n := by
      apply Finset.sum_congr rfl
      intro n hn
      exact hout n (Finset.mem_filter.mp hn).1 (Finset.mem_filter.mp hn).2
    rw [← Finset.sum_filter_add_sum_filter_not I isRough ν,
        ← Finset.sum_filter_add_sum_filter_not I isRough Λ, hrest] at htot
    have hR : (∑ n ∈ I.filter isRough, ν n) = S := add_right_cancel htot
    have hsplit : Se + So = S := by
      simpa only [Se, So, S, Finset.filter_filter] using
        Finset.sum_filter_add_sum_filter_not (I.filter isRough) isEven Λ
    have hup : S ≤ M * Se := by
      rw [← hR, ← Finset.sum_filter_add_sum_filter_not (I.filter isRough) isEven ν]
      have hz : (∑ n ∈ (I.filter isRough).filter (fun n => ¬ isEven n), ν n) = 0 := by
        apply Finset.sum_eq_zero
        intro n hn
        obtain ⟨hr, he⟩ := Finset.mem_filter.mp hn
        exact hodd n (Finset.mem_filter.mp hr).1 (Finset.mem_filter.mp hr).2 he
      rw [hz, add_zero, Finset.filter_filter]
      unfold Se
      rw [Finset.mul_sum]
      apply Finset.sum_le_sum
      intro n hn
      obtain ⟨hnI, hr, he⟩ := Finset.mem_filter.mp hn
      exact hcap n hnI hr he
    exact ⟨(div_le_iff₀ hpos).mpr hup, fun h => lt_of_mul_lt_mul_right
      (show 2 * Se < M * Se by linarith) hpos.le⟩

  · intro I isRough isEven Λ ν hΛ
    intro S Se So hSe hnr ho he
    have hsplit : S = Se + So := by
      dsimp only [S, Se, So]
      rw [Finset.sum_filter, Finset.sum_filter, Finset.sum_filter,
        ← Finset.sum_add_distrib]
      refine Finset.sum_congr rfl ?_
      intro n hn
      by_cases hr : isRough n <;> by_cases hv : isEven n <;> simp [hr, hv]
    have hSo : 0 ≤ So := by
      exact Finset.sum_nonneg fun n hn => hΛ n (Finset.mem_filter.mp hn).1
    have hc : 0 ≤ S / Se - 1 := by
      apply sub_nonneg.mpr
      apply (le_div_iff₀ hSe).mpr
      linarith
    calc
      (∑ n ∈ I, |ν n - Λ n|) = (S / Se - 1) * Se + So := by
        conv_rhs =>
          arg 1
          arg 2
          unfold Se
        conv_rhs =>
          arg 2
          unfold So
        rw [Finset.mul_sum, Finset.sum_filter, Finset.sum_filter,
          ← Finset.sum_add_distrib]
        refine Finset.sum_congr rfl ?_
        intro n hn
        by_cases hr : isRough n
        · by_cases hv : isEven n
          · rw [he n hn hr hv, ← sub_one_mul,
              abs_of_nonneg (mul_nonneg hc (hΛ n hn))]
            simp [hr, hv]
          · simp [hr, hv, ho n hn hr hv, abs_of_nonneg (hΛ n hn)]
        · simp [hr, hnr n hn hr]
      _ = 2 * So := by
        rw [sub_mul, div_mul_cancel₀ _ hSe.ne']
        linarith

  · have h := Real.log_two_lt_d9
    have hp : 0 < Real.log 2 := Real.log_pos (by norm_num)
    rw [lt_div_iff₀ hp, lt_div_iff₀ hp]
    constructor <;> linarith
