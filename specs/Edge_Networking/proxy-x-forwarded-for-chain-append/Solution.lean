-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: tcb_dna (proof #736)

import Spec
open Autoprize

theorem appendChain_eq_xff (trusted : List Nat) : ∀ (xff : List Nat), appendChain xff trusted = xff ++ trusted := by
  induction trusted with
  | nil => intro xff; simp [appendChain]
  | cons ip rest ih =>
    intro xff
    simp [appendChain, appendHop, ih]

theorem solution : Statement := by
  refine ⟨fun xff trusted => appendChain_eq_xff trusted xff, ?_⟩
  intro spoofed xff edgeIp
  simp [appendHop]
