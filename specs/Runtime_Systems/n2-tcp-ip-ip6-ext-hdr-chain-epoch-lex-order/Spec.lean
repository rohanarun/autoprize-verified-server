namespace Autoprize

def PIp6ExtHdrChain7OrderKey (epoch seq : Nat) : Nat := epoch * (65) + seq

def Statement : Prop :=
  ∀ e1 e2 s1 s2 : Nat, e1 < e2 → s1 ≤ 64 →
    PIp6ExtHdrChain7OrderKey e1 s1 < PIp6ExtHdrChain7OrderKey e2 s2

end Autoprize
