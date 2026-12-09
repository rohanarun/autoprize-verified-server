-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1120)

import Spec
open Autoprize

theorem anc_lt (edges : List SpanEdge) (hw : wellOrdered edges) :
    ∀ a b, Ancestor edges a b → b < a := by
  intro a b h
  induction h with
  | direct hm => exact hw _ hm
  | trans _ _ ih1 ih2 => omega

theorem solution : Autoprize.Statement := by
  intro edges hw
  exact ⟨anc_lt edges hw, fun a h => Nat.lt_irrefl a (anc_lt edges hw a a h)⟩
