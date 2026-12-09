namespace Autoprize

def PEbpfProfSample4Align (sz : Nat) : Nat := ((sz + 10 - 1) / 10) * 10

def Statement : Prop :=
  ∀ sz : Nat, sz ≤ PEbpfProfSample4Align sz ∧ PEbpfProfSample4Align sz % 10 = 0

end Autoprize
