import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
open Finset
namespace RoughCertificate

set_option maxHeartbeats 900000 in
theorem energy (N : ℕ) (B A : Finset ℕ)
    (hB : ∀ u ∈ B, u < N) (hA : ∀ a ∈ A, 100 * a ≤ N) :
    ((A.card : ℝ) * B.card)^2 ≤ (101/100 * (N : ℝ)) *
      ((∑ a ∈ A, ∑ b ∈ A.erase a,
        (((B ×ˢ B).filter (fun uv => uv.1 + a = uv.2 + b)).card : ℝ)) +
        (A.card : ℝ) * B.card) := by
  let S := range (N + N / 100)
  let T (a j : ℕ) := ∑ u ∈ B, if u+a = j then (1:ℝ) else 0
  let K (a b : ℕ) := (((B ×ˢ B).filter (fun uv => uv.1+a = uv.2+b)).card : ℝ)
  have mem (a : ℕ) (ha : a ∈ A) (u : ℕ) (hu : u ∈ B) : u+a ∈ S := by
    apply mem_range.mpr
    have := hA a ha
    have := hB u hu
    omega
  have mass : (∑ j ∈ S, ∑ a ∈ A, T a j) = (A.card : ℝ) * B.card := by
    rw [sum_comm, ← nsmul_eq_mul, ← sum_const]
    refine sum_congr rfl fun a ha => ?_
    unfold T
    rw [sum_comm]
    simp [sum_ite_eq,filter_eq_self.mpr (mem a ha)]
  have dot (a : ℕ) (ha : a ∈ A) (b : ℕ) :
      ∑ j ∈ S, T a j * T b j = K a b := by
    unfold T K
    rw [card_filter, sum_product]
    push_cast
    simp_rw [sum_mul_sum]
    rw [sum_comm]
    refine sum_congr rfl fun u hu => ?_
    rw [sum_comm]
    refine sum_congr rfl fun v _ => ?_
    rw [sum_eq_single_of_mem (u+a) (mem a ha u hu)]
    · simp [eq_comm]
    · intro j _ hj
      simp [Ne.symm hj]
  have diag (a : ℕ) : K a a = (B.card : ℝ) := by
    unfold K
    rw [card_filter,sum_product]
    simp
  have sq : (∑ j ∈ S, (∑ a ∈ A, T a j)^2) =
      (∑ a ∈ A, ∑ b ∈ A.erase a, K a b) + (A.card:ℝ)*B.card := by
    simp_rw [pow_two, sum_mul_sum]
    rw [sum_comm, ← nsmul_eq_mul, ← sum_const, ← sum_add_distrib]
    refine sum_congr rfl fun a ha => ?_
    rw [sum_comm, ← diag a, sum_erase_add _ _ ha]
    exact sum_congr rfl fun b _ => dot a ha b
  have c := sum_mul_sq_le_sq_mul_sq S (fun _ => (1:ℝ)) (fun j => ∑ a ∈ A, T a j)
  simp only [one_mul, one_pow, sum_const, nsmul_eq_mul, mul_one, mass] at c
  have cap : (S.card : ℝ) ≤ 101/100 * (N:ℝ) := by
    have e : 100 * S.card ≤ 101*N := by simp only [S,card_range]; omega
    have er : 100 * (S.card:ℝ) ≤ 101 * N := by exact_mod_cast e
    linarith
  exact c.trans ((mul_le_mul_of_nonneg_right cap (sum_nonneg fun _ _ => sq_nonneg _)).trans_eq
    (congrArg (fun x : ℝ => 101/100 * (N:ℝ) * x) sq))

theorem excess (n x t f : ℝ) (hn : 0 < n) (hx : 10*n ≤ x)
    (ht : 324/100*x ≤ t) (hf : n*f ≤ 10*x^2)
    (he : t^2 ≤ 101/100*n*(f+t)) : False := by
  have xp : 0 < x := by linarith
  have tp : 0 < t := by linarith
  have u := mul_le_mul_of_nonneg_right hx tp.le
  have v := mul_le_mul_of_nonneg_right ht xp.le
  have w := mul_le_mul_of_nonneg_right ht tp.le
  nlinarith only [he,hf,u,v,w,sq_pos_of_pos xp]

end RoughCertificate
