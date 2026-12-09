namespace Autoprize

def PIcmpRateLimit1Advance (highest seq : Nat) : Nat := max highest seq

def Statement : Prop :=
  ∀ h s1 s2 : Nat,
    h ≤ PIcmpRateLimit1Advance (PIcmpRateLimit1Advance h s1) s2 ∧
    s1 ≤ PIcmpRateLimit1Advance (PIcmpRateLimit1Advance h s1) s2 ∧
    s2 ≤ PIcmpRateLimit1Advance (PIcmpRateLimit1Advance h s1) s2

end Autoprize
