namespace Autoprize

structure FiveTuple where
  srcIp : Nat
  dstIp : Nat
  srcPort : Nat
  dstPort : Nat
  proto : Nat
  deriving DecidableEq, Repr

structure Packet where
  tuple : FiveTuple
  seqNum : Nat
  payloadLen : Nat
  deriving DecidableEq, Repr

def ecmpHash (t : FiveTuple) : Nat :=
  t.srcIp * 131 + t.dstIp * 257 + t.srcPort * 17 + t.dstPort * 31 + t.proto

def selectEcmpPath (numPaths : Nat) (p : Packet) : Nat :=
  ecmpHash p.tuple % numPaths

def Statement : Prop :=
  (∀ (k : Nat) (p : Packet), 0 < k → selectEcmpPath k p < k) ∧
  (∀ (k : Nat) (p1 p2 : Packet), p1.tuple = p2.tuple → selectEcmpPath k p1 = selectEcmpPath k p2)

end Autoprize