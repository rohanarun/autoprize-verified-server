namespace Autoprize

def PProxyTimeoutHier3Step (st : Nat) : Nat := if st < 12 then st + 1 else 12

def PProxyTimeoutHier3Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PProxyTimeoutHier3Run n (PProxyTimeoutHier3Step s)

def Statement : Prop :=
  ∀ n s : Nat, s ≤ 12 → PProxyTimeoutHier3Run n s = min (s + n) 12

end Autoprize
