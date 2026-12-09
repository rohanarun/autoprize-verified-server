-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #822)

import Spec
open Autoprize

namespace Autoprize

def ReplayInv (e0 : Nat) (s : ReplayState) : Prop :=
  noDup s.seen ∧ e0 ≤ s.curEpoch ∧ (∀ t : ZeroRttToken, t ∈ s.seen → t.epoch ≤ s.curEpoch)

theorem noDup_cons (t : ZeroRttToken) (l : List ZeroRttToken)
    (h1 : t ∉ l) (h2 : noDup l) : noDup (t :: l) := by
  show t ∉ l ∧ noDup l
  exact ⟨h1, h2⟩

theorem replayInv_init (e0 : Nat) :
    ReplayInv e0 { curEpoch := e0, seen := [] } := by
  refine ⟨?_, ?_, ?_⟩
  · show True
    trivial
  · show e0 ≤ e0
    exact Nat.le_refl e0
  · intro t ht
    exact absurd ht (List.not_mem_nil)

theorem replayInv_accept (e0 : Nat) (s : ReplayState) (t : ZeroRttToken)
    (hEpoch : t.epoch = s.curEpoch) (hFresh : t ∉ s.seen)
    (hi : ReplayInv e0 s) :
    ReplayInv e0 { s with seen := t :: s.seen } := by
  obtain ⟨h1, h2, h3⟩ := hi
  refine ⟨?_, ?_, ?_⟩
  · show noDup (t :: s.seen)
    exact noDup_cons t s.seen hFresh h1
  · show e0 ≤ s.curEpoch
    exact h2
  · intro u hu
    show u.epoch ≤ s.curEpoch
    have hu' : u ∈ t :: s.seen := hu
    rcases List.mem_cons.mp hu' with heq | hmem
    · rw [heq, hEpoch]
      exact Nat.le_refl _
    · exact h3 u hmem

theorem replayInv_advance (e0 : Nat) (s : ReplayState)
    (hi : ReplayInv e0 s) :
    ReplayInv e0 { curEpoch := s.curEpoch + 1, seen := s.seen } := by
  obtain ⟨h1, h2, h3⟩ := hi
  refine ⟨?_, ?_, ?_⟩
  · show noDup s.seen
    exact h1
  · show e0 ≤ s.curEpoch + 1
    omega
  · intro u hu
    show u.epoch ≤ s.curEpoch + 1
    have := h3 u hu
    omega

theorem replayInv_step (e0 : Nat) {s1 s2 : ReplayState}
    (h : ReplayStep s1 s2) (hi : ReplayInv e0 s1) : ReplayInv e0 s2 := by
  cases h
  next t hE hF => exact replayInv_accept e0 _ t hE hF hi
  next => exact replayInv_advance e0 _ hi

theorem replayInv_reach (e0 : Nat) {s1 s2 : ReplayState}
    (h : ReplayReach s1 s2) : ReplayInv e0 s1 → ReplayInv e0 s2 := by
  induction h with
  | refl s => exact fun hi => hi
  | step hs _ ih => exact fun hi => ih (replayInv_step e0 hs hi)

end Autoprize

theorem solution : Statement := by
  intro e0 s h
  exact Autoprize.replayInv_reach e0 h (Autoprize.replayInv_init e0)
