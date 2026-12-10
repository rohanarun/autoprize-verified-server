namespace Autoprize

def PM2RefineCodecRoundtrip0Abs (c : Nat × Nat) : Nat := c.1 + c.2
def PM2RefineCodecRoundtrip0ConcStep (c : Nat × Nat) : Nat × Nat := (c.1 + 1, c.2)
def PM2RefineCodecRoundtrip0SpecStep (s : Nat) : Nat := s + 1

def Statement : Prop :=
  ∀ c : Nat × Nat, PM2RefineCodecRoundtrip0Abs (PM2RefineCodecRoundtrip0ConcStep c) = PM2RefineCodecRoundtrip0SpecStep (PM2RefineCodecRoundtrip0Abs c)

end Autoprize
