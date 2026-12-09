namespace Autoprize

def PTls13EofCloseNotify1Chunk (rem : Nat) : Nat := min rem 1024

def Statement : Prop :=
  ∀ rem : Nat, PTls13EofCloseNotify1Chunk rem + (rem - PTls13EofCloseNotify1Chunk rem) = rem

end Autoprize
