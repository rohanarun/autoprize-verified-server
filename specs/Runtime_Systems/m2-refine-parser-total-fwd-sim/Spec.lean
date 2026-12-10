namespace Autoprize

def PM2RefineParserTotal0Abs (c : Nat × Nat) : Nat := c.1 + c.2
def PM2RefineParserTotal0ConcStep (c : Nat × Nat) : Nat × Nat := (c.1 + 1, c.2)
def PM2RefineParserTotal0SpecStep (s : Nat) : Nat := s + 1

def Statement : Prop :=
  ∀ c : Nat × Nat, PM2RefineParserTotal0Abs (PM2RefineParserTotal0ConcStep c) = PM2RefineParserTotal0SpecStep (PM2RefineParserTotal0Abs c)

end Autoprize
