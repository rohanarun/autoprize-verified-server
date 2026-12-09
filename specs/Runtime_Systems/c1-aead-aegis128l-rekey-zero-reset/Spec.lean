namespace Autoprize

structure PAegis128l9Acc where
  epoch : Nat
  sent : Nat
  total : Nat
  limit : Nat

def PAegis128l9Send (a : PAegis128l9Acc) : PAegis128l9Acc :=
  if a.sent + 1 < a.limit then
    { a with sent := a.sent + 1, total := a.total + 1 }
  else
    { epoch := a.epoch + 1, sent := 0, total := a.total + 1, limit := a.limit }

def PAegis128l9SendN : Nat → PAegis128l9Acc → PAegis128l9Acc
  | 0, a => a
  | n + 1, a => PAegis128l9SendN n (PAegis128l9Send a)

def Statement : Prop :=
  ∀ n : Nat, ∀ a : PAegis128l9Acc,
    a.total = a.epoch * a.limit + a.sent → 0 < a.limit → a.sent < a.limit →
    (PAegis128l9SendN n a).total = (PAegis128l9SendN n a).epoch * a.limit + (PAegis128l9SendN n a).sent

end Autoprize
