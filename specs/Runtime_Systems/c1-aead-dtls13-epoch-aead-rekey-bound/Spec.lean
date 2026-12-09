namespace Autoprize

structure PDtls13EpochAead1Ctx where
  epoch : Nat
  sent : Nat
  maxMsgs : Nat

def PDtls13EpochAead1Step (c : PDtls13EpochAead1Ctx) : PDtls13EpochAead1Ctx :=
  if c.sent + 1 < c.maxMsgs then { c with sent := c.sent + 1 }
  else { epoch := c.epoch + 1, sent := 0, maxMsgs := c.maxMsgs }

def Statement : Prop :=
  ∀ c : PDtls13EpochAead1Ctx, 0 < c.maxMsgs → c.sent < c.maxMsgs →
    (PDtls13EpochAead1Step c).sent < (PDtls13EpochAead1Step c).maxMsgs ∧ c.epoch ≤ (PDtls13EpochAead1Step c).epoch

end Autoprize
