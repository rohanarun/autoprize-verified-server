namespace Autoprize

def PTls13RecSeqno1Chunk (rem : Nat) : Nat := min rem 65536

def Statement : Prop :=
  ∀ rem : Nat, PTls13RecSeqno1Chunk rem + (rem - PTls13RecSeqno1Chunk rem) = rem

end Autoprize
