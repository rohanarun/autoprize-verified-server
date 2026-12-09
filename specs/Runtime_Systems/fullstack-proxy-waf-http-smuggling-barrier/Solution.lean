-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: daniel (proof #1084)

import Spec

namespace Autoprize

theorem eq_false_of_not_true {b : Bool} (h : ¬ (b = true)) : b = false := by
  cases b with
  | false => rfl
  | true => exact absurd rfl h

theorem fwd_parts (wafClean : Nat → Bool) (r : RawHttpReq) (b : BackendReq)
    (h : proxyWafForward wafClean r = some b) :
    !(r.hasCL && r.hasTE) = true ∧ wafClean b.bodyHash = true ∧ b.bodyHash = r.bodyHash ∧
      b.exactLen = (if r.hasCL then r.clVal else r.teLen) := by
  unfold proxyWafForward at h
  split at h
  · rename_i hboth
    cases h
  · rename_i hboth
    have hboth' : (r.hasCL && r.hasTE) = false := eq_false_of_not_true hboth
    split at h
    · rename_i hwaf
      cases h
    · rename_i hwaf
      have hwaf' : wafClean r.bodyHash = true := by
        cases hb : wafClean r.bodyHash with
        | false =>
            rw [hb] at hwaf
            exact absurd hwaf (by decide)
        | true => rfl
      injection h with hb
      subst hb
      refine ⟨?_, ?_, rfl, rfl⟩
      · simp only [hboth']
        rfl
      · simp only [hwaf']

end Autoprize

theorem solution : Autoprize.Statement := by
  intro wafClean r b h
  exact Autoprize.fwd_parts wafClean r b h
