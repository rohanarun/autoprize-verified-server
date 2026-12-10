namespace Autoprize

def PM2RefineCtNoninterf1Abs (c : Nat × Nat) : Nat := c.1 + c.2
def PM2RefineCtNoninterf1ConcN : Nat → Nat × Nat → Nat × Nat
  | 0, c => c
  | n + 1, c => PM2RefineCtNoninterf1ConcN n (c.1 + 1, c.2)
def PM2RefineCtNoninterf1SpecN : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PM2RefineCtNoninterf1SpecN n (s + 1)

def Statement : Prop :=
  ∀ n : Nat, ∀ c : Nat × Nat, PM2RefineCtNoninterf1Abs (PM2RefineCtNoninterf1ConcN n c) = PM2RefineCtNoninterf1SpecN n (PM2RefineCtNoninterf1Abs c)

end Autoprize
