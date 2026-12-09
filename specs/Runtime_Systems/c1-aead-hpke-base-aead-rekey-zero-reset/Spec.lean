namespace Autoprize

structure PHpkeBaseAead9Acc where
  epoch : Nat
  sent : Nat
  total : Nat
  limit : Nat

def PHpkeBaseAead9Send (a : PHpkeBaseAead9Acc) : PHpkeBaseAead9Acc :=
  if a.sent + 1 < a.limit then
    { a with sent := a.sent + 1, total := a.total + 1 }
  else
    { epoch := a.epoch + 1, sent := 0, total := a.total + 1, limit := a.limit }

def PHpkeBaseAead9SendN : Nat → PHpkeBaseAead9Acc → PHpkeBaseAead9Acc
  | 0, a => a
  | n + 1, a => PHpkeBaseAead9SendN n (PHpkeBaseAead9Send a)

def Statement : Prop :=
  ∀ n : Nat, ∀ a : PHpkeBaseAead9Acc,
    a.total = a.epoch * a.limit + a.sent → 0 < a.limit → a.sent < a.limit →
    (PHpkeBaseAead9SendN n a).total = (PHpkeBaseAead9SendN n a).epoch * a.limit + (PHpkeBaseAead9SendN n a).sent

end Autoprize
