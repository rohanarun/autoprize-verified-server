-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #643)

import Spec
open Autoprize

theorem route_some (cidTable : Nat → Option Nat) (tupleTable : Nat → Nat → Option Nat)
    (ip port c : Nat) :
    routePacket cidTable tupleTable { peerIp := ip, peerPort := port, cid := some c } =
    cidTable c := by
  simp [routePacket]

theorem solution : Statement := by
  intro cidTable tupleTable ip1 ip2 port1 port2 c
  rw [route_some, route_some]
