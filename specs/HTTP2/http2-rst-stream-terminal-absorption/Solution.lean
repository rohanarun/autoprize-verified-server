-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #284)

import Spec
open Autoprize

theorem step_not_idle (s s' : StreamState) (h : Step s s') : s'.phase ≠ H2Phase.idle := by
  cases h with
  | openHeaders hp => first | simp | grind
  | recvData n hp =>
    rcases hp with hp | hp
    · first | simp [hp] | simp_all | grind
    · first | simp [hp] | simp_all | grind
  | endRemote hp =>
    rcases hp with hp | hp
    · first | simp [hp] | simp_all | grind
    · first | simp [hp] | simp_all | grind
  | endLocal hp =>
    rcases hp with hp | hp
    · first | simp [hp] | simp_all | grind
    · first | simp [hp] | simp_all | grind
  | rstStream h1 h2 => first | simp | grind

theorem closed_no_step (s s' : StreamState) (hc : s.phase = H2Phase.closed) : ¬ Step s s' := by
  intro h
  cases h with
  | openHeaders hp => first | (rw [hc] at hp; cases hp) | simp_all | grind
  | recvData n hp =>
    rcases hp with hp | hp
    · first | (rw [hc] at hp; cases hp) | simp_all | grind
    · first | (rw [hc] at hp; cases hp) | simp_all | grind
  | endRemote hp =>
    rcases hp with hp | hp
    · first | (rw [hc] at hp; cases hp) | simp_all | grind
    · first | (rw [hc] at hp; cases hp) | simp_all | grind
  | endLocal hp =>
    rcases hp with hp | hp
    · first | (rw [hc] at hp; cases hp) | simp_all | grind
    · first | (rw [hc] at hp; cases hp) | simp_all | grind
  | rstStream h1 h2 => exact h2 hc

theorem idle_zero (s : StreamState) (h : Reachable s) :
    s.phase = H2Phase.idle → s.dataBytes = 0 := by
  induction h with
  | base => intro _; rfl
  | step hr hst ih => intro hi; exact absurd hi (step_not_idle _ _ hst)

theorem solution : Statement := by
  intro s h
  exact ⟨idle_zero s h, fun hc s' => closed_no_step s s' hc⟩
