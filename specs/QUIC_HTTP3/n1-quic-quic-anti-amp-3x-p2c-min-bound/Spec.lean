namespace Autoprize

def PQuicAntiAmp3x7Pick (load1 load2 : Nat) : Nat := min load1 load2

def Statement : Prop :=
  ∀ l1 l2 : Nat, PQuicAntiAmp3x7Pick l1 l2 ≤ l1 ∧ PQuicAntiAmp3x7Pick l1 l2 ≤ l2 ∧
    (PQuicAntiAmp3x7Pick l1 l2 = l1 ∨ PQuicAntiAmp3x7Pick l1 l2 = l2)

end Autoprize
