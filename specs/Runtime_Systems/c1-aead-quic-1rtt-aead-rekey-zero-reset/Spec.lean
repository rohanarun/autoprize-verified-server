namespace Autoprize

structure PQuic1rttAead9Acc where
  epoch : Nat
  sent : Nat
  total : Nat
  limit : Nat

def PQuic1rttAead9Send (a : PQuic1rttAead9Acc) : PQuic1rttAead9Acc :=
  if a.sent + 1 < a.limit then
    { a with sent := a.sent + 1, total := a.total + 1 }
  else
    { epoch := a.epoch + 1, sent := 0, total := a.total + 1, limit := a.limit }

def PQuic1rttAead9SendN : Nat → PQuic1rttAead9Acc → PQuic1rttAead9Acc
  | 0, a => a
  | n + 1, a => PQuic1rttAead9SendN n (PQuic1rttAead9Send a)

def Statement : Prop :=
  ∀ n : Nat, ∀ a : PQuic1rttAead9Acc,
    a.total = a.epoch * a.limit + a.sent → 0 < a.limit → a.sent < a.limit →
    (PQuic1rttAead9SendN n a).total = (PQuic1rttAead9SendN n a).epoch * a.limit + (PQuic1rttAead9SendN n a).sent

end Autoprize
