namespace Autoprize

def PWalNvmeAtomic9AppendN : Nat → Nat → Nat
  | 0, len => len
  | k + 1, len => PWalNvmeAtomic9AppendN k (len + 1)

def Statement : Prop :=
  ∀ k len : Nat, PWalNvmeAtomic9AppendN k len = len + k

end Autoprize
