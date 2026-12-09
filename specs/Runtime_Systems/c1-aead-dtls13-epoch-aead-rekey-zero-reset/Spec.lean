namespace Autoprize

structure PDtls13EpochAead9Acc where
  epoch : Nat
  sent : Nat
  total : Nat
  limit : Nat

def PDtls13EpochAead9Send (a : PDtls13EpochAead9Acc) : PDtls13EpochAead9Acc :=
  if a.sent + 1 < a.limit then
    { a with sent := a.sent + 1, total := a.total + 1 }
  else
    { epoch := a.epoch + 1, sent := 0, total := a.total + 1, limit := a.limit }

def PDtls13EpochAead9SendN : Nat → PDtls13EpochAead9Acc → PDtls13EpochAead9Acc
  | 0, a => a
  | n + 1, a => PDtls13EpochAead9SendN n (PDtls13EpochAead9Send a)

def Statement : Prop :=
  ∀ n : Nat, ∀ a : PDtls13EpochAead9Acc,
    a.total = a.epoch * a.limit + a.sent → 0 < a.limit → a.sent < a.limit →
    (PDtls13EpochAead9SendN n a).total = (PDtls13EpochAead9SendN n a).epoch * a.limit + (PDtls13EpochAead9SendN n a).sent

end Autoprize
