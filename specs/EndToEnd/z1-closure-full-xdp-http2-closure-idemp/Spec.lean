namespace Autoprize

def PZ1ClosureFullXdpHttp26Once (done : Bool) (writes : Nat) : Bool × Nat :=
  if done then (true, writes) else (true, writes + 1)

def PZ1ClosureFullXdpHttp26Run : Nat → Bool × Nat → Bool × Nat
  | 0, st => st
  | k + 1, st => PZ1ClosureFullXdpHttp26Run k (PZ1ClosureFullXdpHttp26Once st.1 st.2)

def Statement : Prop :=
  ∀ k w : Nat, 0 < k → (PZ1ClosureFullXdpHttp26Run k (false, w)).2 = w + 1

end Autoprize
