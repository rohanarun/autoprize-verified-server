namespace Autoprize

structure PDeoxysIi2561Ctx where
  epoch : Nat
  sent : Nat
  maxMsgs : Nat

def PDeoxysIi2561Step (c : PDeoxysIi2561Ctx) : PDeoxysIi2561Ctx :=
  if c.sent + 1 < c.maxMsgs then { c with sent := c.sent + 1 }
  else { epoch := c.epoch + 1, sent := 0, maxMsgs := c.maxMsgs }

def Statement : Prop :=
  ∀ c : PDeoxysIi2561Ctx, 0 < c.maxMsgs → c.sent < c.maxMsgs →
    (PDeoxysIi2561Step c).sent < (PDeoxysIi2561Step c).maxMsgs ∧ c.epoch ≤ (PDeoxysIi2561Step c).epoch

end Autoprize
