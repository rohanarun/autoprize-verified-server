namespace Autoprize

def PTcpRstSeqInwin7OrderKey (epoch seq : Nat) : Nat := epoch * (65536) + seq

def Statement : Prop :=
  ∀ e1 e2 s1 s2 : Nat, e1 < e2 → s1 ≤ 65535 →
    PTcpRstSeqInwin7OrderKey e1 s1 < PTcpRstSeqInwin7OrderKey e2 s2

end Autoprize
