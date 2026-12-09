namespace Autoprize

structure PAes128Gcm1Ctx where
  epoch : Nat
  sent : Nat
  maxMsgs : Nat

def PAes128Gcm1Step (c : PAes128Gcm1Ctx) : PAes128Gcm1Ctx :=
  if c.sent + 1 < c.maxMsgs then { c with sent := c.sent + 1 }
  else { epoch := c.epoch + 1, sent := 0, maxMsgs := c.maxMsgs }

def Statement : Prop :=
  ∀ c : PAes128Gcm1Ctx, 0 < c.maxMsgs → c.sent < c.maxMsgs →
    (PAes128Gcm1Step c).sent < (PAes128Gcm1Step c).maxMsgs ∧ c.epoch ≤ (PAes128Gcm1Step c).epoch

end Autoprize
