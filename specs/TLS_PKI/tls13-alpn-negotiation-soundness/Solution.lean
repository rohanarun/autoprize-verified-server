-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #252)

import Spec
open Autoprize

theorem alpn_some_mem (co : List Nat) : ∀ (sp : List Nat) (p : Nat),
    sp.find? (fun x => co.contains x) = some p → p ∈ sp ∧ p ∈ co := by
  intro sp
  induction sp with
  | nil => intro p h; simp at h
  | cons a t ih =>
    intro p h
    cases hc : co.contains a with
    | true =>
      simp only [List.find?_cons, hc] at h
      have hap : a = p := by simpa using h
      subst hap
      refine ⟨by simp, ?_⟩
      simpa using hc
    | false =>
      simp only [List.find?_cons, hc] at h
      have := ih p h
      exact ⟨by simp [this.1], this.2⟩

theorem alpn_none_iff (co : List Nat) : ∀ (sp : List Nat),
    sp.find? (fun x => co.contains x) = none ↔ ∀ p, p ∈ sp → p ∉ co := by
  intro sp
  induction sp with
  | nil => simp
  | cons a t ih =>
    cases hc : co.contains a with
    | true =>
      have ha' : a ∈ co := by simpa using hc
      simp only [List.find?_cons, hc]
      constructor
      · intro h; exact absurd h (by simp)
      · intro h; exact absurd ha' (h a (by simp))
    | false =>
      have ha' : a ∉ co := by
        intro hm
        simp [hm] at hc
      simp only [List.find?_cons, hc, ih]
      constructor
      · intro h p hp
        simp at hp
        rcases hp with rfl | hp
        · exact ha'
        · exact h p hp
      · intro h p hp
        exact h p (by simp [hp])

theorem alpn_split (co : List Nat) : ∀ (sp : List Nat) (p : Nat),
    sp.find? (fun x => co.contains x) = some p →
    ∃ pre suf, sp = pre ++ p :: suf ∧ ∀ q ∈ pre, q ∉ co := by
  intro sp
  induction sp with
  | nil => intro p h; simp at h
  | cons a t ih =>
    intro p h
    cases hc : co.contains a with
    | true =>
      simp only [List.find?_cons, hc] at h
      have hap : a = p := by simpa using h
      subst hap
      exact ⟨[], t, by simp, by simp⟩
    | false =>
      have ha' : a ∉ co := by
        intro hm
        simp [hm] at hc
      simp only [List.find?_cons, hc] at h
      obtain ⟨pre, suf, h1, h2⟩ := ih p h
      refine ⟨a :: pre, suf, by simp [h1], ?_⟩
      intro q hq
      simp at hq
      rcases hq with rfl | hq
      · exact ha'
      · exact h2 q hq

theorem solution : Statement := by
  refine ⟨?_, ?_, ?_⟩
  · intro sp co p h
    exact alpn_some_mem co sp p h
  · intro sp co
    exact alpn_none_iff co sp
  · intro sp co p h
    exact alpn_split co sp p h
