namespace Autoprize

structure PAegis128l1Ctx where
  epoch : Nat
  sent : Nat
  maxMsgs : Nat

def PAegis128l1Step (c : PAegis128l1Ctx) : PAegis128l1Ctx :=
  if c.sent + 1 < c.maxMsgs then { c with sent := c.sent + 1 }
  else { epoch := c.epoch + 1, sent := 0, maxMsgs := c.maxMsgs }

def Statement : Prop :=
  ∀ c : PAegis128l1Ctx, 0 < c.maxMsgs → c.sent < c.maxMsgs →
    (PAegis128l1Step c).sent < (PAegis128l1Step c).maxMsgs ∧ c.epoch ≤ (PAegis128l1Step c).epoch

end Autoprize
