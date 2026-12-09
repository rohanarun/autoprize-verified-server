namespace Autoprize

def PWalTruncateSafe9AppendN : Nat → Nat → Nat
  | 0, len => len
  | k + 1, len => PWalTruncateSafe9AppendN k (len + 1)

def Statement : Prop :=
  ∀ k len : Nat, PWalTruncateSafe9AppendN k len = len + k

end Autoprize
