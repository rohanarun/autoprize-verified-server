namespace Autoprize

structure PWgTransportAead2Ctx where
  epoch : Nat
  sent : Nat
  cap : Nat

def PWgTransportAead2Tick (c : PWgTransportAead2Ctx) : PWgTransportAead2Ctx :=
  if c.sent + 16 < c.cap then { c with sent := c.sent + 16 }
  else { epoch := c.epoch + 1, sent := 0, cap := c.cap }

def PWgTransportAead2Run : Nat → PWgTransportAead2Ctx → PWgTransportAead2Ctx
  | 0, c => c
  | n + 1, c => PWgTransportAead2Run n (PWgTransportAead2Tick c)

def Statement : Prop :=
  ∀ n : Nat, ∀ c : PWgTransportAead2Ctx, c.epoch ≤ (PWgTransportAead2Run n c).epoch

end Autoprize
