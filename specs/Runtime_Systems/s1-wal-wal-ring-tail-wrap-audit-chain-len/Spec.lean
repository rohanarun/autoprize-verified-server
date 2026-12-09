namespace Autoprize

def PWalRingTailWrap9AppendN : Nat → Nat → Nat
  | 0, len => len
  | k + 1, len => PWalRingTailWrap9AppendN k (len + 1)

def Statement : Prop :=
  ∀ k len : Nat, PWalRingTailWrap9AppendN k len = len + k

end Autoprize
