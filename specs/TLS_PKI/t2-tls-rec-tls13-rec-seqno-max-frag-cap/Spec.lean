namespace Autoprize

def PTls13RecSeqno0Chunk (rem : Nat) : Nat := min rem 65536

def Statement : Prop :=
  ∀ rem : Nat, 0 < rem → 0 < PTls13RecSeqno0Chunk rem ∧ PTls13RecSeqno0Chunk rem ≤ 65536 ∧ PTls13RecSeqno0Chunk rem ≤ rem

end Autoprize
