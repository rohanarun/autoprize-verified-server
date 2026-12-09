-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #861)

import Spec
open Autoprize

theorem mapped_eq_v4 (ip : V4) : allowAddr (.v6MappedV4 ip) = allowAddr (.v4 ip) := by
  rfl

theorem mapped_loopback_blocked :
    allowAddr (.v6MappedV4 { a := 127, b := 0, c := 0, d := 1 }) = false := by
  first
  | rfl
  | decide
  | simp [allowAddr, isPrivateV4]

theorem mapped_linklocal_blocked :
    allowAddr (.v6MappedV4 { a := 169, b := 254, c := 169, d := 254 }) = false := by
  first
  | rfl
  | decide
  | simp [allowAddr, isPrivateV4]

theorem v6_loopback_blocked : allowAddr .v6Loopback = false := by
  rfl

theorem solution : Statement :=
  ⟨mapped_eq_v4, mapped_loopback_blocked, mapped_linklocal_blocked, v6_loopback_blocked⟩
