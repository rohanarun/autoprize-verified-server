-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #2180)

import Spec
open Autoprize

theorem solution : Statement := by
  intro active cap isOpen h
  unfold PTls13MtlsClientauth6Event
  split
  · split <;> omega
  · omega
