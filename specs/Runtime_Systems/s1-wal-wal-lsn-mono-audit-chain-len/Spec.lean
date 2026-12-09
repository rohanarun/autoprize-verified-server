namespace Autoprize

def PWalLsnMono9AppendN : Nat → Nat → Nat
  | 0, len => len
  | k + 1, len => PWalLsnMono9AppendN k (len + 1)

def Statement : Prop :=
  ∀ k len : Nat, PWalLsnMono9AppendN k len = len + k

end Autoprize
