namespace Autoprize

def PProxyViaLoop3Step (st : Nat) : Nat := if st < 8 then st + 1 else 8

def PProxyViaLoop3Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PProxyViaLoop3Run n (PProxyViaLoop3Step s)

def Statement : Prop :=
  ∀ n s : Nat, s ≤ 8 → PProxyViaLoop3Run n s = min (s + n) 8

end Autoprize
