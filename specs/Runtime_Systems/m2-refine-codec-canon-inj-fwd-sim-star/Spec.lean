namespace Autoprize

def PM2RefineCodecCanonInj1Abs (c : Nat × Nat) : Nat := c.1 + c.2
def PM2RefineCodecCanonInj1ConcN : Nat → Nat × Nat → Nat × Nat
  | 0, c => c
  | n + 1, c => PM2RefineCodecCanonInj1ConcN n (c.1 + 1, c.2)
def PM2RefineCodecCanonInj1SpecN : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PM2RefineCodecCanonInj1SpecN n (s + 1)

def Statement : Prop :=
  ∀ n : Nat, ∀ c : Nat × Nat, PM2RefineCodecCanonInj1Abs (PM2RefineCodecCanonInj1ConcN n c) = PM2RefineCodecCanonInj1SpecN n (PM2RefineCodecCanonInj1Abs c)

end Autoprize
