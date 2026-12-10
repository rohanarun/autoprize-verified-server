namespace Autoprize

def PM2RefineBwdSimSafety0Abs (c : Nat × Nat) : Nat := c.1 + c.2
def PM2RefineBwdSimSafety0ConcStep (c : Nat × Nat) : Nat × Nat := (c.1 + 1, c.2)
def PM2RefineBwdSimSafety0SpecStep (s : Nat) : Nat := s + 1

def Statement : Prop :=
  ∀ c : Nat × Nat, PM2RefineBwdSimSafety0Abs (PM2RefineBwdSimSafety0ConcStep c) = PM2RefineBwdSimSafety0SpecStep (PM2RefineBwdSimSafety0Abs c)

end Autoprize
