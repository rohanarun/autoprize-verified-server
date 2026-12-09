namespace Autoprize

def PW3cTraceparent9AppendN : Nat → Nat → Nat
  | 0, len => len
  | k + 1, len => PW3cTraceparent9AppendN k (len + 1)

def Statement : Prop :=
  ∀ k len : Nat, PW3cTraceparent9AppendN k len = len + k

end Autoprize
