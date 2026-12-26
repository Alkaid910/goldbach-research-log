import Mathlib

set_option maxHeartbeats 2000000 in

theorem Conjectures.Goldbach.RoughS0QrhAlmost1p1ScalingAndFlatFloorCore : (by
  classical
  exact
    (∀ (θ ε : ℝ), 1 / 2 ≤ θ → θ < 1 → 0 < ε → ε < 1 - θ →
      let σ : ℝ := θ + ε
      θ < σ ∧ σ < 1 ∧ (1 - σ) / (1 - θ) = 1 - ε / (1 - θ) ∧
      0 < (1 - σ) / (1 - θ) ∧ (1 - σ) / (1 - θ) < 1) ∧
    ((let c : ℝ := 201 / 200;
      let η : ℝ := 29 / 40;
      let M : ℝ := c * (1 + 2 * c / η) * ((c ^ 7 - 1) / (c - 1));
      let A : ℝ := c * (26 / η);
      let Csharp : ℝ → ℝ := fun θ => M * (60 / (1 - θ) + 1) + A;
      Csharp (1 / 2) < 3300 ∧
      StrictMonoOn Csharp (Set.Ico (1 / 2 : ℝ) 1) ∧
      (∀ θ : ℝ, 1 / 2 ≤ θ → θ < 1 → Csharp θ < 1650 / (1 - θ)))) ∧
    (∀ (θ : ℝ), 1 / 2 ≤ θ → θ < 1 →
      (max (2029 / 10 : ℝ) (60 / (1 - θ) + 1) = 2029 / 10 ↔ θ ≤ 473 / 673)) ∧
    (∀ (X L ε q : ℝ), 16 ≤ X → 2 ≤ L → 0 < ε → 1 < ε * L → X ^ 2 ≤ q →
      X ≤ Real.sqrt q ∧ X / (ε * L) < Real.sqrt q)) := by
  classical
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro t e _ ht he het
    dsimp only
    have hp : 0 < 1-t := by linarith
    refine ⟨by linarith, by linarith, ?_, div_pos (by linarith) hp, ?_⟩
    · field_simp
      ring
    · rw [div_lt_iff₀ hp]
      linarith
  · dsimp only
    refine ⟨by norm_num, ?_, ?_⟩
    · intro a ha b hb hab
      have ha' : 0 < 1-a := sub_pos.mpr ha.2
      have hb' : 0 < 1-b := sub_pos.mpr hb.2
      exact add_lt_add_left (mul_lt_mul_of_pos_left (add_lt_add_left
        (div_lt_div_of_pos_left (by norm_num) hb' (by linarith)) _) (by norm_num)) _
    · intro t hl ht
      have hp : 0 < 1-t := by linarith
      norm_num
      field_simp
      linarith
  · intro t _ ht
    have hp : 0 < 1-t := by linarith
    rw [max_eq_left_iff, ← le_sub_iff_add_le, div_le_iff₀ hp]
    constructor <;> intro h <;> linarith
  · intro X L e q hx _ _ hl hq
    have h := Real.le_sqrt_of_sq_le hq
    exact ⟨h, lt_of_lt_of_le (div_lt_self (by linarith) hl) h⟩
