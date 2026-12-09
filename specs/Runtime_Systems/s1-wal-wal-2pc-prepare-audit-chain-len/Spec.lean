namespace Autoprize

def PWal2pcPrepare9AppendN : Nat → Nat → Nat
  | 0, len => len
  | k + 1, len => PWal2pcPrepare9AppendN k (len + 1)

def Statement : Prop :=
  ∀ k len : Nat, PWal2pcPrepare9AppendN k len = len + k

end Autoprize
