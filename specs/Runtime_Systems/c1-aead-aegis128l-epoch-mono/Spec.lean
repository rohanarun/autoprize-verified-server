namespace Autoprize

structure PAegis128l2Ctx where
  epoch : Nat
  sent : Nat
  cap : Nat

def PAegis128l2Tick (c : PAegis128l2Ctx) : PAegis128l2Ctx :=
  if c.sent + 16 < c.cap then { c with sent := c.sent + 16 }
  else { epoch := c.epoch + 1, sent := 0, cap := c.cap }

def PAegis128l2Run : Nat → PAegis128l2Ctx → PAegis128l2Ctx
  | 0, c => c
  | n + 1, c => PAegis128l2Run n (PAegis128l2Tick c)

def Statement : Prop :=
  ∀ n : Nat, ∀ c : PAegis128l2Ctx, c.epoch ≤ (PAegis128l2Run n c).epoch

end Autoprize
