namespace Autoprize

def PTls13KeyupdateNreq1Chunk (rem : Nat) : Nat := min rem 1024

def Statement : Prop :=
  ∀ rem : Nat, PTls13KeyupdateNreq1Chunk rem + (rem - PTls13KeyupdateNreq1Chunk rem) = rem

end Autoprize
