namespace Autoprize

def PConfigGenMono9AppendN : Nat → Nat → Nat
  | 0, len => len
  | k + 1, len => PConfigGenMono9AppendN k (len + 1)

def Statement : Prop :=
  ∀ k len : Nat, PConfigGenMono9AppendN k len = len + k

end Autoprize
