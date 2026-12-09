namespace Autoprize

def PTcpPawsTs7OrderKey (epoch seq : Nat) : Nat := epoch * (1025) + seq

def Statement : Prop :=
  ∀ e1 e2 s1 s2 : Nat, e1 < e2 → s1 ≤ 1024 →
    PTcpPawsTs7OrderKey e1 s1 < PTcpPawsTs7OrderKey e2 s2

end Autoprize
