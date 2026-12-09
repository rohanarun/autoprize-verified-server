namespace Autoprize

def PProxyWebsocketTun3Step (st : Nat) : Nat := if st < 7 then st + 1 else 7

def PProxyWebsocketTun3Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PProxyWebsocketTun3Run n (PProxyWebsocketTun3Step s)

def Statement : Prop :=
  ∀ n s : Nat, s ≤ 7 → PProxyWebsocketTun3Run n s = min (s + n) 7

end Autoprize
