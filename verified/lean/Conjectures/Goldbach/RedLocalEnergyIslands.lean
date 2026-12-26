import Mathlib.Basic.Real.Basic
import Mathlib.Data.Nat.Sqrt
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
open Finset

theorem Conjectures.Goldbach.RedLocalEnergyIslands : (by
  classical
  let Ev (pred : ℕ → Prop) := ∃ n₀ : ℕ, 40003 ≤ n₀ ∧ ∀ n ≥ n₀, Even n → pred n
  exact ∃ f : ℕ → ℝ, (∀ n, f n = 0 ∨ f n = 1) ∧ (∀ b : ℕ, ∃ n > b, Even n ∧ f n = 1) ∧
    Ev fun n => ∀ q ∈ Finset.Icc 1 (Nat.sqrt n), (∑ j ∈ Finset.range (Nat.sqrt n), (f (n+2*q*j))^2) ≤ 1) := by
  classical
  intro Ev
  let P (x : ℕ) := ∃ a : ℕ, x = 4^a
  let f (x : ℕ) : ℝ := if P x then 1 else 0
  refine ⟨f,fun x => ?_,?_,40003,le_rfl,?_⟩
  · by_cases h : P x <;> simp [f,h]
  · intro b
    have h : b < 4^b := by
      induction b with
      | zero => decide
      | succ b ih => rw [pow_succ]; omega
    refine ⟨4^(b+1),by rw [pow_succ]; omega,⟨2*4^b,by rw [pow_succ]; ring⟩,
      if_pos (show P (4^(b+1)) from ⟨b+1,rfl⟩)⟩
  intro n hn _ q hq
  obtain ⟨hq1,hq2⟩ := mem_Icc.mp hq
  have bound (i) (hi : i ∈ range n.sqrt) : n+2*q*i ≤ 3*n := by
    have h := (Nat.mul_le_mul hq2 (mem_range.mp hi).le).trans (Nat.sqrt_le n)
    rw [mul_assoc]; omega
  have uni (i j) (hi : i ∈ range n.sqrt) (hj : j ∈ range n.sqrt)
      (pi : P (n+2*q*i)) (pj : P (n+2*q*j)) : i=j := by
    obtain ⟨a,ha⟩ := pi
    obtain ⟨b,hb⟩ := pj
    have hi' := bound _ hi
    have hj' := bound _ hj
    rcases lt_trichotomy a b with h|h|h
    · have e := Nat.pow_le_pow_right (show 0 < 4 by decide) (show a+1 ≤ b from h)
      rw [pow_succ] at e
      omega
    · rw [h,← hb] at ha
      exact Nat.eq_of_mul_eq_mul_left (by omega : 0 < 2*q) (Nat.add_left_cancel ha)
    · have e := Nat.pow_le_pow_right (show 0 < 4 by decide) (show b+1 ≤ a from h)
      rw [pow_succ] at e
      omega
  by_cases h : ∃ i ∈ range n.sqrt, P (n+2*q*i)
  · obtain ⟨i,hi,pi⟩ := h
    rw [sum_eq_single_of_mem i hi]
    · simp [f,pi]
    · intro j hj hji
      have h' : ¬P (n+2*q*j) := fun e => hji (uni j i hj hi e pi)
      simp [f,h']
  · rw [sum_eq_zero]
    · exact zero_le_one
    · intro j hj
      have h' : ¬P (n+2*q*j) := fun e => h ⟨j,hj,e⟩
      simp [f,h']
