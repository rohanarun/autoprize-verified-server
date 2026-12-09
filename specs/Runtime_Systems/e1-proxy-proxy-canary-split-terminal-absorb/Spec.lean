namespace Autoprize

def PProxyCanarySplit1Step (st : Nat) : Nat := if st < 10 then st + 1 else 10

def PProxyCanarySplit1Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PProxyCanarySplit1Run n (PProxyCanarySplit1Step s)

def Statement : Prop :=
  ∀ n : Nat, PProxyCanarySplit1Run n 10 = 10

end Autoprize
