namespace Autoprize

def PM2RefineDetermExec0Abs (c : Nat × Nat) : Nat := c.1 + c.2
def PM2RefineDetermExec0ConcStep (c : Nat × Nat) : Nat × Nat := (c.1 + 1, c.2)
def PM2RefineDetermExec0SpecStep (s : Nat) : Nat := s + 1

def Statement : Prop :=
  ∀ c : Nat × Nat, PM2RefineDetermExec0Abs (PM2RefineDetermExec0ConcStep c) = PM2RefineDetermExec0SpecStep (PM2RefineDetermExec0Abs c)

end Autoprize
