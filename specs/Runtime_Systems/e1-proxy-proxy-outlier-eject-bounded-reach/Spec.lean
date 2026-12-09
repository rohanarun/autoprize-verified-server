namespace Autoprize

def PProxyOutlierEject3Step (st : Nat) : Nat := if st < 10 then st + 1 else 10

def PProxyOutlierEject3Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PProxyOutlierEject3Run n (PProxyOutlierEject3Step s)

def Statement : Prop :=
  ∀ n s : Nat, s ≤ 10 → PProxyOutlierEject3Run n s = min (s + n) 10

end Autoprize
