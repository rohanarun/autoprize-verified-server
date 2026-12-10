namespace Autoprize

def PM2RefineWasmMemBounds0Abs (c : Nat × Nat) : Nat := c.1 + c.2
def PM2RefineWasmMemBounds0ConcStep (c : Nat × Nat) : Nat × Nat := (c.1 + 1, c.2)
def PM2RefineWasmMemBounds0SpecStep (s : Nat) : Nat := s + 1

def Statement : Prop :=
  ∀ c : Nat × Nat, PM2RefineWasmMemBounds0Abs (PM2RefineWasmMemBounds0ConcStep c) = PM2RefineWasmMemBounds0SpecStep (PM2RefineWasmMemBounds0Abs c)

end Autoprize
