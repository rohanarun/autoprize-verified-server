namespace Autoprize

def PM2RefineBisimEquiv0Abs (c : Nat × Nat) : Nat := c.1 + c.2
def PM2RefineBisimEquiv0ConcStep (c : Nat × Nat) : Nat × Nat := (c.1 + 1, c.2)
def PM2RefineBisimEquiv0SpecStep (s : Nat) : Nat := s + 1

def Statement : Prop :=
  ∀ c : Nat × Nat, PM2RefineBisimEquiv0Abs (PM2RefineBisimEquiv0ConcStep c) = PM2RefineBisimEquiv0SpecStep (PM2RefineBisimEquiv0Abs c)

end Autoprize
