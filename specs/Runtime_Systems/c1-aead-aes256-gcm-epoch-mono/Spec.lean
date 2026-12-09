namespace Autoprize

structure PAes256Gcm2Ctx where
  epoch : Nat
  sent : Nat
  cap : Nat

def PAes256Gcm2Tick (c : PAes256Gcm2Ctx) : PAes256Gcm2Ctx :=
  if c.sent + 16 < c.cap then { c with sent := c.sent + 16 }
  else { epoch := c.epoch + 1, sent := 0, cap := c.cap }

def PAes256Gcm2Run : Nat → PAes256Gcm2Ctx → PAes256Gcm2Ctx
  | 0, c => c
  | n + 1, c => PAes256Gcm2Run n (PAes256Gcm2Tick c)

def Statement : Prop :=
  ∀ n : Nat, ∀ c : PAes256Gcm2Ctx, c.epoch ≤ (PAes256Gcm2Run n c).epoch

end Autoprize
