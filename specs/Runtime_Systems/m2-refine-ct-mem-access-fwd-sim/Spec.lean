namespace Autoprize

def PM2RefineCtMemAccess0Abs (c : Nat × Nat) : Nat := c.1 + c.2
def PM2RefineCtMemAccess0ConcStep (c : Nat × Nat) : Nat × Nat := (c.1 + 1, c.2)
def PM2RefineCtMemAccess0SpecStep (s : Nat) : Nat := s + 1

def Statement : Prop :=
  ∀ c : Nat × Nat, PM2RefineCtMemAccess0Abs (PM2RefineCtMemAccess0ConcStep c) = PM2RefineCtMemAccess0SpecStep (PM2RefineCtMemAccess0Abs c)

end Autoprize
