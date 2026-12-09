-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #701)

import Spec
open Autoprize

theorem accept_iff (t : TicketMeta) (r : EarlyDataReq) :
    acceptEarlyData t r = true ↔
    (r.cipher = t.cipher ∧ r.alpn = t.alpn ∧ r.dataLen ≤ t.maxEarlyData) := by
  unfold acceptEarlyData
  first
    | simp [Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq, and_assoc]
    | grind
    | (constructor
       · intro h
         simp at h
         grind
       · intro h
         simp [h.1, h.2.1, h.2.2])

theorem solution : Statement := by
  intro t r
  exact accept_iff t r
