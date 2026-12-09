namespace Autoprize

def PWalSegmentRot9AppendN : Nat → Nat → Nat
  | 0, len => len
  | k + 1, len => PWalSegmentRot9AppendN k (len + 1)

def Statement : Prop :=
  ∀ k len : Nat, PWalSegmentRot9AppendN k len = len + k

end Autoprize
