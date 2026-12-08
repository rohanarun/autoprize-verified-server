-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #131)

import Spec
open Autoprize

def PayInv (s : State) : Prop :=
  uniqueExecKeys s.executed ∧ ∀ k r, (k, r) ∈ s.executed → s.store k = some r

theorem payInv_init : PayInv initState := by
  constructor
  · show uniqueExecKeys []
    simp only [uniqueExecKeys]
  · intro k r h
    simp [initState] at h

theorem payInv_step (s s' : State) (h : Step s s') (hi : PayInv s) : PayInv s' := by
  obtain ⟨hu, hm⟩ := hi
  cases h with
  | execFresh key res hFresh =>
    constructor
    · show uniqueExecKeys ((key, res) :: s.executed)
      simp only [uniqueExecKeys]
      refine ⟨?_, hu⟩
      intro r hr
      have h1 := hm key r hr
      rw [hFresh] at h1
      cases h1
    · intro k r hk
      have hk' : (k, r) ∈ (key, res) :: s.executed := hk
      show (if k = key then some res else s.store k) = some r
      simp only [List.mem_cons, Prod.mk.injEq] at hk'
      rcases hk' with ⟨h1, h2⟩ | hk2
      · rw [if_pos h1, h2]
      · by_cases hkk : k = key
        · rw [hkk] at hk2
          rw [hm key r hk2] at hFresh
          cases hFresh
        · rw [if_neg hkk]
          exact hm k r hk2
  | replayCached key res hCached => exact ⟨hu, hm⟩

theorem payInv_reachable (s : State) (h : Reachable s) : PayInv s := by
  induction h with
  | init => exact payInv_init
  | step _ hs ih => exact payInv_step _ _ hs ih

theorem solution : Statement := by
  intro s h
  exact payInv_reachable s h
