namespace Autoprize

def PWalAriesRedo9AppendN : Nat → Nat → Nat
  | 0, len => len
  | k + 1, len => PWalAriesRedo9AppendN k (len + 1)

def Statement : Prop :=
  ∀ k len : Nat, PWalAriesRedo9AppendN k len = len + k

end Autoprize
