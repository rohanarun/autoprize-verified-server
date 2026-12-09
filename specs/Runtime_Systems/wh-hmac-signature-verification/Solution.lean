-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: tcb_dna (proof #719)

import Spec
open Autoprize

theorem solution : Statement := by
  intro M hinj s1 t1 b1 s2 t2 b2 sig h1 h2
  unfold verifyWebhook at h1 h2
  have e1 : sig = M s1 t1 b1 := of_decide_eq_true h1
  have e2 : sig = M s2 t2 b2 := of_decide_eq_true h2
  exact hinj s1 t1 b1 s2 t2 b2 (e1.symm.trans e2)
