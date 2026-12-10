-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #2026)

import Spec
open Autoprize

theorem flush_conserve_nat (s q k : Nat) :
    (s + min q k) + (q - min q k) = s + q := by
  omega

theorem solution : Statement := by
  intro p k
  show (p.sent + min p.pending k) + (p.pending - min p.pending k) = p.sent + p.pending
  exact flush_conserve_nat p.sent p.pending k
