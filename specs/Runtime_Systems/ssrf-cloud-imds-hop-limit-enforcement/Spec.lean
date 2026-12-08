namespace Autoprize

def remainingTtl (initTtl hops : Nat) : Nat :=
  initTtl - hops

def imdsTokenDelivered (isPut hasTtlHdr : Bool) (imdsHopLimit proxyHops : Nat) : Bool :=
  isPut && hasTtlHdr && decide (0 < remainingTtl imdsHopLimit proxyHops)

def Statement : Prop :=
  (∀ (isPut hasTtlHdr : Bool) (proxyHops : Nat),
    1 ≤ proxyHops → imdsTokenDelivered isPut hasTtlHdr 1 proxyHops = false) ∧
  (∀ (hasTtlHdr : Bool) (lim hops : Nat),
    imdsTokenDelivered false hasTtlHdr lim hops = false) ∧
  (imdsTokenDelivered true true 1 0 = true)

end Autoprize