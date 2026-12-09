namespace Autoprize

def PTls13KeyupdateReq0Chunk (rem : Nat) : Nat := min rem 1024

def Statement : Prop :=
  ∀ rem : Nat, 0 < rem → 0 < PTls13KeyupdateReq0Chunk rem ∧ PTls13KeyupdateReq0Chunk rem ≤ 1024 ∧ PTls13KeyupdateReq0Chunk rem ≤ rem

end Autoprize
