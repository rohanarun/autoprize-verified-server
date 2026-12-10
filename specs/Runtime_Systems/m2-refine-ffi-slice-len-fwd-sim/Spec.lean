namespace Autoprize

def PM2RefineFfiSliceLen0Abs (c : Nat × Nat) : Nat := c.1 + c.2
def PM2RefineFfiSliceLen0ConcStep (c : Nat × Nat) : Nat × Nat := (c.1 + 1, c.2)
def PM2RefineFfiSliceLen0SpecStep (s : Nat) : Nat := s + 1

def Statement : Prop :=
  ∀ c : Nat × Nat, PM2RefineFfiSliceLen0Abs (PM2RefineFfiSliceLen0ConcStep c) = PM2RefineFfiSliceLen0SpecStep (PM2RefineFfiSliceLen0Abs c)

end Autoprize
