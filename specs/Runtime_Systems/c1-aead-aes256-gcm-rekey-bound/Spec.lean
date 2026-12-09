namespace Autoprize

structure PAes256Gcm1Ctx where
  epoch : Nat
  sent : Nat
  maxMsgs : Nat

def PAes256Gcm1Step (c : PAes256Gcm1Ctx) : PAes256Gcm1Ctx :=
  if c.sent + 1 < c.maxMsgs then { c with sent := c.sent + 1 }
  else { epoch := c.epoch + 1, sent := 0, maxMsgs := c.maxMsgs }

def Statement : Prop :=
  ∀ c : PAes256Gcm1Ctx, 0 < c.maxMsgs → c.sent < c.maxMsgs →
    (PAes256Gcm1Step c).sent < (PAes256Gcm1Step c).maxMsgs ∧ c.epoch ≤ (PAes256Gcm1Step c).epoch

end Autoprize
