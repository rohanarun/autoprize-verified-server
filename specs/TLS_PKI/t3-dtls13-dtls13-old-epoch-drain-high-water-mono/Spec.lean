namespace Autoprize

def PDtls13OldEpochDrain1Advance (highest seq : Nat) : Nat := max highest seq

def Statement : Prop :=
  ∀ h s1 s2 : Nat,
    h ≤ PDtls13OldEpochDrain1Advance (PDtls13OldEpochDrain1Advance h s1) s2 ∧
    s1 ≤ PDtls13OldEpochDrain1Advance (PDtls13OldEpochDrain1Advance h s1) s2 ∧
    s2 ≤ PDtls13OldEpochDrain1Advance (PDtls13OldEpochDrain1Advance h s1) s2

end Autoprize
