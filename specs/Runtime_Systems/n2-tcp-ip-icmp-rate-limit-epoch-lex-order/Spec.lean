namespace Autoprize

def PIcmpRateLimit7OrderKey (epoch seq : Nat) : Nat := epoch * (101) + seq

def Statement : Prop :=
  ∀ e1 e2 s1 s2 : Nat, e1 < e2 → s1 ≤ 100 →
    PIcmpRateLimit7OrderKey e1 s1 < PIcmpRateLimit7OrderKey e2 s2

end Autoprize
