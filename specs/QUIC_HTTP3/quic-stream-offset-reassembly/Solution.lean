-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #340)

import Spec
open Autoprize

theorem quic_max_le (a b c : Nat) (h1 : a ≤ c) (h2 : b ≤ c) : max a b ≤ c := by
  first
  | omega
  | (simp only [Nat.max_def]; split <;> omega)
  | grind

theorem quic_le_max_left (a b : Nat) : a ≤ max a b := by
  first
  | omega
  | (simp only [Nat.max_def]; split <;> omega)
  | grind

theorem quic_le_max_right (a b : Nat) : b ≤ max a b := by
  first
  | omega
  | (simp only [Nat.max_def]; split <;> omega)
  | grind

theorem quic_base_inv :
    (∀ fr ∈ ({ maxEnd := 0, finalSize := none, frames := [] } : QuicStreamState).frames,
        fr.offset + fr.len ≤ ({ maxEnd := 0, finalSize := none, frames := [] } : QuicStreamState).maxEnd) ∧
    (∀ f, ({ maxEnd := 0, finalSize := none, frames := [] } : QuicStreamState).finalSize = some f →
        ({ maxEnd := 0, finalSize := none, frames := [] } : QuicStreamState).maxEnd ≤ f) := by
  refine ⟨?_, ?_⟩
  · intro fr hfr
    simp at hfr
  · intro f hf
    simp at hf

theorem quic_step_inv (s s' : QuicStreamState) (h : Step s s')
    (hs : (∀ fr ∈ s.frames, fr.offset + fr.len ≤ s.maxEnd) ∧
          (∀ f, s.finalSize = some f → s.maxEnd ≤ f)) :
    (∀ fr ∈ s'.frames, fr.offset + fr.len ≤ s'.maxEnd) ∧
    (∀ f, s'.finalSize = some f → s'.maxEnd ≤ f) := by
  match h with
  | .recvNonFin _ off len hb =>
    refine ⟨?_, ?_⟩
    · intro fr hfr
      rcases List.mem_cons.mp hfr with rfl | hfr
      · show off + len ≤ max s.maxEnd (off + len)
        exact quic_le_max_right _ _
      · have h1 := hs.1 fr hfr
        show fr.offset + fr.len ≤ max s.maxEnd (off + len)
        exact Nat.le_trans h1 (quic_le_max_left _ _)
    · intro f hf
      have h1 : s.maxEnd ≤ f := hs.2 f hf
      have h2 : off + len ≤ f := hb f hf
      show max s.maxEnd (off + len) ≤ f
      exact quic_max_le _ _ _ h1 h2
  | .recvFin _ off len hle _ =>
    refine ⟨?_, ?_⟩
    · intro fr hfr
      rcases List.mem_cons.mp hfr with rfl | hfr
      · show off + len ≤ off + len
        exact Nat.le_refl _
      · have h1 := hs.1 fr hfr
        show fr.offset + fr.len ≤ off + len
        exact Nat.le_trans h1 hle
    · intro f hf
      have heq : off + len = f := Option.some.inj (show some (off + len) = some f from hf)
      show off + len ≤ f
      exact Nat.le_of_eq heq

theorem quic_inv_of_reachable (s : QuicStreamState) (h : Reachable s) :
    (∀ fr ∈ s.frames, fr.offset + fr.len ≤ s.maxEnd) ∧
    (∀ f, s.finalSize = some f → s.maxEnd ≤ f) := by
  induction h with
  | base => exact quic_base_inv
  | @step s1 s2 _ hst ih => exact quic_step_inv s1 s2 hst ih

theorem solution : Statement := by
  intro s hs
  have hi := quic_inv_of_reachable s hs
  refine ⟨hi.1, ?_⟩
  intro f hf
  have hm : s.maxEnd ≤ f := hi.2 f hf
  refine ⟨hm, ?_⟩
  intro fr hfr
  have h3 : fr.offset + fr.len ≤ s.maxEnd := hi.1 fr hfr
  exact Nat.le_trans h3 hm
