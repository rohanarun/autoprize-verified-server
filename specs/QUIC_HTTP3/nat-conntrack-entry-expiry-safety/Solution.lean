-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #810)

import Spec
open Autoprize

theorem ct_filter_idem (p : CtEntry → Bool) (l : List CtEntry) :
    (l.filter p).filter p = l.filter p := by
  induction l with
  | nil => rfl
  | cons a t ih =>
    by_cases h : p a = true
    · first
        | simp [List.filter_cons, h, ih]
        | grind [List.filter_cons]
    · first
        | simp [List.filter_cons, h, ih]
        | grind [List.filter_cons]

theorem ct_mem_gc (now : Nat) (tbl : List CtEntry) (e : CtEntry) :
    e ∈ gcTable now tbl ↔ e ∈ tbl ∧ now < e.lastSeen + e.timeout := by
  first
    | simp [gcTable, isActiveCt, List.mem_filter]
    | (unfold gcTable isActiveCt; rw [List.mem_filter]; simp)
    | grind [gcTable, isActiveCt, List.mem_filter]

theorem solution : Statement := by
  intro now tbl
  exact ⟨fun e => ct_mem_gc now tbl e, ct_filter_idem (isActiveCt now) tbl⟩
