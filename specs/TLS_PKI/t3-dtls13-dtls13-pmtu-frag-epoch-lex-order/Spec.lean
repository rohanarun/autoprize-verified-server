namespace Autoprize

def PDtls13PmtuFrag7OrderKey (epoch seq : Nat) : Nat := epoch * (1201) + seq

def Statement : Prop :=
  ∀ e1 e2 s1 s2 : Nat, e1 < e2 → s1 ≤ 1200 →
    PDtls13PmtuFrag7OrderKey e1 s1 < PDtls13PmtuFrag7OrderKey e2 s2

end Autoprize
