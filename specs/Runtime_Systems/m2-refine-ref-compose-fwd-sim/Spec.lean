namespace Autoprize

def PM2RefineRefCompose0Abs (c : Nat × Nat) : Nat := c.1 + c.2
def PM2RefineRefCompose0ConcStep (c : Nat × Nat) : Nat × Nat := (c.1 + 1, c.2)
def PM2RefineRefCompose0SpecStep (s : Nat) : Nat := s + 1

def Statement : Prop :=
  ∀ c : Nat × Nat, PM2RefineRefCompose0Abs (PM2RefineRefCompose0ConcStep c) = PM2RefineRefCompose0SpecStep (PM2RefineRefCompose0Abs c)

end Autoprize
