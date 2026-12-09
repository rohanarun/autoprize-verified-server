namespace Autoprize

structure PSshChachaAead9Acc where
  epoch : Nat
  sent : Nat
  total : Nat
  limit : Nat

def PSshChachaAead9Send (a : PSshChachaAead9Acc) : PSshChachaAead9Acc :=
  if a.sent + 1 < a.limit then
    { a with sent := a.sent + 1, total := a.total + 1 }
  else
    { epoch := a.epoch + 1, sent := 0, total := a.total + 1, limit := a.limit }

def PSshChachaAead9SendN : Nat → PSshChachaAead9Acc → PSshChachaAead9Acc
  | 0, a => a
  | n + 1, a => PSshChachaAead9SendN n (PSshChachaAead9Send a)

def Statement : Prop :=
  ∀ n : Nat, ∀ a : PSshChachaAead9Acc,
    a.total = a.epoch * a.limit + a.sent → 0 < a.limit → a.sent < a.limit →
    (PSshChachaAead9SendN n a).total = (PSshChachaAead9SendN n a).epoch * a.limit + (PSshChachaAead9SendN n a).sent

end Autoprize
