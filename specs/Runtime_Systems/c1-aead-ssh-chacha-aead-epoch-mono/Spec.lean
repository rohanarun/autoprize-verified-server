namespace Autoprize

structure PSshChachaAead2Ctx where
  epoch : Nat
  sent : Nat
  cap : Nat

def PSshChachaAead2Tick (c : PSshChachaAead2Ctx) : PSshChachaAead2Ctx :=
  if c.sent + 16 < c.cap then { c with sent := c.sent + 16 }
  else { epoch := c.epoch + 1, sent := 0, cap := c.cap }

def PSshChachaAead2Run : Nat → PSshChachaAead2Ctx → PSshChachaAead2Ctx
  | 0, c => c
  | n + 1, c => PSshChachaAead2Run n (PSshChachaAead2Tick c)

def Statement : Prop :=
  ∀ n : Nat, ∀ c : PSshChachaAead2Ctx, c.epoch ≤ (PSshChachaAead2Run n c).epoch

end Autoprize
