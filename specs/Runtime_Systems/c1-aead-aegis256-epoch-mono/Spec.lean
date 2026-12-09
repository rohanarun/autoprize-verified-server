namespace Autoprize

structure PAegis2562Ctx where
  epoch : Nat
  sent : Nat
  cap : Nat

def PAegis2562Tick (c : PAegis2562Ctx) : PAegis2562Ctx :=
  if c.sent + 16 < c.cap then { c with sent := c.sent + 16 }
  else { epoch := c.epoch + 1, sent := 0, cap := c.cap }

def PAegis2562Run : Nat → PAegis2562Ctx → PAegis2562Ctx
  | 0, c => c
  | n + 1, c => PAegis2562Run n (PAegis2562Tick c)

def Statement : Prop :=
  ∀ n : Nat, ∀ c : PAegis2562Ctx, c.epoch ≤ (PAegis2562Run n c).epoch

end Autoprize
