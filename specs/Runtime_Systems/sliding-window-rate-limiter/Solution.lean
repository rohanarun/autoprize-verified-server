-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #126)

import Spec
open Autoprize

theorem filter_filter_mono (w a b : Nat) (hab : a ≤ b) (l : List Nat) :
    (l.filter (fun ts => decide (a < ts + w))).filter (fun ts => decide (b < ts + w))
      = l.filter (fun ts => decide (b < ts + w)) := by
  induction l with
  | nil => rfl
  | cons x xs ih =>
    by_cases h1 : a < x + w
    · by_cases h2 : b < x + w
      · simp [h1, h2, ih]
      · simp [h1, h2, ih]
    · have h2 : ¬ b < x + w := by omega
      simp [h1, h2, ih]

theorem step_inv (limit window : Nat) (hw : window ≥ 1) (s : State) (now : Nat)
    (hMono : s.lastTime ≤ now)
    (hlog : s.log = s.admitted.filter (fun ts => decide (s.lastTime < ts + window)))
    (hlen : s.log.length ≤ limit) :
    (onArrive limit window now s).log
      = (onArrive limit window now s).admitted.filter
          (fun ts => decide ((onArrive limit window now s).lastTime < ts + window)) ∧
    (onArrive limit window now s).log.length ≤ limit := by
  have hp : prune window now s.log
      = s.admitted.filter (fun ts => decide (now < ts + window)) := by
    unfold prune
    rw [hlog]
    exact filter_filter_mono window s.lastTime now hMono s.admitted
  have hplen : (prune window now s.log).length ≤ s.log.length :=
    List.length_filter_le _ _
  have e3 : (onArrive limit window now s).lastTime = now := rfl
  by_cases hc : (prune window now s.log).length < limit
  · have e1 : (onArrive limit window now s).log = now :: prune window now s.log := by
      simp [onArrive, checkReq, hc]
    have e2 : (onArrive limit window now s).admitted = now :: s.admitted := by
      simp [onArrive, checkReq, hc]
    rw [e1, e2, e3]
    constructor
    · have hnow : now < now + window := by omega
      simp [hp, hnow]
    · simp only [List.length_cons]
      omega
  · have e1 : (onArrive limit window now s).log = prune window now s.log := by
      simp [onArrive, checkReq, hc]
    have e2 : (onArrive limit window now s).admitted = s.admitted := by
      simp [onArrive, checkReq, hc]
    rw [e1, e2, e3]
    exact ⟨hp, by omega⟩

theorem inv_reach (limit window : Nat) (hw : window ≥ 1) (s : State)
    (h : Reachable limit window s) :
    s.log = s.admitted.filter (fun ts => decide (s.lastTime < ts + window)) ∧
    s.log.length ≤ limit := by
  induction h with
  | init => exact ⟨rfl, Nat.zero_le _⟩
  | @step s0 s1 hr hs ih =>
    cases hs with
    | arrive now hMono =>
      exact step_inv limit window hw s0 now hMono ih.1 ih.2

theorem solution : Statement := by
  intro limit window hw s hr
  obtain ⟨hlog, hlen⟩ := inv_reach limit window hw s hr
  refine ⟨hlen, ?_⟩
  rw [← hlog]
  exact hlen
