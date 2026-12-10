namespace Autoprize

def PM2RefineCtNoninterf0Abs (c : Nat × Nat) : Nat := c.1 + c.2
def PM2RefineCtNoninterf0ConcStep (c : Nat × Nat) : Nat × Nat := (c.1 + 1, c.2)
def PM2RefineCtNoninterf0SpecStep (s : Nat) : Nat := s + 1

def Statement : Prop :=
  ∀ c : Nat × Nat, PM2RefineCtNoninterf0Abs (PM2RefineCtNoninterf0ConcStep c) = PM2RefineCtNoninterf0SpecStep (PM2RefineCtNoninterf0Abs c)

end Autoprize
