namespace Autoprize

structure PAes128Gcm9Acc where
  epoch : Nat
  sent : Nat
  total : Nat
  limit : Nat

def PAes128Gcm9Send (a : PAes128Gcm9Acc) : PAes128Gcm9Acc :=
  if a.sent + 1 < a.limit then
    { a with sent := a.sent + 1, total := a.total + 1 }
  else
    { epoch := a.epoch + 1, sent := 0, total := a.total + 1, limit := a.limit }

def PAes128Gcm9SendN : Nat → PAes128Gcm9Acc → PAes128Gcm9Acc
  | 0, a => a
  | n + 1, a => PAes128Gcm9SendN n (PAes128Gcm9Send a)

def Statement : Prop :=
  ∀ n : Nat, ∀ a : PAes128Gcm9Acc,
    a.total = a.epoch * a.limit + a.sent → 0 < a.limit → a.sent < a.limit →
    (PAes128Gcm9SendN n a).total = (PAes128Gcm9SendN n a).epoch * a.limit + (PAes128Gcm9SendN n a).sent

end Autoprize
