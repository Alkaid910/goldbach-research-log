import Mathlib.NumberTheory.ArithmeticFunction.Liouville
import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
open Finset ArithmeticFunction

theorem Conjectures.Goldbach.RedFifthSignConcentration : (by
  classical
  let Ev (pred : ℕ → Prop) := ∃ n₀ : ℕ, 40003 ≤ n₀ ∧ ∀ n ≥ n₀, Even n → pred n
  let C (n : ℕ) := (Finset.range n).filter fun x => x.Prime ∧ n < 3*x ∧ 3*x < 2*n ∧ 1 < n-x ∧ n < (n-x).minFac^5
  let M (n : ℕ) : ℝ := (C n).card
  let L (n : ℕ) := ∑ x ∈ C n, (ArithmeticFunction.liouville (n-x) : ℝ)
  let T (n k : ℕ) : ℝ := ((C n).filter fun x => ArithmeticFunction.cardFactors (n-x) = k).card
  let P (n : ℕ) := (C n).filter fun x => (n-x).Prime
  exact Ev fun n => (P n).card = 0 → ∀ η : ℝ, L n ≤ (2/5-η)*M n → 2*(T n 2 + T n 4) ≤ (7/5-η)*M n) := by
  classical
  intro Ev C M L T P
  refine ⟨40003,le_rfl,fun n _ _ _ η he => ?_⟩
  have ht (k : ℕ) : T n k = ∑ x ∈ C n, if cardFactors (n-x) = k then (1:ℝ) else 0 := by
    rw [← sum_filter,sum_const,nsmul_eq_mul,mul_one]
  have h : 2*(T n 2 + T n 4) ≤ M n + L n := by
    have hm : M n = ∑ _x ∈ C n, (1:ℝ) := by simp [M]
    rw [ht,ht,hm,← sum_add_distrib,mul_sum]
    unfold L
    rw [← sum_add_distrib]
    refine sum_le_sum fun x hx => ?_
    have hm' : 1 < n-x := (mem_filter.mp hx).2.2.2.2.1
    rw [liouville_apply (by omega : n-x ≠ 0),Int.cast_pow,Int.cast_neg,Int.cast_one]
    by_cases e : cardFactors (n-x) = 2
    · norm_num [e]
    by_cases g : cardFactors (n-x) = 4
    · norm_num [g]
    have hv : |(-1:ℝ)^cardFactors (n-x)| = 1 := by simp [abs_pow]
    rw [ite_eq_right e,ite_eq_right g]
    linarith [(abs_le.mp hv.le).1]
  linarith
