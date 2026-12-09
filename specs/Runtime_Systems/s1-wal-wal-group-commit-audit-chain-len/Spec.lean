namespace Autoprize

def PWalGroupCommit9AppendN : Nat → Nat → Nat
  | 0, len => len
  | k + 1, len => PWalGroupCommit9AppendN k (len + 1)

def Statement : Prop :=
  ∀ k len : Nat, PWalGroupCommit9AppendN k len = len + k

end Autoprize
