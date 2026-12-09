namespace Autoprize

def PProxyWebsocketTun0Step (st : Nat) : Nat := if st < 7 then st + 1 else st

def Statement : Prop :=
  ∀ st : Nat, st ≤ PProxyWebsocketTun0Step st ∧ (st ≤ 7 → PProxyWebsocketTun0Step st ≤ 7)

end Autoprize
