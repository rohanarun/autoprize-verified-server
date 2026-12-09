namespace Autoprize

def PDtls13RtoBackoff7OrderKey (epoch seq : Nat) : Nat := epoch * (61) + seq

def Statement : Prop :=
  ∀ e1 e2 s1 s2 : Nat, e1 < e2 → s1 ≤ 60 →
    PDtls13RtoBackoff7OrderKey e1 s1 < PDtls13RtoBackoff7OrderKey e2 s2

end Autoprize
