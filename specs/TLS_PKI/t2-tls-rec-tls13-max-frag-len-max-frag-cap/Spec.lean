namespace Autoprize

def PTls13MaxFragLen0Chunk (rem : Nat) : Nat := min rem 2048

def Statement : Prop :=
  ∀ rem : Nat, 0 < rem → 0 < PTls13MaxFragLen0Chunk rem ∧ PTls13MaxFragLen0Chunk rem ≤ 2048 ∧ PTls13MaxFragLen0Chunk rem ≤ rem

end Autoprize
