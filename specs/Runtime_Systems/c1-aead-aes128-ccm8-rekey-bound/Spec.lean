namespace Autoprize

structure PAes128Ccm81Ctx where
  epoch : Nat
  sent : Nat
  maxMsgs : Nat

def PAes128Ccm81Step (c : PAes128Ccm81Ctx) : PAes128Ccm81Ctx :=
  if c.sent + 1 < c.maxMsgs then { c with sent := c.sent + 1 }
  else { epoch := c.epoch + 1, sent := 0, maxMsgs := c.maxMsgs }

def Statement : Prop :=
  ∀ c : PAes128Ccm81Ctx, 0 < c.maxMsgs → c.sent < c.maxMsgs →
    (PAes128Ccm81Step c).sent < (PAes128Ccm81Step c).maxMsgs ∧ c.epoch ≤ (PAes128Ccm81Step c).epoch

end Autoprize
