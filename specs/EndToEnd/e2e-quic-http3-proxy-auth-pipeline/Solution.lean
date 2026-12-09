-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: tcb_dna (proof #541)

import Spec
open Autoprize

/-! Proof for autoprize challenge `e2e-quic-http3-proxy-auth-pipeline`.
  The conclusion of `Statement` is itself an inductive invariant (`H3Inv`): it holds at `base`
  and every `Step` preserves it (`maxStreams` only grows, dispatch needs `rlRemaining > 0`,
  a fresh stream id and `tls13Ready = true`). -/

def H3Inv (initRl : Nat) (s : H3StackState) : Prop :=
  (s.tls13Ready = true -> s.addrValidated = true) ∧
  (s.tls13Ready = false -> s.backendLog = []) ∧
  s.openedStreams.Nodup ∧
  s.backendLog.length + s.rlRemaining = initRl ∧
  (∀ r ∈ s.backendLog,
    r.streamId % 4 = 0 ∧ r.streamId / 4 < s.maxStreams ∧ r.credTenant = r.tenantId)

theorem h3_step (initRl : Nat) (s t : H3StackState) (hs : H3Inv initRl s) (h : Step s t) :
    H3Inv initRl t := by
  obtain ⟨h1, h2, h3, h4, h5⟩ := hs
  cases h with
  | validateAddr => exact ⟨fun _ => rfl, h2, h3, h4, h5⟩
  | finishTls13 hv => exact ⟨fun _ => hv, fun hf => by simp at hf, h3, h4, h5⟩
  | raiseMaxStreams m =>
    refine ⟨h1, h2, h3, h4, ?_⟩
    intro r hr
    obtain ⟨a, b, c⟩ := h5 r hr
    exact ⟨a, Nat.lt_of_lt_of_le b (Nat.le_max_left _ _), c⟩
  | revokeJti jti => exact ⟨h1, h2, h3, h4, h5⟩
  | beginDrain => exact ⟨h1, h2, h3, h4, h5⟩
  | dispatchH3 r hv ht hd hmod hlt hnew hrl hten hjti =>
    refine ⟨fun _ => hv, fun hf => by simp_all, ?_, ?_, ?_⟩
    · exact List.nodup_cons.mpr ⟨hnew, h3⟩
    · simp only [List.length_cons]; omega
    · intro r' hr'
      cases hr' with
      | head => exact ⟨hmod, hlt, hten⟩
      | tail _ hr'' => exact h5 r' hr''

theorem solution : Statement := by
  intro initMax initRl s hr
  induction hr with
  | base =>
    refine ⟨fun h => by simp at h, fun _ => rfl, List.nodup_nil, by simp, ?_⟩
    intro r hr; cases hr
  | step _ hstep ih => exact h3_step initRl _ _ ih hstep
