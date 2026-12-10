namespace Autoprize

def PZ1ClosureFullRaftFence3AckOk (lsn flushed acks quorum : Nat) : Bool :=
  decide (lsn ≤ flushed ∧ quorum ≤ acks)

def Statement : Prop :=
  ∀ l f a q : Nat, PZ1ClosureFullRaftFence3AckOk l f a q = true → l ≤ f ∧ q ≤ a

end Autoprize
