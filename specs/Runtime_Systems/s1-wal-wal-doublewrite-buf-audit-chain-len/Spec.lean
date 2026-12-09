namespace Autoprize

def PWalDoublewriteBuf9AppendN : Nat → Nat → Nat
  | 0, len => len
  | k + 1, len => PWalDoublewriteBuf9AppendN k (len + 1)

def Statement : Prop :=
  ∀ k len : Nat, PWalDoublewriteBuf9AppendN k len = len + k

end Autoprize
