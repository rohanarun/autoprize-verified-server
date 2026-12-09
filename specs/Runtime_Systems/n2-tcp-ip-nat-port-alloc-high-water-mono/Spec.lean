namespace Autoprize

def PNatPortAlloc1Advance (highest seq : Nat) : Nat := max highest seq

def Statement : Prop :=
  ∀ h s1 s2 : Nat,
    h ≤ PNatPortAlloc1Advance (PNatPortAlloc1Advance h s1) s2 ∧
    s1 ≤ PNatPortAlloc1Advance (PNatPortAlloc1Advance h s1) s2 ∧
    s2 ≤ PNatPortAlloc1Advance (PNatPortAlloc1Advance h s1) s2

end Autoprize
