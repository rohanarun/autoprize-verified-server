namespace Autoprize

def PSpanDagAcyclic9AppendN : Nat → Nat → Nat
  | 0, len => len
  | k + 1, len => PSpanDagAcyclic9AppendN k (len + 1)

def Statement : Prop :=
  ∀ k len : Nat, PSpanDagAcyclic9AppendN k len = len + k

end Autoprize
