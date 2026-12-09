namespace Autoprize

def PNatPortAlloc7OrderKey (epoch seq : Nat) : Nat := epoch * (16385) + seq

def Statement : Prop :=
  ∀ e1 e2 s1 s2 : Nat, e1 < e2 → s1 ≤ 16384 →
    PNatPortAlloc7OrderKey e1 s1 < PNatPortAlloc7OrderKey e2 s2

end Autoprize
