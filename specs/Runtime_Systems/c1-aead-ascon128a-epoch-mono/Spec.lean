namespace Autoprize

structure PAscon128a2Ctx where
  epoch : Nat
  sent : Nat
  cap : Nat

def PAscon128a2Tick (c : PAscon128a2Ctx) : PAscon128a2Ctx :=
  if c.sent + 16 < c.cap then { c with sent := c.sent + 16 }
  else { epoch := c.epoch + 1, sent := 0, cap := c.cap }

def PAscon128a2Run : Nat → PAscon128a2Ctx → PAscon128a2Ctx
  | 0, c => c
  | n + 1, c => PAscon128a2Run n (PAscon128a2Tick c)

def Statement : Prop :=
  ∀ n : Nat, ∀ c : PAscon128a2Ctx, c.epoch ≤ (PAscon128a2Run n c).epoch

end Autoprize
