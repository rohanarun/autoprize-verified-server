namespace Autoprize

structure PHpkeBaseAead1Ctx where
  epoch : Nat
  sent : Nat
  maxMsgs : Nat

def PHpkeBaseAead1Step (c : PHpkeBaseAead1Ctx) : PHpkeBaseAead1Ctx :=
  if c.sent + 1 < c.maxMsgs then { c with sent := c.sent + 1 }
  else { epoch := c.epoch + 1, sent := 0, maxMsgs := c.maxMsgs }

def Statement : Prop :=
  ∀ c : PHpkeBaseAead1Ctx, 0 < c.maxMsgs → c.sent < c.maxMsgs →
    (PHpkeBaseAead1Step c).sent < (PHpkeBaseAead1Step c).maxMsgs ∧ c.epoch ≤ (PHpkeBaseAead1Step c).epoch

end Autoprize
