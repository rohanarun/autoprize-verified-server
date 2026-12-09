namespace Autoprize

def PTls13EarlyExporter0Chunk (rem : Nat) : Nat := min rem 1024

def Statement : Prop :=
  ∀ rem : Nat, 0 < rem → 0 < PTls13EarlyExporter0Chunk rem ∧ PTls13EarlyExporter0Chunk rem ≤ 1024 ∧ PTls13EarlyExporter0Chunk rem ≤ rem

end Autoprize
