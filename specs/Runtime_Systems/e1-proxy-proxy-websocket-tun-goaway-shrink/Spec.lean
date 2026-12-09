namespace Autoprize

def PProxyWebsocketTun7UpdateGoaway (cur proposed : Nat) : Nat := min cur proposed

def Statement : Prop :=
  ∀ c p1 p2 : Nat,
    PProxyWebsocketTun7UpdateGoaway (PProxyWebsocketTun7UpdateGoaway c p1) p2 ≤ c ∧
    PProxyWebsocketTun7UpdateGoaway (PProxyWebsocketTun7UpdateGoaway c p1) p2 ≤ p1 ∧
    PProxyWebsocketTun7UpdateGoaway (PProxyWebsocketTun7UpdateGoaway c p1) p2 ≤ p2

end Autoprize
