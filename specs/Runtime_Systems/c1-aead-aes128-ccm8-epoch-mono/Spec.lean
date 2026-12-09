namespace Autoprize

structure PAes128Ccm82Ctx where
  epoch : Nat
  sent : Nat
  cap : Nat

def PAes128Ccm82Tick (c : PAes128Ccm82Ctx) : PAes128Ccm82Ctx :=
  if c.sent + 8 < c.cap then { c with sent := c.sent + 8 }
  else { epoch := c.epoch + 1, sent := 0, cap := c.cap }

def PAes128Ccm82Run : Nat → PAes128Ccm82Ctx → PAes128Ccm82Ctx
  | 0, c => c
  | n + 1, c => PAes128Ccm82Run n (PAes128Ccm82Tick c)

def Statement : Prop :=
  ∀ n : Nat, ∀ c : PAes128Ccm82Ctx, c.epoch ≤ (PAes128Ccm82Run n c).epoch

end Autoprize
