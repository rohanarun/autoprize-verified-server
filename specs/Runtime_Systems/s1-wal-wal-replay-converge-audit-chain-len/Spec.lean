namespace Autoprize

def PWalReplayConverge9AppendN : Nat → Nat → Nat
  | 0, len => len
  | k + 1, len => PWalReplayConverge9AppendN k (len + 1)

def Statement : Prop :=
  ∀ k len : Nat, PWalReplayConverge9AppendN k len = len + k

end Autoprize
