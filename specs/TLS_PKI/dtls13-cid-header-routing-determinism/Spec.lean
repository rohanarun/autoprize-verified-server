namespace Autoprize

structure UdpPacket where
  peerIp : Nat
  peerPort : Nat
  cid : Option Nat

def routePacket (cidTable : Nat → Option Nat) (tupleTable : Nat → Nat → Option Nat)
    (pkt : UdpPacket) : Option Nat :=
  match pkt.cid with
  | some c => cidTable c
  | none => tupleTable pkt.peerIp pkt.peerPort

def Statement : Prop :=
  ∀ (cidTable : Nat → Option Nat) (tupleTable : Nat → Nat → Option Nat)
    (ip1 ip2 port1 port2 c : Nat),
    routePacket cidTable tupleTable { peerIp := ip1, peerPort := port1, cid := some c } =
    routePacket cidTable tupleTable { peerIp := ip2, peerPort := port2, cid := some c }

end Autoprize