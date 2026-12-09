namespace Autoprize

def PIp4FragOverlap7OrderKey (epoch seq : Nat) : Nat := epoch * (1501) + seq

def Statement : Prop :=
  ∀ e1 e2 s1 s2 : Nat, e1 < e2 → s1 ≤ 1500 →
    PIp4FragOverlap7OrderKey e1 s1 < PIp4FragOverlap7OrderKey e2 s2

end Autoprize
