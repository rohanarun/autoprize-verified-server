namespace Autoprize

structure PSshChachaAead1Ctx where
  epoch : Nat
  sent : Nat
  maxMsgs : Nat

def PSshChachaAead1Step (c : PSshChachaAead1Ctx) : PSshChachaAead1Ctx :=
  if c.sent + 1 < c.maxMsgs then { c with sent := c.sent + 1 }
  else { epoch := c.epoch + 1, sent := 0, maxMsgs := c.maxMsgs }

def Statement : Prop :=
  ∀ c : PSshChachaAead1Ctx, 0 < c.maxMsgs → c.sent < c.maxMsgs →
    (PSshChachaAead1Step c).sent < (PSshChachaAead1Step c).maxMsgs ∧ c.epoch ≤ (PSshChachaAead1Step c).epoch

end Autoprize
