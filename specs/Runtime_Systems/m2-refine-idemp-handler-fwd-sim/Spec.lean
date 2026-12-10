namespace Autoprize

def PM2RefineIdempHandler0Abs (c : Nat × Nat) : Nat := c.1 + c.2
def PM2RefineIdempHandler0ConcStep (c : Nat × Nat) : Nat × Nat := (c.1 + 1, c.2)
def PM2RefineIdempHandler0SpecStep (s : Nat) : Nat := s + 1

def Statement : Prop :=
  ∀ c : Nat × Nat, PM2RefineIdempHandler0Abs (PM2RefineIdempHandler0ConcStep c) = PM2RefineIdempHandler0SpecStep (PM2RefineIdempHandler0Abs c)

end Autoprize
