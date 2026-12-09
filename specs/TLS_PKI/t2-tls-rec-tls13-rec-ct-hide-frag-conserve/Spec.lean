namespace Autoprize

def PTls13RecCtHide1Chunk (rem : Nat) : Nat := min rem 16384

def Statement : Prop :=
  ∀ rem : Nat, PTls13RecCtHide1Chunk rem + (rem - PTls13RecCtHide1Chunk rem) = rem

end Autoprize
