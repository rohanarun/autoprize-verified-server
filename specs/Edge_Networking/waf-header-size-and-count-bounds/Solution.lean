-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #406)

import Spec
open Autoprize

theorem wafAllow_iff (lim : WafLimits) (r : WafReq) :
    wafAllow lim r = true ↔
      (r.headerLens.length ≤ lim.maxCount ∧ r.headerLens.sum ≤ lim.maxHdrB ∧ r.bodyLen ≤ lim.maxBodyB) := by
  unfold wafAllow
  simp only [decide_eq_true_eq]

theorem mem_wafFilter_iff (lim : WafLimits) (reqs : List WafReq) (r : WafReq) :
    r ∈ wafFilter lim reqs ↔ (r ∈ reqs ∧ wafAllow lim r = true) := by
  unfold wafFilter
  exact List.mem_filter

theorem solution : Statement := by
  intro lim reqs r
  rw [mem_wafFilter_iff, wafAllow_iff]
