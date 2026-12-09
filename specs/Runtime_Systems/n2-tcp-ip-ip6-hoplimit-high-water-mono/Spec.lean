namespace Autoprize

def PIp6Hoplimit1Advance (highest seq : Nat) : Nat := max highest seq

def Statement : Prop :=
  ∀ h s1 s2 : Nat,
    h ≤ PIp6Hoplimit1Advance (PIp6Hoplimit1Advance h s1) s2 ∧
    s1 ≤ PIp6Hoplimit1Advance (PIp6Hoplimit1Advance h s1) s2 ∧
    s2 ≤ PIp6Hoplimit1Advance (PIp6Hoplimit1Advance h s1) s2

end Autoprize
