namespace Autoprize

structure PQuic1rttAead1Ctx where
  epoch : Nat
  sent : Nat
  maxMsgs : Nat

def PQuic1rttAead1Step (c : PQuic1rttAead1Ctx) : PQuic1rttAead1Ctx :=
  if c.sent + 1 < c.maxMsgs then { c with sent := c.sent + 1 }
  else { epoch := c.epoch + 1, sent := 0, maxMsgs := c.maxMsgs }

def Statement : Prop :=
  ∀ c : PQuic1rttAead1Ctx, 0 < c.maxMsgs → c.sent < c.maxMsgs →
    (PQuic1rttAead1Step c).sent < (PQuic1rttAead1Step c).maxMsgs ∧ c.epoch ≤ (PQuic1rttAead1Step c).epoch

end Autoprize
