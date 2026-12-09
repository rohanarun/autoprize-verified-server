namespace Autoprize

def PTcp3wayHs1Advance (highest seq : Nat) : Nat := max highest seq

def Statement : Prop :=
  ∀ h s1 s2 : Nat,
    h ≤ PTcp3wayHs1Advance (PTcp3wayHs1Advance h s1) s2 ∧
    s1 ≤ PTcp3wayHs1Advance (PTcp3wayHs1Advance h s1) s2 ∧
    s2 ≤ PTcp3wayHs1Advance (PTcp3wayHs1Advance h s1) s2

end Autoprize
