-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #321)

import Spec
open Autoprize

theorem inv (maxConc : Nat) : ∀ s, Reachable maxConc s →
    s.maxConc = maxConc ∧ s.activeStreams.length ≤ s.maxConc ∧ s.activeStreams.Nodup ∧
    (s.tls13Ready = false → s.backendLog = []) ∧
    (∀ r ∈ s.backendLog, r.smugglingFree = true ∧ r.streamId % 2 = 1 ∧ r.tokenTenant = r.tenantId) := by
  intro s h
  induction h with
  | base => simp
  | step _ hs ih =>
    obtain ⟨h0, h1, h2, h3, h4⟩ := ih
    cases hs with
    | completeTls13 =>
      dsimp only
      exact ⟨h0, h1, h2, fun h => by simp at h, h4⟩
    | sendGoaway b _ => exact ⟨h0, h1, h2, h3, h4⟩
    | revokeJti j => exact ⟨h0, h1, h2, h3, h4⟩
    | dispatchBackend r ht hsm hodd hnot hlen _ htt _ =>
      dsimp only
      refine ⟨h0, by simp; omega, List.nodup_cons.mpr ⟨hnot, h2⟩,
        fun h => by rw [ht] at h; simp at h, ?_⟩
      intro x hx
      rcases List.mem_cons.mp hx with rfl | hx
      · exact ⟨hsm, hodd, htt⟩
      · exact h4 x hx
    | closeStream sid _ =>
      dsimp only
      exact ⟨h0, Nat.le_trans (List.Sublist.length_le List.erase_sublist) h1,
        List.Sublist.nodup List.erase_sublist h2, h3, h4⟩

theorem solution : Autoprize.Statement := by
  intro maxConc s h
  obtain ⟨h0, h1, h2, h3, h4⟩ := inv maxConc s h
  exact ⟨h0 ▸ h1, h2, h3, h4⟩
