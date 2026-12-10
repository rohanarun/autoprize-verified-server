namespace Autoprize

def PM2RefineFwdSimStep0Abs (c : Nat × Nat) : Nat := c.1 + c.2
def PM2RefineFwdSimStep0ConcStep (c : Nat × Nat) : Nat × Nat := (c.1 + 1, c.2)
def PM2RefineFwdSimStep0SpecStep (s : Nat) : Nat := s + 1

def Statement : Prop :=
  ∀ c : Nat × Nat, PM2RefineFwdSimStep0Abs (PM2RefineFwdSimStep0ConcStep c) = PM2RefineFwdSimStep0SpecStep (PM2RefineFwdSimStep0Abs c)

end Autoprize
