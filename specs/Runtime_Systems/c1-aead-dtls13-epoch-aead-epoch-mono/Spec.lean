namespace Autoprize

structure PDtls13EpochAead2Ctx where
  epoch : Nat
  sent : Nat
  cap : Nat

def PDtls13EpochAead2Tick (c : PDtls13EpochAead2Ctx) : PDtls13EpochAead2Ctx :=
  if c.sent + 16 < c.cap then { c with sent := c.sent + 16 }
  else { epoch := c.epoch + 1, sent := 0, cap := c.cap }

def PDtls13EpochAead2Run : Nat → PDtls13EpochAead2Ctx → PDtls13EpochAead2Ctx
  | 0, c => c
  | n + 1, c => PDtls13EpochAead2Run n (PDtls13EpochAead2Tick c)

def Statement : Prop :=
  ∀ n : Nat, ∀ c : PDtls13EpochAead2Ctx, c.epoch ≤ (PDtls13EpochAead2Run n c).epoch

end Autoprize
