namespace Autoprize

def PWalCrc32cFrame9AppendN : Nat → Nat → Nat
  | 0, len => len
  | k + 1, len => PWalCrc32cFrame9AppendN k (len + 1)

def Statement : Prop :=
  ∀ k len : Nat, PWalCrc32cFrame9AppendN k len = len + k

end Autoprize
