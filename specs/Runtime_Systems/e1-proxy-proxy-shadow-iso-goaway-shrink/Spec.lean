namespace Autoprize

def PProxyShadowIso7UpdateGoaway (cur proposed : Nat) : Nat := min cur proposed

def Statement : Prop :=
  ∀ c p1 p2 : Nat,
    PProxyShadowIso7UpdateGoaway (PProxyShadowIso7UpdateGoaway c p1) p2 ≤ c ∧
    PProxyShadowIso7UpdateGoaway (PProxyShadowIso7UpdateGoaway c p1) p2 ≤ p1 ∧
    PProxyShadowIso7UpdateGoaway (PProxyShadowIso7UpdateGoaway c p1) p2 ≤ p2

end Autoprize
