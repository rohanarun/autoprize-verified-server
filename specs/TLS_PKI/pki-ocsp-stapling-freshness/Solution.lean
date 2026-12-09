-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #724)

import Spec
open Autoprize

theorem fresh_mono (s1 s2 now : Nat) (r : OCSPResp) (hs : s1 ≤ s2)
    (h : ocspFresh s1 now r = true) : ocspFresh s2 now r = true := by
  simp only [ocspFresh, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  first
  | omega
  | grind

theorem part1 : ∀ (ms : Bool) (maxSpan now : Nat) (r : OCSPResp),
    r.status = OCSPStatus.revoked → checkStaple ms maxSpan now (some r) = false := by
  intro ms maxSpan now r h
  simp [checkStaple, h]

theorem part2 : ∀ (maxSpan now : Nat),
    checkStaple true maxSpan now none = false := by
  intro maxSpan now
  first
  | rfl
  | simp [checkStaple]

theorem part3 : ∀ (ms : Bool) (s1 s2 now : Nat) (o : Option OCSPResp),
    s1 <= s2 → checkStaple ms s1 now o = true → checkStaple ms s2 now o = true := by
  intro ms s1 s2 now o hs h
  cases o with
  | none =>
    first
    | exact h
    | simpa [checkStaple] using h
  | some r =>
    have hm := fresh_mono s1 s2 now r hs
    cases ms <;> cases hr : r.status <;> simp_all [checkStaple]

theorem solution : Statement := ⟨part1, part2, part3⟩
