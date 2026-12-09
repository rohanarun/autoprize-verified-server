namespace Autoprize

structure PAscon128a9Acc where
  epoch : Nat
  sent : Nat
  total : Nat
  limit : Nat

def PAscon128a9Send (a : PAscon128a9Acc) : PAscon128a9Acc :=
  if a.sent + 1 < a.limit then
    { a with sent := a.sent + 1, total := a.total + 1 }
  else
    { epoch := a.epoch + 1, sent := 0, total := a.total + 1, limit := a.limit }

def PAscon128a9SendN : Nat → PAscon128a9Acc → PAscon128a9Acc
  | 0, a => a
  | n + 1, a => PAscon128a9SendN n (PAscon128a9Send a)

def Statement : Prop :=
  ∀ n : Nat, ∀ a : PAscon128a9Acc,
    a.total = a.epoch * a.limit + a.sent → 0 < a.limit → a.sent < a.limit →
    (PAscon128a9SendN n a).total = (PAscon128a9SendN n a).epoch * a.limit + (PAscon128a9SendN n a).sent

end Autoprize
