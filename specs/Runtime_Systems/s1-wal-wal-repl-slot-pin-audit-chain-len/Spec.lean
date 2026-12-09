namespace Autoprize

def PWalReplSlotPin9AppendN : Nat → Nat → Nat
  | 0, len => len
  | k + 1, len => PWalReplSlotPin9AppendN k (len + 1)

def Statement : Prop :=
  ∀ k len : Nat, PWalReplSlotPin9AppendN k len = len + k

end Autoprize
