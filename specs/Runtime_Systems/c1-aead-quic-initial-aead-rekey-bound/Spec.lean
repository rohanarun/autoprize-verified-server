namespace Autoprize

structure PQuicInitialAead1Ctx where
  epoch : Nat
  sent : Nat
  maxMsgs : Nat

def PQuicInitialAead1Step (c : PQuicInitialAead1Ctx) : PQuicInitialAead1Ctx :=
  if c.sent + 1 < c.maxMsgs then { c with sent := c.sent + 1 }
  else { epoch := c.epoch + 1, sent := 0, maxMsgs := c.maxMsgs }

def Statement : Prop :=
  ∀ c : PQuicInitialAead1Ctx, 0 < c.maxMsgs → c.sent < c.maxMsgs →
    (PQuicInitialAead1Step c).sent < (PQuicInitialAead1Step c).maxMsgs ∧ c.epoch ≤ (PQuicInitialAead1Step c).epoch

end Autoprize
