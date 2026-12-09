namespace Autoprize

structure PTls13RecordAead9Acc where
  epoch : Nat
  sent : Nat
  total : Nat
  limit : Nat

def PTls13RecordAead9Send (a : PTls13RecordAead9Acc) : PTls13RecordAead9Acc :=
  if a.sent + 1 < a.limit then
    { a with sent := a.sent + 1, total := a.total + 1 }
  else
    { epoch := a.epoch + 1, sent := 0, total := a.total + 1, limit := a.limit }

def PTls13RecordAead9SendN : Nat → PTls13RecordAead9Acc → PTls13RecordAead9Acc
  | 0, a => a
  | n + 1, a => PTls13RecordAead9SendN n (PTls13RecordAead9Send a)

def Statement : Prop :=
  ∀ n : Nat, ∀ a : PTls13RecordAead9Acc,
    a.total = a.epoch * a.limit + a.sent → 0 < a.limit → a.sent < a.limit →
    (PTls13RecordAead9SendN n a).total = (PTls13RecordAead9SendN n a).epoch * a.limit + (PTls13RecordAead9SendN n a).sent

end Autoprize
