namespace Autoprize

def PTls13RecPad0Chunk (rem : Nat) : Nat := min rem 16384

def Statement : Prop :=
  ∀ rem : Nat, 0 < rem → 0 < PTls13RecPad0Chunk rem ∧ PTls13RecPad0Chunk rem ≤ 16384 ∧ PTls13RecPad0Chunk rem ≤ rem

end Autoprize
