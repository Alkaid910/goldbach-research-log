import Mathlib

open Finset

set_option maxHeartbeats 2400000 in

theorem Conjectures.Goldbach.RoughS0TwoSidedRoughPoleAndGapLpCore : (by
  classical
  exact
    (∀ (γ B : ℝ) (k0 K0 : ℕ), 0 ≤ γ → γ < 1 / 2 → 0 ≤ B → 1 ≤ k0 → k0 ≤ K0 →
      (((K0 : ℝ) * (1 - 2 * γ) - (k0 : ℝ) * (1 - γ) > 6 + 4 * B) ↔
        (6 + 4 * B + (k0 : ℝ) * (1 - γ)) / (1 - 2 * γ) < (K0 : ℝ)) ∧
      (((K0 : ℝ) * (1 - 2 * γ) - (k0 : ℝ) * (1 - γ) > 6 + 4 * B) ↔
        (6 + 4 * B + (k0 : ℝ) * γ) / (1 - 2 * γ) < ((K0 - k0 : ℕ) : ℝ))) ∧
    (((7 - (0 : ℝ)) / (1 - 2 * 0) = 7) ∧
      ((7 - (1 / 4 : ℝ)) / (1 - 2 * (1 / 4)) = 27 / 2) ∧
      ((7 + 4 * (1 : ℝ) - 1 / 4) / (1 - 2 * (1 / 4)) = 43 / 2) ∧
      ((7 - (2 / 5 : ℝ)) / (1 - 2 * (2 / 5)) = 33)) ∧
    (∀ (M : ℝ), 0 < M →
      let γ : ℝ := 1 / 2 - 1 / (M + 4)
      0 < γ ∧ γ < 1 / 2 ∧ M < (7 - γ) / (1 - 2 * γ)) ∧
    (∀ (g k0 : ℕ) (c η : ℝ) (x : Fin (g + k0) → ℝ) (hg : 1 ≤ g) (hk0 : 1 ≤ k0),
      1 < c → 0 < η →
      1 ≤ x ⟨0, by omega⟩ →
      (∀ (i : ℕ) (hi : i + 1 < g + k0), c * x ⟨i, by omega⟩ ≤ x ⟨i + 1, hi⟩) →
      2 * c * (∑ i : Fin g, x ⟨i.1, by omega⟩) ≤
        η * (∑ r : Fin k0, x ⟨g + r.1, by omega⟩) →
      (1 + 2 * c / η) * ((c ^ g - 1) / (c - 1)) ≤ ∑ i : Fin (g + k0), x i)) := by
  classical
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro g B k K _ hg _ _ hk
    have hp : 0 < 1-2*g := by linarith
    rw [div_lt_iff₀ hp, div_lt_iff₀ hp, Nat.cast_sub hk]
    constructor <;> constructor <;> intro h <;> linarith
  · norm_num
  · intro M hm
    dsimp only
    have hp : 0 < M+4 := by linarith
    have ha : 0 < 1/(M+4) := by positivity
    have hb : 1/(M+4) < 1/2 := by rw [div_lt_iff₀ hp]; linarith
    refine ⟨by linarith, by linarith, ?_⟩
    rw [lt_div_iff₀ (by linarith : 0 < 1-2*(1/2-1/(M+4)))]
    field_simp
    linarith
  · intro g k0 c η x hg hk0 hc hη hx hs ht
    have hc0 : 0 < c := by linarith
    have hpow : ∀ (i : ℕ) (hi : i < g + k0), c ^ i ≤ x ⟨i, hi⟩ := by
      intro i
      induction i with
      | zero => intro hi; simpa using hx
      | succ i ih =>
        intro hi
        rw [pow_succ']
        exact (mul_le_mul_of_nonneg_left (ih (by omega)) hc0.le).trans (hs i hi)
    let A := ∑ i : Fin g, x ⟨i.val, by omega⟩
    let B := ∑ i : Fin k0, x ⟨g + i.val, by omega⟩
    have hA : (c ^ g - 1) / (c - 1) ≤ A := by
      rw [← geom_sum_eq hc.ne' g, ← Fin.sum_univ_eq_sum_range (fun i => c ^ i)]
      exact Finset.sum_le_sum fun i _ => hpow i.val (by omega)
    have hB : 2 * c / η * A ≤ B := by
      rw [div_mul_eq_mul_div, div_le_iff₀ hη, mul_comm B]
      exact ht
    rw [Fin.sum_univ_add]
    change _ ≤ A + B
    calc
      _ ≤ (1 + 2 * c / η) * A := mul_le_mul_of_nonneg_left hA (by positivity)
      _ = A + 2 * c / η * A := by ring
      _ ≤ A + B := add_le_add le_rfl hB
