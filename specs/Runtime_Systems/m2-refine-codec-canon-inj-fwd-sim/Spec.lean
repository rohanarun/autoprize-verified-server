namespace Autoprize

def PM2RefineCodecCanonInj0Abs (c : Nat × Nat) : Nat := c.1 + c.2
def PM2RefineCodecCanonInj0ConcStep (c : Nat × Nat) : Nat × Nat := (c.1 + 1, c.2)
def PM2RefineCodecCanonInj0SpecStep (s : Nat) : Nat := s + 1

def Statement : Prop :=
  ∀ c : Nat × Nat, PM2RefineCodecCanonInj0Abs (PM2RefineCodecCanonInj0ConcStep c) = PM2RefineCodecCanonInj0SpecStep (PM2RefineCodecCanonInj0Abs c)

end Autoprize
