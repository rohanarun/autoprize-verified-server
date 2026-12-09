namespace Autoprize

def PProxyShadowIso3Step (st : Nat) : Nat := if st < 6 then st + 1 else 6

def PProxyShadowIso3Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PProxyShadowIso3Run n (PProxyShadowIso3Step s)

def Statement : Prop :=
  ∀ n s : Nat, s ≤ 6 → PProxyShadowIso3Run n s = min (s + n) 6

end Autoprize
