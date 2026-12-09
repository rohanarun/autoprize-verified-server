-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #811)

import Spec
open Autoprize

theorem lpm_cons_match (ip : Nat) (a : Route) (rs : List Route) (hm : routeMatch ip a = true) :
    lpmLookup ip (a :: rs) = pickBetter (lpmLookup ip rs) a := by
  simp [lpmLookup, hm]

theorem lpm_cons_nomatch (ip : Nat) (a : Route) (rs : List Route) (hm : ¬ routeMatch ip a = true) :
    lpmLookup ip (a :: rs) = lpmLookup ip rs := by
  simp [lpmLookup, hm]

theorem pick_none (a : Route) : pickBetter none a = some a := rfl

theorem pick_lt (a b : Route) (h : b.maskLen < a.maskLen) : pickBetter (some b) a = some a := by
  simp [pickBetter, h]

theorem pick_ge (a b : Route) (h : ¬ b.maskLen < a.maskLen) : pickBetter (some b) a = some b := by
  simp [pickBetter, h]

theorem pick_ne_none (o : Option Route) (a : Route) : pickBetter o a ≠ none := by
  cases o with
  | none => simp [pickBetter]
  | some b =>
    by_cases h : b.maskLen < a.maskLen
    · rw [pick_lt a b h]; simp
    · rw [pick_ge a b h]; simp

theorem lpm_none (ip : Nat) (tbl : List Route) :
    lpmLookup ip tbl = none → ∀ r' : Route, r' ∈ tbl → routeMatch ip r' = false := by
  induction tbl with
  | nil => intro _ r' hr'; simp at hr'
  | cons a rs ih =>
    intro h r' hr'
    by_cases hm : routeMatch ip a = true
    · rw [lpm_cons_match ip a rs hm] at h
      exact absurd h (pick_ne_none _ a)
    · rw [lpm_cons_nomatch ip a rs hm] at h
      simp at hr'
      rcases hr' with hra | hr'
      · subst hra; simpa using hm
      · exact ih h r' hr'

theorem lpm_some (ip : Nat) (tbl : List Route) :
    ∀ r : Route, lpmLookup ip tbl = some r →
      r ∈ tbl ∧ routeMatch ip r = true ∧
      ∀ r' : Route, r' ∈ tbl → routeMatch ip r' = true → r'.maskLen ≤ r.maskLen := by
  induction tbl with
  | nil => intro r h; simp [lpmLookup] at h
  | cons a rs ih =>
    intro r h
    by_cases hm : routeMatch ip a = true
    · rw [lpm_cons_match ip a rs hm] at h
      cases hrest : lpmLookup ip rs with
      | none =>
        rw [hrest, pick_none] at h
        injection h with h
        subst h
        have hn := lpm_none ip rs hrest
        refine ⟨by simp, hm, ?_⟩
        intro r' hr' hm'
        simp at hr'
        rcases hr' with hra | hr'
        · subst hra; exact Nat.le_refl _
        · have := hn r' hr'; simp_all
      | some b =>
        rw [hrest] at h
        obtain ⟨hb1, hb2, hb3⟩ := ih b hrest
        by_cases hlt : b.maskLen < a.maskLen
        · rw [pick_lt a b hlt] at h
          injection h with h
          subst h
          refine ⟨by simp, hm, ?_⟩
          intro r' hr' hm'
          simp at hr'
          rcases hr' with hra | hr'
          · subst hra; exact Nat.le_refl _
          · have := hb3 r' hr' hm'; omega
        · rw [pick_ge a b hlt] at h
          injection h with h
          subst h
          refine ⟨by simp [hb1], hb2, ?_⟩
          intro r' hr' hm'
          simp at hr'
          rcases hr' with hra | hr'
          · subst hra; omega
          · exact hb3 r' hr' hm'
    · rw [lpm_cons_nomatch ip a rs hm] at h
      obtain ⟨h1, h2, h3⟩ := ih r h
      refine ⟨by simp [h1], h2, ?_⟩
      intro r' hr' hm'
      simp at hr'
      rcases hr' with hra | hr'
      · subst hra; exact absurd hm' hm
      · exact h3 r' hr' hm'

theorem solution : Statement := by
  intro tbl ip
  refine ⟨lpm_some ip tbl, ?_⟩
  rintro ⟨r', hr', hm'⟩
  cases h : lpmLookup ip tbl with
  | none =>
    have := lpm_none ip tbl h r' hr'
    simp_all
  | some r => exact ⟨r, rfl⟩
