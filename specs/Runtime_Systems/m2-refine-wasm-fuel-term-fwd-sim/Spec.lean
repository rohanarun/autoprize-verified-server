namespace Autoprize

def PM2RefineWasmFuelTerm0Abs (c : Nat × Nat) : Nat := c.1 + c.2
def PM2RefineWasmFuelTerm0ConcStep (c : Nat × Nat) : Nat × Nat := (c.1 + 1, c.2)
def PM2RefineWasmFuelTerm0SpecStep (s : Nat) : Nat := s + 1

def Statement : Prop :=
  ∀ c : Nat × Nat, PM2RefineWasmFuelTerm0Abs (PM2RefineWasmFuelTerm0ConcStep c) = PM2RefineWasmFuelTerm0SpecStep (PM2RefineWasmFuelTerm0Abs c)

end Autoprize
