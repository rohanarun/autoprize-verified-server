namespace Autoprize

def PTls13RecPad1Chunk (rem : Nat) : Nat := min rem 16384

def Statement : Prop :=
  ∀ rem : Nat, PTls13RecPad1Chunk rem + (rem - PTls13RecPad1Chunk rem) = rem

end Autoprize
