-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #927)

import Spec
open Autoprize

namespace Autoprize

def WgInv (s : WgHs) : Prop :=
  (s.phase = .initSent → s.mac1Valid = true) ∧
  (s.phase = .respVerified → s.mac1Valid = true ∧ s.dhRespValid = true) ∧
  (s.phase = .transport → s.mac1Valid = true ∧ s.dhRespValid = true) ∧
  (0 < s.transportPackets → s.phase = .transport)

theorem wgInv_init :
    WgInv { phase := .idle, mac1Valid := false, dhRespValid := false, transportPackets := 0 } := by
  refine ⟨fun h => by simp at h, fun h => by simp at h, fun h => by simp at h, fun h => ?_⟩
  exact absurd h (Nat.lt_irrefl 0)

theorem wgInv_step {s t : WgHs} (h : WgHsStep s t) (hi : WgInv s) : WgInv t := by
  obtain ⟨h1, h2, h3, h4⟩ := hi
  cases h with
  | sendInit hp =>
    refine ⟨fun _ => rfl, fun h => by simp at h, fun h => by simp at h, fun hp' => ?_⟩
    have := h4 hp'
    simp [hp] at this
  | verifyResp hp hm =>
    refine ⟨fun h => by simp at h, fun _ => ⟨hm, rfl⟩, fun h => by simp at h, fun hp' => ?_⟩
    have := h4 hp'
    simp [hp] at this
  | deriveKeys hp =>
    exact ⟨fun h => by simp at h, fun h => by simp at h, fun _ => h2 hp, fun _ => rfl⟩
  | sendTransport hp =>
    exact ⟨fun h => h1 h, fun h => h2 h, fun h => h3 h, fun _ => hp⟩

theorem wgInv_reach {s t : WgHs} (h : WgHsReach s t) (hi : WgInv s) : WgInv t := by
  induction h with
  | refl => exact hi
  | step hs _ ih => exact ih (wgInv_step hs hi)

end Autoprize

theorem solution : Statement := by
  intro s hr hc
  have hi := wgInv_reach hr wgInv_init
  rcases hc with hc | hc
  · exact hi.2.2.1 hc
  · exact hi.2.2.1 (hi.2.2.2 hc)
