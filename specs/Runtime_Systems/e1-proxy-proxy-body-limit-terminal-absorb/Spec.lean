namespace Autoprize

def PProxyBodyLimit1Step (st : Nat) : Nat := if st < 16 then st + 1 else 16

def PProxyBodyLimit1Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PProxyBodyLimit1Run n (PProxyBodyLimit1Step s)

def Statement : Prop :=
  ∀ n : Nat, PProxyBodyLimit1Run n 16 = 16

end Autoprize
