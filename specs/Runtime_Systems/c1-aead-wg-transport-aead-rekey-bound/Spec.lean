namespace Autoprize

structure PWgTransportAead1Ctx where
  epoch : Nat
  sent : Nat
  maxMsgs : Nat

def PWgTransportAead1Step (c : PWgTransportAead1Ctx) : PWgTransportAead1Ctx :=
  if c.sent + 1 < c.maxMsgs then { c with sent := c.sent + 1 }
  else { epoch := c.epoch + 1, sent := 0, maxMsgs := c.maxMsgs }

def Statement : Prop :=
  ∀ c : PWgTransportAead1Ctx, 0 < c.maxMsgs → c.sent < c.maxMsgs →
    (PWgTransportAead1Step c).sent < (PWgTransportAead1Step c).maxMsgs ∧ c.epoch ≤ (PWgTransportAead1Step c).epoch

end Autoprize
