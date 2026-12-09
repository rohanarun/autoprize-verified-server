namespace Autoprize

structure PAes256GcmSiv1Ctx where
  epoch : Nat
  sent : Nat
  maxMsgs : Nat

def PAes256GcmSiv1Step (c : PAes256GcmSiv1Ctx) : PAes256GcmSiv1Ctx :=
  if c.sent + 1 < c.maxMsgs then { c with sent := c.sent + 1 }
  else { epoch := c.epoch + 1, sent := 0, maxMsgs := c.maxMsgs }

def Statement : Prop :=
  ∀ c : PAes256GcmSiv1Ctx, 0 < c.maxMsgs → c.sent < c.maxMsgs →
    (PAes256GcmSiv1Step c).sent < (PAes256GcmSiv1Step c).maxMsgs ∧ c.epoch ≤ (PAes256GcmSiv1Step c).epoch

end Autoprize
