namespace Autoprize

def PWalSubtxSavepoint9AppendN : Nat → Nat → Nat
  | 0, len => len
  | k + 1, len => PWalSubtxSavepoint9AppendN k (len + 1)

def Statement : Prop :=
  ∀ k len : Nat, PWalSubtxSavepoint9AppendN k len = len + k

end Autoprize
