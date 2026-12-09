namespace Autoprize

structure PQuic1rttAead2Ctx where
  epoch : Nat
  sent : Nat
  cap : Nat

def PQuic1rttAead2Tick (c : PQuic1rttAead2Ctx) : PQuic1rttAead2Ctx :=
  if c.sent + 16 < c.cap then { c with sent := c.sent + 16 }
  else { epoch := c.epoch + 1, sent := 0, cap := c.cap }

def PQuic1rttAead2Run : Nat → PQuic1rttAead2Ctx → PQuic1rttAead2Ctx
  | 0, c => c
  | n + 1, c => PQuic1rttAead2Run n (PQuic1rttAead2Tick c)

def Statement : Prop :=
  ∀ n : Nat, ∀ c : PQuic1rttAead2Ctx, c.epoch ≤ (PQuic1rttAead2Run n c).epoch

end Autoprize
