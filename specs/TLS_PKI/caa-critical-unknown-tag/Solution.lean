-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #710)

import Spec
open Autoprize

theorem unknownCritical_of (r : RawCAARec) (h1 : 128 ≤ r.flags) (h2 : r.knownTag = false) :
    isUnknownCritical r = true := by
  simp [isUnknownCritical, h1, h2]

theorem any_unknown_of_mem (rrs : List RawCAARec) (r : RawCAARec) (hr : r ∈ rrs)
    (h1 : 128 ≤ r.flags) (h2 : r.knownTag = false) :
    rrs.any isUnknownCritical = true :=
  List.any_eq_true.mpr ⟨r, hr, unknownCritical_of r h1 h2⟩

theorem eval_false_of_any (ca : Nat) (rrs : List RawCAARec)
    (h : rrs.any isUnknownCritical = true) : caaEvaluate ca rrs = false := by
  simp [caaEvaluate, h]

theorem mem_middle (r1 r2 : List RawCAARec) (bad : RawCAARec) :
    bad ∈ r1 ++ bad :: r2 := by
  simp

theorem solution : Statement := by
  constructor
  · intro ca r1 r2 bad h1 h2
    exact eval_false_of_any ca _ (any_unknown_of_mem _ bad (mem_middle r1 r2 bad) h1 h2)
  · intro ca rrs h r hr hf
    cases hk : r.knownTag with
    | true => rfl
    | false =>
      have h' := eval_false_of_any ca rrs (any_unknown_of_mem rrs r hr hf hk)
      rw [h'] at h
      cases h
