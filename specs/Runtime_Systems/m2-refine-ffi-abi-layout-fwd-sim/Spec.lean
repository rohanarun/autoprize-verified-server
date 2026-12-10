namespace Autoprize

def PM2RefineFfiAbiLayout0Abs (c : Nat × Nat) : Nat := c.1 + c.2
def PM2RefineFfiAbiLayout0ConcStep (c : Nat × Nat) : Nat × Nat := (c.1 + 1, c.2)
def PM2RefineFfiAbiLayout0SpecStep (s : Nat) : Nat := s + 1

def Statement : Prop :=
  ∀ c : Nat × Nat, PM2RefineFfiAbiLayout0Abs (PM2RefineFfiAbiLayout0ConcStep c) = PM2RefineFfiAbiLayout0SpecStep (PM2RefineFfiAbiLayout0Abs c)

end Autoprize
