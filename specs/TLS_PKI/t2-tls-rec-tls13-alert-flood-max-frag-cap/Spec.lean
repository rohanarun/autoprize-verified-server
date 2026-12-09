namespace Autoprize

def PTls13AlertFlood0Chunk (rem : Nat) : Nat := min rem 64

def Statement : Prop :=
  ∀ rem : Nat, 0 < rem → 0 < PTls13AlertFlood0Chunk rem ∧ PTls13AlertFlood0Chunk rem ≤ 64 ∧ PTls13AlertFlood0Chunk rem ≤ rem

end Autoprize
