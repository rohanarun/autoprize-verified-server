namespace Autoprize

def PZ1ClosureFullRaftFence6Once (done : Bool) (writes : Nat) : Bool × Nat :=
  if done then (true, writes) else (true, writes + 1)

def PZ1ClosureFullRaftFence6Run : Nat → Bool × Nat → Bool × Nat
  | 0, st => st
  | k + 1, st => PZ1ClosureFullRaftFence6Run k (PZ1ClosureFullRaftFence6Once st.1 st.2)

def Statement : Prop :=
  ∀ k w : Nat, 0 < k → (PZ1ClosureFullRaftFence6Run k (false, w)).2 = w + 1

end Autoprize
