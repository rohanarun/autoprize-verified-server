namespace Autoprize

structure PAes128Ccm2Ctx where
  epoch : Nat
  sent : Nat
  cap : Nat

def PAes128Ccm2Tick (c : PAes128Ccm2Ctx) : PAes128Ccm2Ctx :=
  if c.sent + 16 < c.cap then { c with sent := c.sent + 16 }
  else { epoch := c.epoch + 1, sent := 0, cap := c.cap }

def PAes128Ccm2Run : Nat → PAes128Ccm2Ctx → PAes128Ccm2Ctx
  | 0, c => c
  | n + 1, c => PAes128Ccm2Run n (PAes128Ccm2Tick c)

def Statement : Prop :=
  ∀ n : Nat, ∀ c : PAes128Ccm2Ctx, c.epoch ≤ (PAes128Ccm2Run n c).epoch

end Autoprize
