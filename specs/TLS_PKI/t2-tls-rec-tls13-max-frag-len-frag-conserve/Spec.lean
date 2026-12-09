namespace Autoprize

def PTls13MaxFragLen1Chunk (rem : Nat) : Nat := min rem 2048

def Statement : Prop :=
  ∀ rem : Nat, PTls13MaxFragLen1Chunk rem + (rem - PTls13MaxFragLen1Chunk rem) = rem

end Autoprize
