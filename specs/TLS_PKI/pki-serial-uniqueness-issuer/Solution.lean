-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #839)

import Spec
open Autoprize

def CAInv (st : CAState) : Prop :=
  (∀ s, s ∈ st.issued → s < st.nextSerial) ∧ noDup st.issued

theorem caInv_issueOne (st : CAState) (d : Nat) (h : CAInv st) : CAInv (issueOne st d) := by
  obtain ⟨hlt, hnd⟩ := h
  refine ⟨?_, ?_⟩
  · intro s hs
    have hs' : s = st.nextSerial ∨ s ∈ st.issued := by
      simpa [issueOne] using hs
    show s < st.nextSerial + d + 1
    rcases hs' with hs' | hs'
    · omega
    · have := hlt s hs'
      omega
  · show st.nextSerial ∉ st.issued ∧ noDup st.issued
    refine ⟨?_, hnd⟩
    intro hm
    have := hlt _ hm
    omega

theorem caInv_foldl (deltas : List Nat) :
    ∀ st : CAState, CAInv st → CAInv (deltas.foldl issueOne st) := by
  induction deltas with
  | nil =>
    intro st h
    exact h
  | cons d ds ih =>
    intro st h
    simp only [List.foldl_cons]
    exact ih _ (caInv_issueOne st d h)

theorem caInv_init (init : Nat) : CAInv ({ nextSerial := init, issued := [] } : CAState) := by
  refine ⟨?_, ?_⟩
  · intro s hs
    simp at hs
  · simp [noDup]

theorem solution : Statement := by
  intro init deltas
  show CAInv (issueAll ({ nextSerial := init, issued := [] } : CAState) deltas)
  exact caInv_foldl deltas _ (caInv_init init)
