-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #609)

import Spec
open Autoprize

theorem rollover_some (acc acc' : Account) (req : RolloverReq)
    (h : applyRollover acc req = some acc') :
    acc'.acctId = acc.acctId ∧ acc'.pubKey = req.innerKey ∧ acc'.pubKey ≠ acc.pubKey := by
  unfold applyRollover at h
  split at h
  · rename_i hc
    simp only [Option.some.injEq] at h
    subst h
    simp only [Bool.and_eq_true, beq_iff_eq, bne_iff_ne, ne_eq] at hc
    exact ⟨rfl, rfl, hc.2⟩
  · contradiction

theorem rollover_mismatch (acc : Account) (req : RolloverReq)
    (hne : req.outerAcct ≠ req.innerAcct) : applyRollover acc req = none := by
  unfold applyRollover
  split
  · rename_i hc
    simp only [Bool.and_eq_true, beq_iff_eq, bne_iff_ne, ne_eq] at hc
    exact absurd (hc.1.1.2.trans hc.1.2.symm) hne
  · rfl

theorem solution : Statement :=
  ⟨rollover_some, rollover_mismatch⟩
