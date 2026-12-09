namespace Autoprize

def PProxyShadowIso1Step (st : Nat) : Nat := if st < 6 then st + 1 else 6

def PProxyShadowIso1Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PProxyShadowIso1Run n (PProxyShadowIso1Step s)

def Statement : Prop :=
  ∀ n : Nat, PProxyShadowIso1Run n 6 = 6

end Autoprize
