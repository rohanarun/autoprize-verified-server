namespace Autoprize

def PDnsTcTcpFallback7RemTTL (ttl elapsed : Nat) : Nat := ttl - elapsed

def Statement : Prop :=
  ∀ ttl e1 e2 : Nat, e1 ≤ e2 →
    PDnsTcTcpFallback7RemTTL ttl e2 ≤ PDnsTcTcpFallback7RemTTL ttl e1 ∧ PDnsTcTcpFallback7RemTTL ttl ttl = 0

end Autoprize
