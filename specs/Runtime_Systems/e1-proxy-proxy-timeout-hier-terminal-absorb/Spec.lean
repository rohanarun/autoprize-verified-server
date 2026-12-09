namespace Autoprize

def PProxyTimeoutHier1Step (st : Nat) : Nat := if st < 12 then st + 1 else 12

def PProxyTimeoutHier1Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PProxyTimeoutHier1Run n (PProxyTimeoutHier1Step s)

def Statement : Prop :=
  ∀ n : Nat, PProxyTimeoutHier1Run n 12 = 12

end Autoprize
