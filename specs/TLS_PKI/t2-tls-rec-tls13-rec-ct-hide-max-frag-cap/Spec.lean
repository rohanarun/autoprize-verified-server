namespace Autoprize

def PTls13RecCtHide0Chunk (rem : Nat) : Nat := min rem 16384

def Statement : Prop :=
  ∀ rem : Nat, 0 < rem → 0 < PTls13RecCtHide0Chunk rem ∧ PTls13RecCtHide0Chunk rem ≤ 16384 ∧ PTls13RecCtHide0Chunk rem ≤ rem

end Autoprize
