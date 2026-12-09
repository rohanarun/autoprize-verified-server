namespace Autoprize

structure PKmEnvelopeAead1Ctx where
  epoch : Nat
  sent : Nat
  maxMsgs : Nat

def PKmEnvelopeAead1Step (c : PKmEnvelopeAead1Ctx) : PKmEnvelopeAead1Ctx :=
  if c.sent + 1 < c.maxMsgs then { c with sent := c.sent + 1 }
  else { epoch := c.epoch + 1, sent := 0, maxMsgs := c.maxMsgs }

def Statement : Prop :=
  ∀ c : PKmEnvelopeAead1Ctx, 0 < c.maxMsgs → c.sent < c.maxMsgs →
    (PKmEnvelopeAead1Step c).sent < (PKmEnvelopeAead1Step c).maxMsgs ∧ c.epoch ≤ (PKmEnvelopeAead1Step c).epoch

end Autoprize
