namespace Autoprize

structure PQuicInitialAead2Ctx where
  epoch : Nat
  sent : Nat
  cap : Nat

def PQuicInitialAead2Tick (c : PQuicInitialAead2Ctx) : PQuicInitialAead2Ctx :=
  if c.sent + 16 < c.cap then { c with sent := c.sent + 16 }
  else { epoch := c.epoch + 1, sent := 0, cap := c.cap }

def PQuicInitialAead2Run : Nat → PQuicInitialAead2Ctx → PQuicInitialAead2Ctx
  | 0, c => c
  | n + 1, c => PQuicInitialAead2Run n (PQuicInitialAead2Tick c)

def Statement : Prop :=
  ∀ n : Nat, ∀ c : PQuicInitialAead2Ctx, c.epoch ≤ (PQuicInitialAead2Run n c).epoch

end Autoprize
