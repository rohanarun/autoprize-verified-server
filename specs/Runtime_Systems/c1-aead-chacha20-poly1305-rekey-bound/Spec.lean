namespace Autoprize

structure PChacha20Poly13051Ctx where
  epoch : Nat
  sent : Nat
  maxMsgs : Nat

def PChacha20Poly13051Step (c : PChacha20Poly13051Ctx) : PChacha20Poly13051Ctx :=
  if c.sent + 1 < c.maxMsgs then { c with sent := c.sent + 1 }
  else { epoch := c.epoch + 1, sent := 0, maxMsgs := c.maxMsgs }

def Statement : Prop :=
  ∀ c : PChacha20Poly13051Ctx, 0 < c.maxMsgs → c.sent < c.maxMsgs →
    (PChacha20Poly13051Step c).sent < (PChacha20Poly13051Step c).maxMsgs ∧ c.epoch ≤ (PChacha20Poly13051Step c).epoch

end Autoprize
