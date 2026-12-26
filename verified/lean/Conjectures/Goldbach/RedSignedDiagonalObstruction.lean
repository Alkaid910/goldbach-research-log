import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Algebra.Order.Ring.Int
import Mathlib.Tactic.Ring
open Finset

theorem Conjectures.Goldbach.RedSignedDiagonalObstruction : (by
  classical
  let Ev (pred : ℕ → Prop) := ∃ n₀ : ℕ, 40003 ≤ n₀ ∧ ∀ n ≥ n₀, Even n → pred n
  exact ∀ k : ℕ, 2 ≤ k → ∃ A B : Fin (2*k) → Fin (2*k) → ℤ,
    (∀ i j, |A i j| = 1 ∧ |B i j| = 1) ∧
    (∀ j, (∑ i, A i j) = 0 ∧ (∑ i, B i j) = 0) ∧
    (∀ i, (∑ j, B i j) = 0) ∧ (∑ i, (∑ j, A i j)^2) = (2*(k:ℤ))^3) := by
  classical
  intro _ k _
  let s (i : Fin (2*k)) : ℤ := if i.val < k then 1 else -1
  have hs : ∑ i, s i = 0 := by
    unfold s
    rw [Fin.sum_univ_eq_sum_range (fun i => if i < k then (1:ℤ) else -1),two_mul,sum_range_add]
    have h : (∑ i ∈ range k, if i < k then (1:ℤ) else -1) = ∑ _i ∈ range k, (1:ℤ) :=
      sum_congr rfl fun i hi => ite_eq_left (mem_range.mp hi)
    rw [h]
    simp
  have hu (i) : |s i| = 1 := by unfold s;split <;> simp
  refine ⟨fun i _ => s i,fun i j => s i * s j,?_,?_,?_,?_⟩
  · intro i j; simp [hu,abs_mul]
  · intro j; simp [← sum_mul,hs]
  · intro i; simp [← mul_sum,hs]
  · have h (i) : s i ^ 2 = 1 := by unfold s; split <;> simp
    simp [sum_const,nsmul_eq_mul,mul_pow,h]
    <;> ring
