import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Algebra.Order.Ring.Int
import Mathlib.Tactic.Ring
open Finset

theorem Conjectures.Goldbach.RedSignedBucketCancellation : (by
  classical
  let Ev (pred : ℕ → Prop) := ∃ n₀ : ℕ, 40003 ≤ n₀ ∧ ∀ n ≥ n₀, Even n → pred n
  exact ∀ k : ℕ, 0 < k → ∃ a b : Fin (2*k) → ℤ,
    (∀ i, |a i| = 1 ∧ |b i| = 1) ∧ (∑ i, a i) = 0 ∧ (∑ i, b i) = 0 ∧
    ∑ i, a i*b i = -(2*(k:ℤ)) ∧ ∀ j : ℕ, j ≤ k → ∑ i ∈ Finset.range (2*j), (if h : i < 2*k then a ⟨i,h⟩ else 0) = 0) := by
  classical
  intro _ k _
  let s (i : ℕ) : ℤ := if i % 2 = 0 then 1 else -1
  have bal (j : ℕ) : (∑ i ∈ range (2*j), s i) = 0 := by
    induction j with
    | zero => simp
    | succ j ih =>
      rw [Nat.mul_succ,sum_range_succ,sum_range_succ,ih]
      simp [s]
  have total : (∑ i : Fin (2*k), s i.val) = 0 := by
    rw [Fin.sum_univ_eq_sum_range s]
    exact bal k
  refine ⟨fun i => s i.val,fun i => -s i.val,?_,total,?_,?_,?_⟩
  · intro i; by_cases h : i.val % 2 = 0 <;> simp [s,h]
  · rw [sum_neg_distrib,total,neg_zero]
  · have h (i : Fin (2*k)) : s i.val * -s i.val = -1 := by unfold s;split <;> simp
    simp [h]
  · intro j hj
    refine Eq.trans (sum_congr rfl ?_) (bal j)
    intro i hi
    exact dite_eq_left (show i < 2*k by have := mem_range.mp hi; omega)
