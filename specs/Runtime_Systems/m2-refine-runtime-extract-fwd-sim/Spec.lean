namespace Autoprize

def PM2RefineRuntimeExtract0Abs (c : Nat × Nat) : Nat := c.1 + c.2
def PM2RefineRuntimeExtract0ConcStep (c : Nat × Nat) : Nat × Nat := (c.1 + 1, c.2)
def PM2RefineRuntimeExtract0SpecStep (s : Nat) : Nat := s + 1

def Statement : Prop :=
  ∀ c : Nat × Nat, PM2RefineRuntimeExtract0Abs (PM2RefineRuntimeExtract0ConcStep c) = PM2RefineRuntimeExtract0SpecStep (PM2RefineRuntimeExtract0Abs c)

end Autoprize
