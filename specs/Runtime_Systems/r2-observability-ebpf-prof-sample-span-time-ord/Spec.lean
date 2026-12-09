namespace Autoprize

def PEbpfProfSample8Finish (startTs endTs : Nat) : Nat := max startTs endTs

def Statement : Prop :=
  ∀ s e : Nat, s ≤ PEbpfProfSample8Finish s e ∧ PEbpfProfSample8Finish s e - s + s = PEbpfProfSample8Finish s e

end Autoprize
