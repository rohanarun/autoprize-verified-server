namespace Autoprize

def PTcpMssClamp7OrderKey (epoch seq : Nat) : Nat := epoch * (1461) + seq

def Statement : Prop :=
  ∀ e1 e2 s1 s2 : Nat, e1 < e2 → s1 ≤ 1460 →
    PTcpMssClamp7OrderKey e1 s1 < PTcpMssClamp7OrderKey e2 s2

end Autoprize
