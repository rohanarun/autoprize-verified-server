namespace Autoprize

def PIp4TtlDec7OrderKey (epoch seq : Nat) : Nat := epoch * (256) + seq

def Statement : Prop :=
  ∀ e1 e2 s1 s2 : Nat, e1 < e2 → s1 ≤ 255 →
    PIp4TtlDec7OrderKey e1 s1 < PIp4TtlDec7OrderKey e2 s2

end Autoprize
