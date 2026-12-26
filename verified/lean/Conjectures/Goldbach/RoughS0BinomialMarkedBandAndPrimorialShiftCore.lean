import Mathlib.Data.Nat.Totient
import Mathlib.Data.Nat.Choose.Cast
import Mathlib.Data.Nat.Choose.Sum
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

open Finset
namespace MarkedBand
lemma mass (k : ℕ) (x y : ℝ) :
    ∑ j ∈ range (k+1), (k.choose j:ℝ)*x^j*y^(k-j) = (x+y)^k := by
  rw [add_pow]
  exact sum_congr rfl fun j _ => by ring
end MarkedBand


theorem Conjectures.Goldbach.RoughS0BinomialMarkedBandAndPrimorialShiftCore : (by
  classical
  exact
    (∀ (k K0 : ℕ) (Wstar Nstar v : ℝ),
      0 < Wstar → 0 < Nstar → 0 < v →
      let Y : ℝ := Wstar + Nstar * v
      let γ0 : ℝ := (Nstar * v) / Y
      (∑ r0 ∈ Finset.range (min K0 (k + 1)),
        ((Nstar * v) ^ r0 / (Nat.factorial r0 : ℝ)) *
          (Wstar ^ (k - r0) / (Nat.factorial (k - r0) : ℝ))) =
        (Y ^ k / (Nat.factorial k : ℝ)) *
          ∑ r0 ∈ Finset.range (min K0 (k + 1)),
            (Nat.choose k r0 : ℝ) * γ0 ^ r0 * (1 - γ0) ^ (k - r0)) ∧
    (∀ (k K0 : ℕ) (γ0 t : ℝ),
      1 ≤ K0 → 0 < γ0 → γ0 < 1 → 0 < t → t ≤ 1 →
      (k < K0 →
        ∑ r0 ∈ Finset.range (min K0 (k + 1)),
          (Nat.choose k r0 : ℝ) * γ0 ^ r0 * (1 - γ0) ^ (k - r0) = 1) ∧
      (∑ r0 ∈ Finset.range (min K0 (k + 1)),
          (Nat.choose k r0 : ℝ) * γ0 ^ r0 * (1 - γ0) ^ (k - r0) ≤
        (t ^ (K0 - 1))⁻¹ * (1 - γ0 * (1 - t)) ^ k)) ∧
    (∀ (y S : ℝ) (k : ℕ),
      0 < y → -y < S → S ≤ 0 →
      ((y + S) / y) ^ k ≤ Real.exp (((k : ℝ) / y) * S)) ∧
    (∀ (N : ℕ), 1 ≤ N →
      ∏ p ∈ N.primeFactors, (1 - 1 / (p : ℝ)) = (Nat.totient N : ℝ) / (N : ℝ))) := by
  refine ⟨?_,?_,?_,?_⟩
  · intro k K W N v hW hN hv Y g
    have hY : 0 < Y := by unfold Y; positivity
    have h : 1-g = W/Y := by
      unfold g
      field_simp
      unfold Y
      ring
    rw [h,Finset.mul_sum]
    apply sum_congr rfl
    intro r hr
    have hrk : r ≤ k := by have := mem_range.mp hr; omega
    have hf (j : ℕ) : (0:ℝ) < j.factorial := by exact_mod_cast Nat.factorial_pos j
    unfold g
    rw [Nat.cast_choose ℝ hrk,div_pow,div_pow]
    have e : Y^k=Y^r*Y^(k-r) := by rw [← pow_add,Nat.add_sub_of_le hrk]
    rw [e]
    field_simp [hf]
  · intro k K g t hK hg hg1 ht ht1
    constructor
    · intro h
      rw [min_eq_right h,MarkedBand.mass,show g+(1-g)=1 by ring,one_pow]
    · rw [← div_eq_inv_mul,le_div_iff₀ (by positivity),Finset.sum_mul,
        show 1-g*(1-t) = g*t+(1-g) by ring,← MarkedBand.mass]
      have h0 := sub_nonneg.mpr hg1.le
      refine le_trans ?_ (sum_le_sum_of_subset_of_nonneg
        (range_mono (min_le_right K (k+1))) (fun i _ _ => by positivity))
      apply sum_le_sum
      intro i hi
      have hh : i ≤ K-1 := by have := mem_range.mp hi; omega
      rw [mul_pow]
      calc
        _ ≤ (k.choose i:ℝ)*g^i*(1-g)^(k-i)*t^i :=
          mul_le_mul_of_nonneg_left (pow_le_pow_of_le_one ht.le ht1 hh) (by positivity)
        _ = _ := by ring
  · intro y S k hy hs _
    rw [show (k:ℝ)/y*S = (k:ℝ)*(S/y) by ring,Real.exp_nat_mul]
    apply pow_le_pow_left₀ (div_nonneg (by linarith) hy.le)
    rw [add_div,div_self hy.ne',add_comm]
    exact Real.add_one_le_exp _
  · intro N hN
    have h := congrArg (Rat.castHom ℝ) (Nat.totient_eq_mul_prod_factors N)
    simp only [map_natCast,map_mul,map_prod,map_sub,map_one,map_inv₀] at h
    rw [eq_div_iff (by positivity : (N:ℝ) ≠ 0),mul_comm]
    simpa only [one_div] using h.symm
