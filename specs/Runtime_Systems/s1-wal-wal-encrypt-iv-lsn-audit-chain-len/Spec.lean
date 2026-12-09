namespace Autoprize

def PWalEncryptIvLsn9AppendN : Nat → Nat → Nat
  | 0, len => len
  | k + 1, len => PWalEncryptIvLsn9AppendN k (len + 1)

def Statement : Prop :=
  ∀ k len : Nat, PWalEncryptIvLsn9AppendN k len = len + k

end Autoprize
