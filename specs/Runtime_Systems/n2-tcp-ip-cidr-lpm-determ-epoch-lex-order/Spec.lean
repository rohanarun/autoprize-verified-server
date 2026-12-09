namespace Autoprize

def PCidrLpmDeterm7OrderKey (epoch seq : Nat) : Nat := epoch * (33) + seq

def Statement : Prop :=
  ∀ e1 e2 s1 s2 : Nat, e1 < e2 → s1 ≤ 32 →
    PCidrLpmDeterm7OrderKey e1 s1 < PCidrLpmDeterm7OrderKey e2 s2

end Autoprize
