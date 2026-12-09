namespace Autoprize

structure PHpkeBaseAead2Ctx where
  epoch : Nat
  sent : Nat
  cap : Nat

def PHpkeBaseAead2Tick (c : PHpkeBaseAead2Ctx) : PHpkeBaseAead2Ctx :=
  if c.sent + 16 < c.cap then { c with sent := c.sent + 16 }
  else { epoch := c.epoch + 1, sent := 0, cap := c.cap }

def PHpkeBaseAead2Run : Nat → PHpkeBaseAead2Ctx → PHpkeBaseAead2Ctx
  | 0, c => c
  | n + 1, c => PHpkeBaseAead2Run n (PHpkeBaseAead2Tick c)

def Statement : Prop :=
  ∀ n : Nat, ∀ c : PHpkeBaseAead2Ctx, c.epoch ≤ (PHpkeBaseAead2Run n c).epoch

end Autoprize
