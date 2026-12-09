namespace Autoprize

structure PKmEnvelopeAead2Ctx where
  epoch : Nat
  sent : Nat
  cap : Nat

def PKmEnvelopeAead2Tick (c : PKmEnvelopeAead2Ctx) : PKmEnvelopeAead2Ctx :=
  if c.sent + 16 < c.cap then { c with sent := c.sent + 16 }
  else { epoch := c.epoch + 1, sent := 0, cap := c.cap }

def PKmEnvelopeAead2Run : Nat → PKmEnvelopeAead2Ctx → PKmEnvelopeAead2Ctx
  | 0, c => c
  | n + 1, c => PKmEnvelopeAead2Run n (PKmEnvelopeAead2Tick c)

def Statement : Prop :=
  ∀ n : Nat, ∀ c : PKmEnvelopeAead2Ctx, c.epoch ≤ (PKmEnvelopeAead2Run n c).epoch

end Autoprize
