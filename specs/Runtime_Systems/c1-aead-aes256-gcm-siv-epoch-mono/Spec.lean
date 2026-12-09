namespace Autoprize

structure PAes256GcmSiv2Ctx where
  epoch : Nat
  sent : Nat
  cap : Nat

def PAes256GcmSiv2Tick (c : PAes256GcmSiv2Ctx) : PAes256GcmSiv2Ctx :=
  if c.sent + 16 < c.cap then { c with sent := c.sent + 16 }
  else { epoch := c.epoch + 1, sent := 0, cap := c.cap }

def PAes256GcmSiv2Run : Nat → PAes256GcmSiv2Ctx → PAes256GcmSiv2Ctx
  | 0, c => c
  | n + 1, c => PAes256GcmSiv2Run n (PAes256GcmSiv2Tick c)

def Statement : Prop :=
  ∀ n : Nat, ∀ c : PAes256GcmSiv2Ctx, c.epoch ≤ (PAes256GcmSiv2Run n c).epoch

end Autoprize
