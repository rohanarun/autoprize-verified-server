namespace Autoprize

def PProxyViaLoop1Step (st : Nat) : Nat := if st < 8 then st + 1 else 8

def PProxyViaLoop1Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PProxyViaLoop1Run n (PProxyViaLoop1Step s)

def Statement : Prop :=
  ∀ n : Nat, PProxyViaLoop1Run n 8 = 8

end Autoprize
