namespace Autoprize

def PHdrHistMono9AppendN : Nat → Nat → Nat
  | 0, len => len
  | k + 1, len => PHdrHistMono9AppendN k (len + 1)

def Statement : Prop :=
  ∀ k len : Nat, PHdrHistMono9AppendN k len = len + k

end Autoprize
