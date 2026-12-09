namespace Autoprize

def PCidrLpmDeterm1Advance (highest seq : Nat) : Nat := max highest seq

def Statement : Prop :=
  ∀ h s1 s2 : Nat,
    h ≤ PCidrLpmDeterm1Advance (PCidrLpmDeterm1Advance h s1) s2 ∧
    s1 ≤ PCidrLpmDeterm1Advance (PCidrLpmDeterm1Advance h s1) s2 ∧
    s2 ≤ PCidrLpmDeterm1Advance (PCidrLpmDeterm1Advance h s1) s2

end Autoprize
