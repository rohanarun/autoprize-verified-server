-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #283)

import Spec
open Autoprize

namespace AutoprizeSolution

theorem settings_control (sk : H3StreamKind) (h : frameAllowed sk .settings = true) :
    sk = .control := by
  revert h
  cases sk <;> decide

theorem data_request (sk : H3StreamKind) (h : frameAllowed sk .data = true) :
    sk = .request := by
  revert h
  cases sk <;> decide

theorem step_accepted (s s' : H3State) (hs : Step s s') :
    s'.accepted = s.accepted ∨
    ∃ sk fr, frameAllowed sk fr = true ∧ s'.accepted = (sk, fr) :: s.accepted := by
  cases hs with
  | openControl sid _ =>
    left
    split <;> rfl
  | recvFrame sk fr _ =>
    by_cases h : frameAllowed sk fr = true
    · right
      exact ⟨sk, fr, h, by simp [h]⟩
    · left
      simp [h]

theorem reach_inv (s : H3State) (hr : Reachable s) :
    ∀ p ∈ s.accepted, frameAllowed p.1 p.2 = true := by
  induction hr with
  | base => simp
  | step _ hst ih =>
    rcases step_accepted _ _ hst with h | ⟨sk, fr, hf, h⟩
    · rw [h]
      exact ih
    · rw [h]
      intro p hp
      simp only [List.mem_cons] at hp
      rcases hp with rfl | hp
      · exact hf
      · exact ih p hp

end AutoprizeSolution

open AutoprizeSolution in
theorem solution : Statement := by
  intro s hr
  have hi := reach_inv s hr
  refine ⟨hi, ?_, ?_⟩
  · intro p hp he
    have h1 := hi p hp
    rw [he] at h1
    exact settings_control _ h1
  · intro p hp he
    have h1 := hi p hp
    rw [he] at h1
    exact data_request _ h1
