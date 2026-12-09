namespace Autoprize

structure PXchacha20Poly13051Ctx where
  epoch : Nat
  sent : Nat
  maxMsgs : Nat

def PXchacha20Poly13051Step (c : PXchacha20Poly13051Ctx) : PXchacha20Poly13051Ctx :=
  if c.sent + 1 < c.maxMsgs then { c with sent := c.sent + 1 }
  else { epoch := c.epoch + 1, sent := 0, maxMsgs := c.maxMsgs }

def Statement : Prop :=
  ∀ c : PXchacha20Poly13051Ctx, 0 < c.maxMsgs → c.sent < c.maxMsgs →
    (PXchacha20Poly13051Step c).sent < (PXchacha20Poly13051Step c).maxMsgs ∧ c.epoch ≤ (PXchacha20Poly13051Step c).epoch

end Autoprize
