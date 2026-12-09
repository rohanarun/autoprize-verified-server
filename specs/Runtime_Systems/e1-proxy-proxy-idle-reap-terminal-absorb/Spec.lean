namespace Autoprize

def PProxyIdleReap1Step (st : Nat) : Nat := if st < 12 then st + 1 else 12

def PProxyIdleReap1Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PProxyIdleReap1Run n (PProxyIdleReap1Step s)

def Statement : Prop :=
  ∀ n : Nat, PProxyIdleReap1Run n 12 = 12

end Autoprize
