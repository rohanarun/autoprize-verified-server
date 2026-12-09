namespace Autoprize

def PProxyConnPoolCap1Step (st : Nat) : Nat := if st < 16 then st + 1 else 16

def PProxyConnPoolCap1Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PProxyConnPoolCap1Run n (PProxyConnPoolCap1Step s)

def Statement : Prop :=
  ∀ n : Nat, PProxyConnPoolCap1Run n 16 = 16

end Autoprize
