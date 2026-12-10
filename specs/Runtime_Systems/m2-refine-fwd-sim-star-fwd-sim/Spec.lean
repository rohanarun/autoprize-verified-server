namespace Autoprize

def PM2RefineFwdSimStar0Abs (c : Nat × Nat) : Nat := c.1 + c.2
def PM2RefineFwdSimStar0ConcStep (c : Nat × Nat) : Nat × Nat := (c.1 + 1, c.2)
def PM2RefineFwdSimStar0SpecStep (s : Nat) : Nat := s + 1

def Statement : Prop :=
  ∀ c : Nat × Nat, PM2RefineFwdSimStar0Abs (PM2RefineFwdSimStar0ConcStep c) = PM2RefineFwdSimStar0SpecStep (PM2RefineFwdSimStar0Abs c)

end Autoprize
