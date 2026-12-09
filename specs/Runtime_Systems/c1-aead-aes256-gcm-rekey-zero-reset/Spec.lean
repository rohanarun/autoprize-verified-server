namespace Autoprize

structure PAes256Gcm9Acc where
  epoch : Nat
  sent : Nat
  total : Nat
  limit : Nat

def PAes256Gcm9Send (a : PAes256Gcm9Acc) : PAes256Gcm9Acc :=
  if a.sent + 1 < a.limit then
    { a with sent := a.sent + 1, total := a.total + 1 }
  else
    { epoch := a.epoch + 1, sent := 0, total := a.total + 1, limit := a.limit }

def PAes256Gcm9SendN : Nat → PAes256Gcm9Acc → PAes256Gcm9Acc
  | 0, a => a
  | n + 1, a => PAes256Gcm9SendN n (PAes256Gcm9Send a)

def Statement : Prop :=
  ∀ n : Nat, ∀ a : PAes256Gcm9Acc,
    a.total = a.epoch * a.limit + a.sent → 0 < a.limit → a.sent < a.limit →
    (PAes256Gcm9SendN n a).total = (PAes256Gcm9SendN n a).epoch * a.limit + (PAes256Gcm9SendN n a).sent

end Autoprize
