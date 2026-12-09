namespace Autoprize

def PPromLabelCard9AppendN : Nat → Nat → Nat
  | 0, len => len
  | k + 1, len => PPromLabelCard9AppendN k (len + 1)

def Statement : Prop :=
  ∀ k len : Nat, PPromLabelCard9AppendN k len = len + k

end Autoprize
