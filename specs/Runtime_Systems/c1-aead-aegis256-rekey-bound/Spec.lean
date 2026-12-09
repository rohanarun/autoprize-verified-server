namespace Autoprize

structure PAegis2561Ctx where
  epoch : Nat
  sent : Nat
  maxMsgs : Nat

def PAegis2561Step (c : PAegis2561Ctx) : PAegis2561Ctx :=
  if c.sent + 1 < c.maxMsgs then { c with sent := c.sent + 1 }
  else { epoch := c.epoch + 1, sent := 0, maxMsgs := c.maxMsgs }

def Statement : Prop :=
  ∀ c : PAegis2561Ctx, 0 < c.maxMsgs → c.sent < c.maxMsgs →
    (PAegis2561Step c).sent < (PAegis2561Step c).maxMsgs ∧ c.epoch ≤ (PAegis2561Step c).epoch

end Autoprize
