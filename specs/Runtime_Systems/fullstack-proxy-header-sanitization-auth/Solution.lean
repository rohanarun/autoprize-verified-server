-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #859)

import Spec
open Autoprize

theorem lookup_sanitized (authHid verifiedUid : Nat) (hs : List HttpHeader) :
    lookupHeader authHid (sanitizeHeaders authHid verifiedUid hs) = some verifiedUid := by
  first
    | simp [sanitizeHeaders, lookupHeader]
    | (unfold sanitizeHeaders lookupHeader; simp)
    | grind [sanitizeHeaders, lookupHeader]

theorem mem_sanitized (authHid verifiedUid : Nat) (hs : List HttpHeader) (h : HttpHeader)
    (hm : h ∈ sanitizeHeaders authHid verifiedUid hs) :
    h = { hid := authHid, val := verifiedUid } ∨ (h ∈ hs ∧ h.hid ≠ authHid) := by
  unfold sanitizeHeaders at hm
  rcases List.mem_cons.mp hm with h1 | h2
  · exact Or.inl h1
  · right
    have h3 := List.mem_filter.mp h2
    refine ⟨h3.1, ?_⟩
    have h4 := h3.2
    first
      | exact of_decide_eq_true h4
      | simpa using h4

theorem no_spoof (authHid verifiedUid : Nat) (hs : List HttpHeader) :
    ∀ h, h ∈ sanitizeHeaders authHid verifiedUid hs -> h.hid = authHid -> h.val = verifiedUid := by
  intro h hm hh
  rcases mem_sanitized authHid verifiedUid hs h hm with h1 | ⟨_, h2⟩
  · subst h1
    rfl
  · exact absurd hh h2

theorem solution : Statement := by
  intro authHid verifiedUid hs
  exact ⟨lookup_sanitized authHid verifiedUid hs, no_spoof authHid verifiedUid hs⟩
