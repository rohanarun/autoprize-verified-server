namespace Autoprize

def PSpanTimestampOrd9AppendN : Nat → Nat → Nat
  | 0, len => len
  | k + 1, len => PSpanTimestampOrd9AppendN k (len + 1)

def Statement : Prop :=
  ∀ k len : Nat, PSpanTimestampOrd9AppendN k len = len + k

end Autoprize
