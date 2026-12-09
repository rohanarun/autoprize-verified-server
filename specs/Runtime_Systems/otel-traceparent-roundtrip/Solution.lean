-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1161)

import Spec
open Autoprize

theorem solution : Autoprize.Statement := by
  intro tp h1 h2 h3
  rcases tp with ⟨v, t, s, f⟩
  simp only [decodeTraceparent, encodeTraceparent, base8, base64] at *
  simp only [Traceparent.mk.injEq]
  refine ⟨?_, ?_, ?_, ?_⟩ <;> omega
