-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #843)

import Spec
open Autoprize

theorem step_le (cur cand : CRLMeta) :
    cur.crlNumber ≤ (applyCRLUpdate cur cand).crlNumber ∧
    cur.thisUpdate ≤ (applyCRLUpdate cur cand).thisUpdate := by
  unfold applyCRLUpdate
  by_cases h : (cur.crlNumber <= cand.crlNumber && cur.thisUpdate <= cand.thisUpdate) = true
  · rw [if_pos h]
    simp at h
    constructor <;> omega
  · rw [if_neg h]
    exact ⟨Nat.le_refl _, Nat.le_refl _⟩

theorem run_nil (cur : CRLMeta) : runCRLUpdates cur [] = cur := rfl

theorem run_cons (cur c : CRLMeta) (cs : List CRLMeta) :
    runCRLUpdates cur (c :: cs) = runCRLUpdates (applyCRLUpdate cur c) cs := rfl

theorem run_mono (cands : List CRLMeta) : ∀ (cur : CRLMeta),
    cur.crlNumber ≤ (runCRLUpdates cur cands).crlNumber ∧
    cur.thisUpdate ≤ (runCRLUpdates cur cands).thisUpdate := by
  induction cands with
  | nil =>
    intro cur
    rw [run_nil]
    exact ⟨Nat.le_refl _, Nat.le_refl _⟩
  | cons c cs ih =>
    intro cur
    rw [run_cons]
    have h1 := step_le cur c
    have h2 := ih (applyCRLUpdate cur c)
    constructor
    · exact Nat.le_trans h1.1 h2.1
    · exact Nat.le_trans h1.2 h2.2

theorem solution : Statement := by
  intro cur cands
  exact run_mono cands cur
