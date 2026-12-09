-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #688)

import Spec
open Autoprize

theorem max_le_helper (p q t : Nat) : Nat.max p q ≤ t ↔ (p ≤ t ∧ q ≤ t) := by
  show max p q ≤ t ↔ _
  omega

theorem le_min_helper (p q t : Nat) : t ≤ Nat.min p q ↔ (t ≤ p ∧ t ≤ q) := by
  show t ≤ min p q ↔ _
  omega

theorem foldl_max_le_iff (cs : List CertWindow) (a t : Nat) :
    cs.foldl (fun acc x => Nat.max acc x.notBefore) a ≤ t ↔
      (a ≤ t ∧ ∀ w, w ∈ cs → w.notBefore ≤ t) := by
  induction cs generalizing a with
  | nil => simp
  | cons x xs ih =>
    simp only [List.foldl_cons]
    rw [ih, max_le_helper]
    constructor
    · rintro ⟨⟨h1, h2⟩, h3⟩
      refine ⟨h1, ?_⟩
      intro w hw
      rcases List.mem_cons.mp hw with e | hw'
      · rw [e]
        exact h2
      · exact h3 w hw'
    · rintro ⟨h1, h2⟩
      exact ⟨⟨h1, h2 x (by simp)⟩, fun w hw => h2 w (by simp [hw])⟩

theorem le_foldl_min_iff (cs : List CertWindow) (a t : Nat) :
    t ≤ cs.foldl (fun acc x => Nat.min acc x.notAfter) a ↔
      (t ≤ a ∧ ∀ w, w ∈ cs → t ≤ w.notAfter) := by
  induction cs generalizing a with
  | nil => simp
  | cons x xs ih =>
    simp only [List.foldl_cons]
    rw [ih, le_min_helper]
    constructor
    · rintro ⟨⟨h1, h2⟩, h3⟩
      refine ⟨h1, ?_⟩
      intro w hw
      rcases List.mem_cons.mp hw with e | hw'
      · rw [e]
        exact h2
      · exact h3 w hw'
    · rintro ⟨h1, h2⟩
      exact ⟨⟨h1, h2 x (by simp)⟩, fun w hw => h2 w (by simp [hw])⟩

theorem solution : Statement := by
  intro c cs t
  unfold chainNotBefore chainNotAfter validAt
  rw [foldl_max_le_iff, le_foldl_min_iff]
  constructor
  · intro h
    have hc := h c (by simp)
    exact ⟨⟨hc.1, fun w hw => (h w (by simp [hw])).1⟩,
           ⟨hc.2, fun w hw => (h w (by simp [hw])).2⟩⟩
  · intro h w hw
    obtain ⟨⟨h1, h2⟩, ⟨h3, h4⟩⟩ := h
    rcases List.mem_cons.mp hw with e | hw'
    · rw [e]
      exact ⟨h1, h3⟩
    · exact ⟨h2 w hw', h4 w hw'⟩
