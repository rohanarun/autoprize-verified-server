namespace Autoprize

def PShutdownDeadline9AppendN : Nat → Nat → Nat
  | 0, len => len
  | k + 1, len => PShutdownDeadline9AppendN k (len + 1)

def Statement : Prop :=
  ∀ k len : Nat, PShutdownDeadline9AppendN k len = len + k

end Autoprize
