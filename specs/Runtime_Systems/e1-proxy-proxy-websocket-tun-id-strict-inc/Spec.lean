namespace Autoprize

def PProxyWebsocketTun5NextId (id : Nat) : Nat := id + 2

def PProxyWebsocketTun5AllocN : Nat → Nat → Nat
  | 0, id => id
  | n + 1, id => PProxyWebsocketTun5AllocN n (PProxyWebsocketTun5NextId id)

def Statement : Prop :=
  ∀ n id : Nat, PProxyWebsocketTun5AllocN n id = id + 2 * n ∧ PProxyWebsocketTun5AllocN n id % 2 = id % 2

end Autoprize
