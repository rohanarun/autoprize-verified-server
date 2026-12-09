namespace Autoprize

def PDtls13Replay641Advance (highest seq : Nat) : Nat := max highest seq

def Statement : Prop :=
  ∀ h s1 s2 : Nat,
    h ≤ PDtls13Replay641Advance (PDtls13Replay641Advance h s1) s2 ∧
    s1 ≤ PDtls13Replay641Advance (PDtls13Replay641Advance h s1) s2 ∧
    s2 ≤ PDtls13Replay641Advance (PDtls13Replay641Advance h s1) s2

end Autoprize
