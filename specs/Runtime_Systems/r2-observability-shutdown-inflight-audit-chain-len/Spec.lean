namespace Autoprize

def PShutdownInflight9AppendN : Nat → Nat → Nat
  | 0, len => len
  | k + 1, len => PShutdownInflight9AppendN k (len + 1)

def Statement : Prop :=
  ∀ k len : Nat, PShutdownInflight9AppendN k len = len + k

end Autoprize
