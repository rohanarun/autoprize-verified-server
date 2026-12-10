namespace Autoprize

def PM2RefineVerifCompPass0Abs (c : Nat × Nat) : Nat := c.1 + c.2
def PM2RefineVerifCompPass0ConcStep (c : Nat × Nat) : Nat × Nat := (c.1 + 1, c.2)
def PM2RefineVerifCompPass0SpecStep (s : Nat) : Nat := s + 1

def Statement : Prop :=
  ∀ c : Nat × Nat, PM2RefineVerifCompPass0Abs (PM2RefineVerifCompPass0ConcStep c) = PM2RefineVerifCompPass0SpecStep (PM2RefineVerifCompPass0Abs c)

end Autoprize
