namespace Autoprize

def PTcpWscaleShift7OrderKey (epoch seq : Nat) : Nat := epoch * (15) + seq

def Statement : Prop :=
  ∀ e1 e2 s1 s2 : Nat, e1 < e2 → s1 ≤ 14 →
    PTcpWscaleShift7OrderKey e1 s1 < PTcpWscaleShift7OrderKey e2 s2

end Autoprize
