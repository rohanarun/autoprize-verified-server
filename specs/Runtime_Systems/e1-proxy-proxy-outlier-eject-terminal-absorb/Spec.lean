namespace Autoprize

def PProxyOutlierEject1Step (st : Nat) : Nat := if st < 10 then st + 1 else 10

def PProxyOutlierEject1Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PProxyOutlierEject1Run n (PProxyOutlierEject1Step s)

def Statement : Prop :=
  ∀ n : Nat, PProxyOutlierEject1Run n 10 = 10

end Autoprize
