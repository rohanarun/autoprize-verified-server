namespace Autoprize

structure PTls13RecordAead2Ctx where
  epoch : Nat
  sent : Nat
  cap : Nat

def PTls13RecordAead2Tick (c : PTls13RecordAead2Ctx) : PTls13RecordAead2Ctx :=
  if c.sent + 16 < c.cap then { c with sent := c.sent + 16 }
  else { epoch := c.epoch + 1, sent := 0, cap := c.cap }

def PTls13RecordAead2Run : Nat → PTls13RecordAead2Ctx → PTls13RecordAead2Ctx
  | 0, c => c
  | n + 1, c => PTls13RecordAead2Run n (PTls13RecordAead2Tick c)

def Statement : Prop :=
  ∀ n : Nat, ∀ c : PTls13RecordAead2Ctx, c.epoch ≤ (PTls13RecordAead2Run n c).epoch

end Autoprize
