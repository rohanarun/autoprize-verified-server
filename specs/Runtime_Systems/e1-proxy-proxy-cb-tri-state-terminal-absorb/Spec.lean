namespace Autoprize

def PProxyCbTriState1Step (st : Nat) : Nat := if st < 6 then st + 1 else 6

def PProxyCbTriState1Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PProxyCbTriState1Run n (PProxyCbTriState1Step s)

def Statement : Prop :=
  ∀ n : Nat, PProxyCbTriState1Run n 6 = 6

end Autoprize
