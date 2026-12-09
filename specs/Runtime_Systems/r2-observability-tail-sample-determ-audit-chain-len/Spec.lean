namespace Autoprize

def PTailSampleDeterm9AppendN : Nat → Nat → Nat
  | 0, len => len
  | k + 1, len => PTailSampleDeterm9AppendN k (len + 1)

def Statement : Prop :=
  ∀ k len : Nat, PTailSampleDeterm9AppendN k len = len + k

end Autoprize
