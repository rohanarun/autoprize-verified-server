namespace Autoprize

structure POcb3Aes2561Ctx where
  epoch : Nat
  sent : Nat
  maxMsgs : Nat

def POcb3Aes2561Step (c : POcb3Aes2561Ctx) : POcb3Aes2561Ctx :=
  if c.sent + 1 < c.maxMsgs then { c with sent := c.sent + 1 }
  else { epoch := c.epoch + 1, sent := 0, maxMsgs := c.maxMsgs }

def Statement : Prop :=
  ∀ c : POcb3Aes2561Ctx, 0 < c.maxMsgs → c.sent < c.maxMsgs →
    (POcb3Aes2561Step c).sent < (POcb3Aes2561Step c).maxMsgs ∧ c.epoch ≤ (POcb3Aes2561Step c).epoch

end Autoprize
