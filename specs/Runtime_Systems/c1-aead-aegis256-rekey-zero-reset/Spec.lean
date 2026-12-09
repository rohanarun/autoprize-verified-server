namespace Autoprize

structure PAegis2569Acc where
  epoch : Nat
  sent : Nat
  total : Nat
  limit : Nat

def PAegis2569Send (a : PAegis2569Acc) : PAegis2569Acc :=
  if a.sent + 1 < a.limit then
    { a with sent := a.sent + 1, total := a.total + 1 }
  else
    { epoch := a.epoch + 1, sent := 0, total := a.total + 1, limit := a.limit }

def PAegis2569SendN : Nat → PAegis2569Acc → PAegis2569Acc
  | 0, a => a
  | n + 1, a => PAegis2569SendN n (PAegis2569Send a)

def Statement : Prop :=
  ∀ n : Nat, ∀ a : PAegis2569Acc,
    a.total = a.epoch * a.limit + a.sent → 0 < a.limit → a.sent < a.limit →
    (PAegis2569SendN n a).total = (PAegis2569SendN n a).epoch * a.limit + (PAegis2569SendN n a).sent

end Autoprize
