namespace Autoprize

structure POcb3Aes2562Ctx where
  epoch : Nat
  sent : Nat
  cap : Nat

def POcb3Aes2562Tick (c : POcb3Aes2562Ctx) : POcb3Aes2562Ctx :=
  if c.sent + 16 < c.cap then { c with sent := c.sent + 16 }
  else { epoch := c.epoch + 1, sent := 0, cap := c.cap }

def POcb3Aes2562Run : Nat → POcb3Aes2562Ctx → POcb3Aes2562Ctx
  | 0, c => c
  | n + 1, c => POcb3Aes2562Run n (POcb3Aes2562Tick c)

def Statement : Prop :=
  ∀ n : Nat, ∀ c : POcb3Aes2562Ctx, c.epoch ≤ (POcb3Aes2562Run n c).epoch

end Autoprize
