namespace Autoprize

def PWalFuzzyCkpt9AppendN : Nat → Nat → Nat
  | 0, len => len
  | k + 1, len => PWalFuzzyCkpt9AppendN k (len + 1)

def Statement : Prop :=
  ∀ k len : Nat, PWalFuzzyCkpt9AppendN k len = len + k

end Autoprize
