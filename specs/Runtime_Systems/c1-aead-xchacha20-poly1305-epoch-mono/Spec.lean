namespace Autoprize

structure PXchacha20Poly13052Ctx where
  epoch : Nat
  sent : Nat
  cap : Nat

def PXchacha20Poly13052Tick (c : PXchacha20Poly13052Ctx) : PXchacha20Poly13052Ctx :=
  if c.sent + 16 < c.cap then { c with sent := c.sent + 16 }
  else { epoch := c.epoch + 1, sent := 0, cap := c.cap }

def PXchacha20Poly13052Run : Nat → PXchacha20Poly13052Ctx → PXchacha20Poly13052Ctx
  | 0, c => c
  | n + 1, c => PXchacha20Poly13052Run n (PXchacha20Poly13052Tick c)

def Statement : Prop :=
  ∀ n : Nat, ∀ c : PXchacha20Poly13052Ctx, c.epoch ≤ (PXchacha20Poly13052Run n c).epoch

end Autoprize
