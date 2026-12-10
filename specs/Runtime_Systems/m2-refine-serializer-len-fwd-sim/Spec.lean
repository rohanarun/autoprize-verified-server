namespace Autoprize

def PM2RefineSerializerLen0Abs (c : Nat × Nat) : Nat := c.1 + c.2
def PM2RefineSerializerLen0ConcStep (c : Nat × Nat) : Nat × Nat := (c.1 + 1, c.2)
def PM2RefineSerializerLen0SpecStep (s : Nat) : Nat := s + 1

def Statement : Prop :=
  ∀ c : Nat × Nat, PM2RefineSerializerLen0Abs (PM2RefineSerializerLen0ConcStep c) = PM2RefineSerializerLen0SpecStep (PM2RefineSerializerLen0Abs c)

end Autoprize
