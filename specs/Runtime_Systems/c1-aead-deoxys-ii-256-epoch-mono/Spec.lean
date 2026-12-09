namespace Autoprize

structure PDeoxysIi2562Ctx where
  epoch : Nat
  sent : Nat
  cap : Nat

def PDeoxysIi2562Tick (c : PDeoxysIi2562Ctx) : PDeoxysIi2562Ctx :=
  if c.sent + 16 < c.cap then { c with sent := c.sent + 16 }
  else { epoch := c.epoch + 1, sent := 0, cap := c.cap }

def PDeoxysIi2562Run : Nat → PDeoxysIi2562Ctx → PDeoxysIi2562Ctx
  | 0, c => c
  | n + 1, c => PDeoxysIi2562Run n (PDeoxysIi2562Tick c)

def Statement : Prop :=
  ∀ n : Nat, ∀ c : PDeoxysIi2562Ctx, c.epoch ≤ (PDeoxysIi2562Run n c).epoch

end Autoprize
