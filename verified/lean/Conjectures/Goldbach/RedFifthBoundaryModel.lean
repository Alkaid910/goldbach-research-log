import Mathlib.Algebra.Group.Even

theorem Conjectures.Goldbach.RedFifthBoundaryModel : (by
  classical
  let Ev (pred : ℕ → Prop) := ∃ n₀ : ℕ, 40003 ≤ n₀ ∧ ∀ n ≥ n₀, Even n → pred n
  exact ∀ b : ℕ, ∃ m t u v : ℕ, b < m ∧ t+u+v=m ∧ 10*t=3*m ∧
    5*(u+v)=2*m+5*t ∧ 5*v=m ∧ 0 < u ∧ 0 < v) := by
  intro _ b
  refine ⟨10*(b+1),3*(b+1),5*(b+1),2*(b+1),?_⟩
  omega
