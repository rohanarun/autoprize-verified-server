namespace Autoprize

def PTls13RecLimitExt0Chunk (rem : Nat) : Nat := min rem 4096

def Statement : Prop :=
  ∀ rem : Nat, 0 < rem → 0 < PTls13RecLimitExt0Chunk rem ∧ PTls13RecLimitExt0Chunk rem ≤ 4096 ∧ PTls13RecLimitExt0Chunk rem ≤ rem

end Autoprize
