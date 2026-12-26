import Mathlib.NumberTheory.LSeries.WeakPNT
open Filter Topology Finset

theorem Conjectures.Goldbach.AtgPrimeMassFloor : (by
  classical
  let Ev (pred : ℕ → Prop) := ∃ n₀ : ℕ, 40003 ≤ n₀ ∧ ∀ n ≥ n₀, Even n → pred n
  let l (n : ℕ) := Real.log n
  let pr (x : ℕ) := if x.Prime then l x else 0
  exact Ev fun n => (99/100:ℝ)*n ≤ ∑ x ∈ Finset.Icc 3 (n-3), pr x) := by
  classical
  have hh := Chebyshev.tendsto_theta_div_atTop.comp
    (tendsto_natCast_atTop_atTop (R := ℝ))
  obtain ⟨N,hN⟩ := eventually_atTop.1
    (hh.eventually (lt_mem_nhds (show (199:ℝ)/200 < 1 by norm_num)))
  refine ⟨N + 40003, by omega, ?_⟩
  intro n hn _
  let m := n - 3
  have hm : 2 ≤ m := by unfold m; omega
  have h₁ : (199:ℝ)/200 < Chebyshev.theta m / m := hN m (by unfold m; omega)
  have h₂ := (lt_div_iff₀ (show (0:ℝ) < m by exact_mod_cast (show 0 < m by omega))).mp h₁
  have e : (Ioc 0 m).filter Nat.Prime = insert 2 ((Icc 3 m).filter Nat.Prime) := by
    ext x
    simp only [mem_filter, mem_Ioc, mem_insert, mem_Icc]
    constructor
    · rintro ⟨⟨_,h⟩,hp⟩
      have := hp.two_le
      exact or_iff_not_imp_left.mpr fun hx => ⟨⟨by omega,h⟩,hp⟩
    · rintro (rfl | ⟨⟨h,k⟩,hp⟩)
      · exact ⟨⟨by decide,hm⟩,Nat.prime_two⟩
      · exact ⟨⟨by omega,k⟩,hp⟩
  rw [Chebyshev.theta, Nat.floor_natCast, e, sum_insert (by simp)] at h₂
  change (99/100:ℝ)*n ≤ ∑ x ∈ Icc 3 m, if x.Prime then Real.log x else 0
  rw [← sum_filter]
  have hm' : (m:ℝ) + 3 = n := by exact_mod_cast (show m+3=n by unfold m; omega)
  have hn' : (40003:ℝ) ≤ n := by exact_mod_cast (show 40003 ≤ n by omega)
  norm_num only [Nat.cast_ofNat] at h₂
  linarith [Real.log_le_sub_one_of_pos (show (0:ℝ)<2 by norm_num)]
