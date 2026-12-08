-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #400)

import Spec

open Autoprize

theorem mem_strip_not_grease (fs : List (Nat × Nat)) (f : Nat × Nat)
    (h : f ∈ stripGrease fs) : isGreaseType f.1 = false := by
  unfold stripGrease at h
  rw [List.mem_filter] at h
  have h2 := h.2
  cases hg : isGreaseType f.1 with
  | false => rfl
  | true => rw [hg] at h2; exact absurd h2 (by decide)

theorem strip_idem (fs : List (Nat × Nat)) :
    stripGrease (stripGrease fs) = stripGrease fs := by
  first
  | (conv => lhs; unfold stripGrease
     apply List.filter_eq_self.mpr
     intro a ha
     simp [mem_strip_not_grease fs a ha])
  | (induction fs with
     | nil => rfl
     | cons a t ih =>
       unfold stripGrease at ih ⊢
       by_cases h : isGreaseType a.1 = true
       · simp [List.filter_cons, h, ih]
       · simp [List.filter_cons, h, ih])
  | (unfold stripGrease
     rw [List.filter_filter]
     congr 1
     funext x
     cases isGreaseType x.1 <;> rfl)

theorem standard_not_grease (t : Nat) (h : t = 0 ∨ t = 1 ∨ t = 4 ∨ t = 7) :
    isGreaseType t = false := by
  rcases h with h | h | h | h <;> subst h <;> first | decide | rfl | simp [isGreaseType]

theorem strip_keeps_standard (fs : List (Nat × Nat)) (f : Nat × Nat) (hf : f ∈ fs)
    (hs : f.1 = 0 ∨ f.1 = 1 ∨ f.1 = 4 ∨ f.1 = 7) : f ∈ stripGrease fs := by
  unfold stripGrease
  rw [List.mem_filter]
  refine ⟨hf, ?_⟩
  rw [standard_not_grease f.1 hs]
  rfl

theorem solution : Statement :=
  ⟨mem_strip_not_grease, strip_idem, strip_keeps_standard⟩
