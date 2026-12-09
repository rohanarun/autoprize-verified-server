namespace Autoprize

def PTls13EmptyAppRec0Chunk (rem : Nat) : Nat := min rem 1024

def Statement : Prop :=
  ∀ rem : Nat, 0 < rem → 0 < PTls13EmptyAppRec0Chunk rem ∧ PTls13EmptyAppRec0Chunk rem ≤ 1024 ∧ PTls13EmptyAppRec0Chunk rem ≤ rem

end Autoprize
