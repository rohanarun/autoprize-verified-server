namespace Autoprize

structure PTls13RecordAead1Ctx where
  epoch : Nat
  sent : Nat
  maxMsgs : Nat

def PTls13RecordAead1Step (c : PTls13RecordAead1Ctx) : PTls13RecordAead1Ctx :=
  if c.sent + 1 < c.maxMsgs then { c with sent := c.sent + 1 }
  else { epoch := c.epoch + 1, sent := 0, maxMsgs := c.maxMsgs }

def Statement : Prop :=
  ∀ c : PTls13RecordAead1Ctx, 0 < c.maxMsgs → c.sent < c.maxMsgs →
    (PTls13RecordAead1Step c).sent < (PTls13RecordAead1Step c).maxMsgs ∧ c.epoch ≤ (PTls13RecordAead1Step c).epoch

end Autoprize
