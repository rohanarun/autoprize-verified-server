namespace Autoprize

def PTls13AlertFlood1Chunk (rem : Nat) : Nat := min rem 64

def Statement : Prop :=
  ∀ rem : Nat, PTls13AlertFlood1Chunk rem + (rem - PTls13AlertFlood1Chunk rem) = rem

end Autoprize
