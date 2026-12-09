namespace Autoprize

structure PChacha20Poly13052Ctx where
  epoch : Nat
  sent : Nat
  cap : Nat

def PChacha20Poly13052Tick (c : PChacha20Poly13052Ctx) : PChacha20Poly13052Ctx :=
  if c.sent + 16 < c.cap then { c with sent := c.sent + 16 }
  else { epoch := c.epoch + 1, sent := 0, cap := c.cap }

def PChacha20Poly13052Run : Nat → PChacha20Poly13052Ctx → PChacha20Poly13052Ctx
  | 0, c => c
  | n + 1, c => PChacha20Poly13052Run n (PChacha20Poly13052Tick c)

def Statement : Prop :=
  ∀ n : Nat, ∀ c : PChacha20Poly13052Ctx, c.epoch ≤ (PChacha20Poly13052Run n c).epoch

end Autoprize
