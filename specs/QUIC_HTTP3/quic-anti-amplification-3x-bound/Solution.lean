-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #282)

import Spec
open Autoprize

theorem step_preserves (s s' : AmpState)
    (h1 : s.validated = false -> s.bytesSent ≤ 3 * s.bytesRecv)
    (h2 : s.validated = true -> s.bytesRecv > 0)
    (hs : Step s s') :
    (s'.validated = false -> s'.bytesSent ≤ 3 * s'.bytesRecv) ∧
    (s'.validated = true -> s'.bytesRecv > 0) := by
  cases hs with
  | recvDatagram n =>
    refine ⟨fun hv => ?_, fun hv => ?_⟩
    · have h1' : s.bytesSent ≤ 3 * s.bytesRecv := h1 hv
      show s.bytesSent ≤ 3 * (s.bytesRecv + n)
      omega
    · have h2' : s.bytesRecv > 0 := h2 hv
      show s.bytesRecv + n > 0
      omega
  | sendDatagram n hle =>
    exact ⟨fun hv => hle hv, fun hv => h2 hv⟩
  | markValidated hpos =>
    refine ⟨fun hv => ?_, fun _ => hpos⟩
    first
      | exact absurd hv (by decide)
      | (simp at hv)
      | cases hv

theorem solution : Statement := by
  intro s h
  induction h with
  | base =>
    refine ⟨fun _ => ?_, fun hv => ?_⟩
    · show 0 ≤ 3 * 0
      omega
    · first
        | exact absurd hv (by decide)
        | (simp at hv)
        | cases hv
  | @step s s' _ hst ih => exact step_preserves s s' ih.1 ih.2 hst
