namespace Autoprize

def PTls13RecFrag0Chunk (rem : Nat) : Nat := min rem 16384

def Statement : Prop :=
  ∀ rem : Nat, 0 < rem → 0 < PTls13RecFrag0Chunk rem ∧ PTls13RecFrag0Chunk rem ≤ 16384 ∧ PTls13RecFrag0Chunk rem ≤ rem

end Autoprize
