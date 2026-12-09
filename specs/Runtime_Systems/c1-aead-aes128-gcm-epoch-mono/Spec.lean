namespace Autoprize

structure PAes128Gcm2Ctx where
  epoch : Nat
  sent : Nat
  cap : Nat

def PAes128Gcm2Tick (c : PAes128Gcm2Ctx) : PAes128Gcm2Ctx :=
  if c.sent + 16 < c.cap then { c with sent := c.sent + 16 }
  else { epoch := c.epoch + 1, sent := 0, cap := c.cap }

def PAes128Gcm2Run : Nat → PAes128Gcm2Ctx → PAes128Gcm2Ctx
  | 0, c => c
  | n + 1, c => PAes128Gcm2Run n (PAes128Gcm2Tick c)

def Statement : Prop :=
  ∀ n : Nat, ∀ c : PAes128Gcm2Ctx, c.epoch ≤ (PAes128Gcm2Run n c).epoch

end Autoprize
