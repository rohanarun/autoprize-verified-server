namespace Autoprize

def PTls13EarlyExporter1Chunk (rem : Nat) : Nat := min rem 1024

def Statement : Prop :=
  ∀ rem : Nat, PTls13EarlyExporter1Chunk rem + (rem - PTls13EarlyExporter1Chunk rem) = rem

end Autoprize
