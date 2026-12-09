namespace Autoprize

def PSpanDagAcyclic8Finish (startTs endTs : Nat) : Nat := max startTs endTs

def Statement : Prop :=
  ∀ s e : Nat, s ≤ PSpanDagAcyclic8Finish s e ∧ PSpanDagAcyclic8Finish s e - s + s = PSpanDagAcyclic8Finish s e

end Autoprize
