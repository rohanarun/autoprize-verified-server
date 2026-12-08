namespace Autoprize

structure IpPkt where
  ttl : Nat
  hops : Nat
  dropped : Bool
  deriving DecidableEq, Repr

inductive HopStep : IpPkt → IpPkt → Prop where
  | forward (p : IpPkt) (hAlive : p.dropped = false) (hTtl : 2 ≤ p.ttl) :
      HopStep p { ttl := p.ttl - 1, hops := p.hops + 1, dropped := false }
  | dropExpired (p : IpPkt) (hAlive : p.dropped = false) (hTtl : p.ttl ≤ 1) :
      HopStep p { p with dropped := true }

inductive HopReach : IpPkt → IpPkt → Prop where
  | refl (p : IpPkt) : HopReach p p
  | step {p1 p2 p3 : IpPkt} : HopStep p1 p2 → HopReach p2 p3 → HopReach p1 p3

def Statement : Prop :=
  ∀ (initTtl : Nat) (p : IpPkt),
    1 ≤ initTtl →
    HopReach { ttl := initTtl, hops := 0, dropped := false } p →
    p.hops + p.ttl = initTtl ∧ 1 ≤ p.ttl ∧ p.hops < initTtl

end Autoprize