-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #180)

import Spec
open Autoprize

theorem lpm_none (ip : Nat) : ∀ (rules : List Rule),
    lookupLPM ip rules = none → ∀ r ∈ rules, cidrMatch ip r = false := by
  intro rules
  induction rules with
  | nil => intro _ r hr; cases hr
  | cons a rest ih =>
    intro h r hr
    simp only [lookupLPM] at h
    by_cases ha : cidrMatch ip a = true
    · rw [if_pos ha] at h
      cases ht : lookupLPM ip rest with
      | none =>
        simp only [ht] at h
        cases h
      | some b =>
        by_cases hle : a.prefixLen ≥ b.prefixLen
        · simp only [ht, if_pos hle] at h
          cases h
        · simp only [ht, if_neg hle] at h
          cases h
    · rw [if_neg ha] at h
      cases hr with
      | head => simpa using ha
      | tail _ hm => exact ih h r hm

theorem lpm_some (ip : Nat) : ∀ (rules : List Rule) (best : Rule),
    lookupLPM ip rules = some best →
      best ∈ rules ∧ cidrMatch ip best = true ∧
      ∀ r ∈ rules, cidrMatch ip r = true → r.prefixLen ≤ best.prefixLen := by
  intro rules
  induction rules with
  | nil => intro best h; simp [lookupLPM] at h
  | cons a rest ih =>
    intro best h
    simp only [lookupLPM] at h
    by_cases ha : cidrMatch ip a = true
    · rw [if_pos ha] at h
      cases ht : lookupLPM ip rest with
      | none =>
        simp only [ht] at h
        have hb : a = best := Option.some.inj h
        have hn := lpm_none ip rest ht
        refine ⟨by rw [← hb]; simp, by rw [← hb]; exact ha, ?_⟩
        intro r hr hm
        cases hr with
        | head => rw [← hb]; exact Nat.le_refl _
        | tail _ hm' =>
          have h2 := hn r hm'
          rw [h2] at hm
          cases hm
      | some b =>
        obtain ⟨hbm, hbc, hbmax⟩ := ih b ht
        by_cases hle : a.prefixLen ≥ b.prefixLen
        · simp only [ht, if_pos hle] at h
          have hb : a = best := Option.some.inj h
          refine ⟨by rw [← hb]; simp, by rw [← hb]; exact ha, ?_⟩
          intro r hr hm
          rw [← hb]
          cases hr with
          | head => exact Nat.le_refl _
          | tail _ hm' => exact Nat.le_trans (hbmax r hm' hm) hle
        · simp only [ht, if_neg hle] at h
          have hb : b = best := Option.some.inj h
          refine ⟨by rw [← hb]; simp [hbm], by rw [← hb]; exact hbc, ?_⟩
          intro r hr hm
          rw [← hb]
          cases hr with
          | head => omega
          | tail _ hm' => exact hbmax r hm' hm
    · rw [if_neg ha] at h
      obtain ⟨hbm, hbc, hbmax⟩ := ih best h
      refine ⟨by simp [hbm], hbc, ?_⟩
      intro r hr hm
      cases hr with
      | head => exact absurd hm ha
      | tail _ hm' => exact hbmax r hm' hm

theorem solution : Statement := by
  intro ip rules
  exact ⟨lpm_some ip rules, lpm_none ip rules⟩
