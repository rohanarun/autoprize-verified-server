namespace Autoprize

def PTls13KeyupdateReq1Chunk (rem : Nat) : Nat := min rem 1024

def Statement : Prop :=
  ∀ rem : Nat, PTls13KeyupdateReq1Chunk rem + (rem - PTls13KeyupdateReq1Chunk rem) = rem

end Autoprize
