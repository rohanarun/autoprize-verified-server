-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #829)

import Spec
open Autoprize

namespace Autoprize

theorem strict_inv : ∀ {s t : ConnLog}, StrictReach s t →
    s.mode = .strict → s.plaintextAccepted = 0 →
    t.mode = .strict ∧ t.plaintextAccepted = 0 := by
  intro s t h
  induction h with
  | refl s =>
    intro h1 h2
    exact ⟨h1, h2⟩
  | step hs _ ih =>
    intro h1 h2
    cases hs with
    | acceptTls => exact ih h1 h2
    | acceptPlaintext hMode =>
      exact absurd (h1.symm.trans hMode) (by decide)

end Autoprize

theorem solution : Statement := by
  intro s h
  exact Autoprize.strict_inv h rfl rfl
