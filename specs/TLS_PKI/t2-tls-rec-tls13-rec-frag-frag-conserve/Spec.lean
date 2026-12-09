namespace Autoprize

def PTls13RecFrag1Chunk (rem : Nat) : Nat := min rem 16384

def Statement : Prop :=
  ∀ rem : Nat, PTls13RecFrag1Chunk rem + (rem - PTls13RecFrag1Chunk rem) = rem

end Autoprize
