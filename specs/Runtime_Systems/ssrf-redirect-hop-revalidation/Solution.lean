-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #863)

import Spec
open Autoprize

namespace Autoprize

def RInv (isPublic : Nat → Bool) (maxH : Nat) (s : RedirectState) : Prop :=
  s.maxHops = maxH ∧ s.hopsUsed ≤ s.maxHops ∧
  (∀ t : HopTarget, t ∈ s.visited → isAllowedScheme t.scheme = true ∧ isPublic t.ip = true)

theorem allowed_scheme_cases (sc : UrlScheme) (h : isAllowedScheme sc = true) :
    sc = .http ∨ sc = .https := by
  cases sc <;> simp_all [isAllowedScheme]

theorem rinv_init (isPublic : Nat → Bool) (maxH : Nat) :
    RInv isPublic maxH { maxHops := maxH, hopsUsed := 0, visited := [] } := by
  refine ⟨rfl, ?_, ?_⟩
  · simp
  · intro t ht
    simp at ht

theorem rinv_step (isPublic : Nat → Bool) (maxH : Nat) (s1 s2 : RedirectState)
    (h : RedirectStep isPublic s1 s2) (hi : RInv isPublic maxH s1) :
    RInv isPublic maxH s2 := by
  cases h with
  | followRedirect t hCap hScheme hPub =>
    obtain ⟨h1, h2, h3⟩ := hi
    refine ⟨h1, ?_, ?_⟩
    · show s1.hopsUsed + 1 ≤ s1.maxHops
      omega
    · intro u hu
      have hu2 : u ∈ t :: s1.visited := hu
      have hu' : u = t ∨ u ∈ s1.visited := List.mem_cons.mp hu2
      rcases hu' with hu' | hu'
      · subst hu'
        exact ⟨hScheme, hPub⟩
      · exact h3 u hu'

theorem rinv_reach (isPublic : Nat → Bool) (maxH : Nat) (s1 s2 : RedirectState)
    (h : RedirectReach isPublic s1 s2) :
    RInv isPublic maxH s1 → RInv isPublic maxH s2 := by
  induction h with
  | refl s => exact id
  | step hs _ ih =>
    intro hi
    exact ih (rinv_step isPublic maxH _ _ hs hi)

end Autoprize

theorem solution : Statement := by
  intro isPublic maxH s h
  have hi := rinv_reach isPublic maxH _ s h (rinv_init isPublic maxH)
  obtain ⟨h1, h2, h3⟩ := hi
  refine ⟨?_, ?_⟩
  · omega
  · intro t ht
    obtain ⟨hs, hp⟩ := h3 t ht
    exact ⟨allowed_scheme_cases t.scheme hs, hp⟩
