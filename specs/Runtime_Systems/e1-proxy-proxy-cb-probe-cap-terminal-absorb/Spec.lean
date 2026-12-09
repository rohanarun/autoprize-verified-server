namespace Autoprize

def PProxyCbProbeCap1Step (st : Nat) : Nat := if st < 6 then st + 1 else 6

def PProxyCbProbeCap1Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PProxyCbProbeCap1Run n (PProxyCbProbeCap1Step s)

def Statement : Prop :=
  ∀ n : Nat, PProxyCbProbeCap1Run n 6 = 6

end Autoprize
