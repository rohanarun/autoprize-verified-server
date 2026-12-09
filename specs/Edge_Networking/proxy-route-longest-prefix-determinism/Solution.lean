-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #931)

import Spec
open Autoprize

theorem betterRoute_some (b : Option HttpRoute) (c : HttpRoute) :
    ∃ r, betterRoute b c = some r := by
  cases b with
  | none => exact ⟨c, rfl⟩
  | some b =>
    by_cases h : b.pathSegs.length < c.pathSegs.length
    · exact ⟨c, by simp [betterRoute, h]⟩
    · exact ⟨b, by simp [betterRoute, h]⟩

theorem none_no_match (req : List Nat) :
    ∀ rs : List HttpRoute, selectRoute req rs = none →
      ∀ r' : HttpRoute, r' ∈ rs → isListPrefix r'.pathSegs req = false
  | [], _, r', hr => by simp at hr
  | x :: xs, h, r', hr => by
    simp only [selectRoute] at h
    by_cases hx : isListPrefix x.pathSegs req = true
    · rw [if_pos hx] at h
      obtain ⟨r0, hr0⟩ := betterRoute_some (selectRoute req xs) x
      rw [hr0] at h
      simp at h
    · rw [if_neg hx] at h
      cases List.mem_cons.mp hr with
      | inl e => subst e; simpa using hx
      | inr hm => exact none_no_match req xs h r' hm

theorem sel_spec (req : List Nat) :
    ∀ (rs : List HttpRoute) (r : HttpRoute), selectRoute req rs = some r →
      r ∈ rs ∧ isListPrefix r.pathSegs req = true ∧
      ∀ r' : HttpRoute, r' ∈ rs → isListPrefix r'.pathSegs req = true →
        r'.pathSegs.length ≤ r.pathSegs.length
  | [], r, h => by simp [selectRoute] at h
  | x :: xs, r, h => by
    have ih := sel_spec req xs
    simp only [selectRoute] at h
    by_cases hx : isListPrefix x.pathSegs req = true
    · rw [if_pos hx] at h
      cases hrest : selectRoute req xs with
      | none =>
        rw [hrest] at h
        simp only [betterRoute, Option.some.injEq] at h
        subst h
        refine ⟨by simp, hx, ?_⟩
        intro r' hr' hp
        cases List.mem_cons.mp hr' with
        | inl e => subst e; exact Nat.le_refl _
        | inr hm =>
          have h2 := none_no_match req xs hrest r' hm
          rw [h2] at hp
          simp at hp
      | some b =>
        rw [hrest] at h
        obtain ⟨hbm, hbp, hbmax⟩ := ih b hrest
        simp only [betterRoute] at h
        by_cases hlt : b.pathSegs.length < x.pathSegs.length
        · rw [if_pos hlt, Option.some.injEq] at h
          subst h
          refine ⟨by simp, hx, ?_⟩
          intro r' hr' hp
          cases List.mem_cons.mp hr' with
          | inl e => subst e; exact Nat.le_refl _
          | inr hm =>
            have h3 := hbmax r' hm hp
            omega
        · rw [if_neg hlt, Option.some.injEq] at h
          subst h
          refine ⟨by simp [hbm], hbp, ?_⟩
          intro r' hr' hp
          cases List.mem_cons.mp hr' with
          | inl e => subst e; omega
          | inr hm => exact hbmax r' hm hp
    · rw [if_neg hx] at h
      obtain ⟨hm, hp, hmax⟩ := ih r h
      refine ⟨by simp [hm], hp, ?_⟩
      intro r' hr' hp'
      cases List.mem_cons.mp hr' with
      | inl e => subst e; exact absurd hp' hx
      | inr hm' => exact hmax r' hm' hp'

theorem solution : Statement := by
  intro routes req
  refine ⟨sel_spec req routes, ?_⟩
  rintro ⟨r', hm, hp⟩
  cases hs : selectRoute req routes with
  | none =>
    have h2 := none_no_match req routes hs r' hm
    rw [h2] at hp
    simp at hp
  | some r => exact ⟨r, rfl⟩
