namespace Autoprize

def PProxyDrain5037UpdateGoaway (cur proposed : Nat) : Nat := min cur proposed

def Statement : Prop :=
  ∀ c p1 p2 : Nat,
    PProxyDrain5037UpdateGoaway (PProxyDrain5037UpdateGoaway c p1) p2 ≤ c ∧
    PProxyDrain5037UpdateGoaway (PProxyDrain5037UpdateGoaway c p1) p2 ≤ p1 ∧
    PProxyDrain5037UpdateGoaway (PProxyDrain5037UpdateGoaway c p1) p2 ≤ p2

end Autoprize
