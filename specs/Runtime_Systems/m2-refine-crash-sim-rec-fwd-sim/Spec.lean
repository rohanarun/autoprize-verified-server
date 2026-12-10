namespace Autoprize

def PM2RefineCrashSimRec0Abs (c : Nat × Nat) : Nat := c.1 + c.2
def PM2RefineCrashSimRec0ConcStep (c : Nat × Nat) : Nat × Nat := (c.1 + 1, c.2)
def PM2RefineCrashSimRec0SpecStep (s : Nat) : Nat := s + 1

def Statement : Prop :=
  ∀ c : Nat × Nat, PM2RefineCrashSimRec0Abs (PM2RefineCrashSimRec0ConcStep c) = PM2RefineCrashSimRec0SpecStep (PM2RefineCrashSimRec0Abs c)

end Autoprize
