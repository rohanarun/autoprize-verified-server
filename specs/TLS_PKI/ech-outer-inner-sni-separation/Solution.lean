-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #695)

import Spec
open Autoprize

theorem outer_sni_eq (p : String) : (buildOuterView p).sni = p := rfl

theorem inner_sni_eq (t : String) : (buildInnerView t).sni = t := rfl

theorem outer_kind_eq (p : String) : (buildOuterView p).echKind = EchExtKind.outer := rfl

theorem inner_kind_eq (t : String) : (buildInnerView t).echKind = EchExtKind.inner := rfl

theorem kinds_distinct : EchExtKind.outer ≠ EchExtKind.inner := by
  intro e
  cases e

theorem solution : Statement := by
  intro p t h
  refine ⟨?_, outer_sni_eq p, inner_sni_eq t, ?_⟩
  · rw [outer_sni_eq]
    exact h
  · rw [outer_kind_eq, inner_kind_eq]
    exact kinds_distinct
