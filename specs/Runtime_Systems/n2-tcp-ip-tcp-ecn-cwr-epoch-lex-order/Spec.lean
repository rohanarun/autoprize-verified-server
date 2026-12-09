namespace Autoprize

def PTcpEcnCwr7OrderKey (epoch seq : Nat) : Nat := epoch * (33) + seq

def Statement : Prop :=
  ∀ e1 e2 s1 s2 : Nat, e1 < e2 → s1 ≤ 32 →
    PTcpEcnCwr7OrderKey e1 s1 < PTcpEcnCwr7OrderKey e2 s2

end Autoprize
