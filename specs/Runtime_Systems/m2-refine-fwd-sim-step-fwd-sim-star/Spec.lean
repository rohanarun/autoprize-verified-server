namespace Autoprize

def PM2RefineFwdSimStep1Abs (c : Nat × Nat) : Nat := c.1 + c.2
def PM2RefineFwdSimStep1ConcN : Nat → Nat × Nat → Nat × Nat
  | 0, c => c
  | n + 1, c => PM2RefineFwdSimStep1ConcN n (c.1 + 1, c.2)
def PM2RefineFwdSimStep1SpecN : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PM2RefineFwdSimStep1SpecN n (s + 1)

def Statement : Prop :=
  ∀ n : Nat, ∀ c : Nat × Nat, PM2RefineFwdSimStep1Abs (PM2RefineFwdSimStep1ConcN n c) = PM2RefineFwdSimStep1SpecN n (PM2RefineFwdSimStep1Abs c)

end Autoprize
