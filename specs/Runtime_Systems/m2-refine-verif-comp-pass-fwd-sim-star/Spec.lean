namespace Autoprize

def PM2RefineVerifCompPass1Abs (c : Nat × Nat) : Nat := c.1 + c.2
def PM2RefineVerifCompPass1ConcN : Nat → Nat × Nat → Nat × Nat
  | 0, c => c
  | n + 1, c => PM2RefineVerifCompPass1ConcN n (c.1 + 1, c.2)
def PM2RefineVerifCompPass1SpecN : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PM2RefineVerifCompPass1SpecN n (s + 1)

def Statement : Prop :=
  ∀ n : Nat, ∀ c : Nat × Nat, PM2RefineVerifCompPass1Abs (PM2RefineVerifCompPass1ConcN n c) = PM2RefineVerifCompPass1SpecN n (PM2RefineVerifCompPass1Abs c)

end Autoprize
