namespace Autoprize

def PWalAriesUndo9AppendN : Nat → Nat → Nat
  | 0, len => len
  | k + 1, len => PWalAriesUndo9AppendN k (len + 1)

def Statement : Prop :=
  ∀ k len : Nat, PWalAriesUndo9AppendN k len = len + k

end Autoprize
