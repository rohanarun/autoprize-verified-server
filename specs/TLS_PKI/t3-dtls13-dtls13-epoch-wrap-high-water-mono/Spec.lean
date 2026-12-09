namespace Autoprize

def PDtls13EpochWrap1Advance (highest seq : Nat) : Nat := max highest seq

def Statement : Prop :=
  ∀ h s1 s2 : Nat,
    h ≤ PDtls13EpochWrap1Advance (PDtls13EpochWrap1Advance h s1) s2 ∧
    s1 ≤ PDtls13EpochWrap1Advance (PDtls13EpochWrap1Advance h s1) s2 ∧
    s2 ≤ PDtls13EpochWrap1Advance (PDtls13EpochWrap1Advance h s1) s2

end Autoprize
