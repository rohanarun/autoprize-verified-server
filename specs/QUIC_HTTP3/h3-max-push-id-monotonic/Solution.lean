-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #682)

import Spec
open Autoprize

theorem run_mono : ∀ (fs : List PushFrame) (st st' : PushState),
    runPush st fs = some st' →
    st.maxPushId ≤ st'.maxPushId ∧ (∀ pid, pid ∈ st.cancelled → pid ∈ st'.cancelled)
  | [], st, st', h => by
    simp only [runPush, Option.some.injEq] at h
    subst h
    exact ⟨Nat.le_refl _, fun _ hp => hp⟩
  | f :: fs, st, st', h => by
    cases f with
    | maxPush m =>
      by_cases hm : st.maxPushId ≤ m
      · simp [runPush, stepPush, hm] at h
        have ih := run_mono fs _ _ h
        exact ⟨Nat.le_trans hm ih.1, fun p hp => ih.2 p hp⟩
      · simp [runPush, stepPush, hm] at h
    | cancelPush pid =>
      simp only [runPush, stepPush] at h
      have ih := run_mono fs _ _ h
      exact ⟨ih.1, fun p hp => ih.2 p (List.mem_cons_of_mem _ hp)⟩

theorem cancelled_not_allowed (st : PushState) (pid : Nat) (h : pid ∈ st.cancelled) :
    pushAllowed st pid = false := by
  have hc : st.cancelled.contains pid = true := by simpa using h
  unfold pushAllowed
  rw [hc]
  simp

theorem solution : Statement :=
  ⟨fun st st' fs h => run_mono fs st st' h, cancelled_not_allowed⟩
