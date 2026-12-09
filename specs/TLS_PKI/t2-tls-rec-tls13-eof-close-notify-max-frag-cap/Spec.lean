namespace Autoprize

def PTls13EofCloseNotify0Chunk (rem : Nat) : Nat := min rem 1024

def Statement : Prop :=
  ∀ rem : Nat, 0 < rem → 0 < PTls13EofCloseNotify0Chunk rem ∧ PTls13EofCloseNotify0Chunk rem ≤ 1024 ∧ PTls13EofCloseNotify0Chunk rem ≤ rem

end Autoprize
