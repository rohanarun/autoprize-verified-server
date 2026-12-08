-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: thijsmissiaen (proof #163)

import Spec

open Autoprize

theorem solution : Autoprize.Statement := by
  intro maxQuota s hReach
  induction hReach with
  | init =>
    intro uid
    simp [initState]
  | @step s s' hReach hStep ih =>
    cases hStep with
    | grant uid' hUnder =>
      intro uid
      by_cases h : uid = uid'
      · subst h
        have hlen := (ih uid).2
        simp [hlen]
        omega
      · have hne : (uid' == uid) = false := beq_false_of_ne (Ne.symm h)
        have hih := ih uid
        simp [h, hne, hih]
