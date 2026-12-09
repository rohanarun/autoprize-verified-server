namespace Autoprize

def PWalBeforeData9AppendN : Nat → Nat → Nat
  | 0, len => len
  | k + 1, len => PWalBeforeData9AppendN k (len + 1)

def Statement : Prop :=
  ∀ k len : Nat, PWalBeforeData9AppendN k len = len + k

end Autoprize
