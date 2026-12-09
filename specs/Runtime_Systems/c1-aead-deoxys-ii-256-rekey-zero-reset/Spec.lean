namespace Autoprize

structure PDeoxysIi2569Acc where
  epoch : Nat
  sent : Nat
  total : Nat
  limit : Nat

def PDeoxysIi2569Send (a : PDeoxysIi2569Acc) : PDeoxysIi2569Acc :=
  if a.sent + 1 < a.limit then
    { a with sent := a.sent + 1, total := a.total + 1 }
  else
    { epoch := a.epoch + 1, sent := 0, total := a.total + 1, limit := a.limit }

def PDeoxysIi2569SendN : Nat → PDeoxysIi2569Acc → PDeoxysIi2569Acc
  | 0, a => a
  | n + 1, a => PDeoxysIi2569SendN n (PDeoxysIi2569Send a)

def Statement : Prop :=
  ∀ n : Nat, ∀ a : PDeoxysIi2569Acc,
    a.total = a.epoch * a.limit + a.sent → 0 < a.limit → a.sent < a.limit →
    (PDeoxysIi2569SendN n a).total = (PDeoxysIi2569SendN n a).epoch * a.limit + (PDeoxysIi2569SendN n a).sent

end Autoprize
