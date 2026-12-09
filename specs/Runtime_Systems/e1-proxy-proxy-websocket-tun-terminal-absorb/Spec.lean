namespace Autoprize

def PProxyWebsocketTun1Step (st : Nat) : Nat := if st < 7 then st + 1 else 7

def PProxyWebsocketTun1Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PProxyWebsocketTun1Run n (PProxyWebsocketTun1Step s)

def Statement : Prop :=
  ∀ n : Nat, PProxyWebsocketTun1Run n 7 = 7

end Autoprize
