namespace Autoprize

structure PQuicInitialAead9Acc where
  epoch : Nat
  sent : Nat
  total : Nat
  limit : Nat

def PQuicInitialAead9Send (a : PQuicInitialAead9Acc) : PQuicInitialAead9Acc :=
  if a.sent + 1 < a.limit then
    { a with sent := a.sent + 1, total := a.total + 1 }
  else
    { epoch := a.epoch + 1, sent := 0, total := a.total + 1, limit := a.limit }

def PQuicInitialAead9SendN : Nat → PQuicInitialAead9Acc → PQuicInitialAead9Acc
  | 0, a => a
  | n + 1, a => PQuicInitialAead9SendN n (PQuicInitialAead9Send a)

def Statement : Prop :=
  ∀ n : Nat, ∀ a : PQuicInitialAead9Acc,
    a.total = a.epoch * a.limit + a.sent → 0 < a.limit → a.sent < a.limit →
    (PQuicInitialAead9SendN n a).total = (PQuicInitialAead9SendN n a).epoch * a.limit + (PQuicInitialAead9SendN n a).sent

end Autoprize
