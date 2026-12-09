namespace Autoprize

def PTcpTfoCookie7OrderKey (epoch seq : Nat) : Nat := epoch * (65) + seq

def Statement : Prop :=
  ∀ e1 e2 s1 s2 : Nat, e1 < e2 → s1 ≤ 64 →
    PTcpTfoCookie7OrderKey e1 s1 < PTcpTfoCookie7OrderKey e2 s2

end Autoprize
