namespace Autoprize

def PZ1ClosureFullServerAll6Once (done : Bool) (writes : Nat) : Bool × Nat :=
  if done then (true, writes) else (true, writes + 1)

def PZ1ClosureFullServerAll6Run : Nat → Bool × Nat → Bool × Nat
  | 0, st => st
  | k + 1, st => PZ1ClosureFullServerAll6Run k (PZ1ClosureFullServerAll6Once st.1 st.2)

def Statement : Prop :=
  ∀ k w : Nat, 0 < k → (PZ1ClosureFullServerAll6Run k (false, w)).2 = w + 1

end Autoprize
