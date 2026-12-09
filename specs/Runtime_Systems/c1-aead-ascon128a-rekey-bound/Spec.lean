namespace Autoprize

structure PAscon128a1Ctx where
  epoch : Nat
  sent : Nat
  maxMsgs : Nat

def PAscon128a1Step (c : PAscon128a1Ctx) : PAscon128a1Ctx :=
  if c.sent + 1 < c.maxMsgs then { c with sent := c.sent + 1 }
  else { epoch := c.epoch + 1, sent := 0, maxMsgs := c.maxMsgs }

def Statement : Prop :=
  ∀ c : PAscon128a1Ctx, 0 < c.maxMsgs → c.sent < c.maxMsgs →
    (PAscon128a1Step c).sent < (PAscon128a1Step c).maxMsgs ∧ c.epoch ≤ (PAscon128a1Step c).epoch

end Autoprize
