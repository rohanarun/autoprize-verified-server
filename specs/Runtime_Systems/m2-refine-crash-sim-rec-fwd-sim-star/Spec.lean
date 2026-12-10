namespace Autoprize

def PM2RefineCrashSimRec1Abs (c : Nat × Nat) : Nat := c.1 + c.2
def PM2RefineCrashSimRec1ConcN : Nat → Nat × Nat → Nat × Nat
  | 0, c => c
  | n + 1, c => PM2RefineCrashSimRec1ConcN n (c.1 + 1, c.2)
def PM2RefineCrashSimRec1SpecN : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PM2RefineCrashSimRec1SpecN n (s + 1)

def Statement : Prop :=
  ∀ n : Nat, ∀ c : Nat × Nat, PM2RefineCrashSimRec1Abs (PM2RefineCrashSimRec1ConcN n c) = PM2RefineCrashSimRec1SpecN n (PM2RefineCrashSimRec1Abs c)

end Autoprize
