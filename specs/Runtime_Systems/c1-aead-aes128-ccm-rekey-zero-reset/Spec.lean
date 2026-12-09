namespace Autoprize

structure PAes128Ccm9Acc where
  epoch : Nat
  sent : Nat
  total : Nat
  limit : Nat

def PAes128Ccm9Send (a : PAes128Ccm9Acc) : PAes128Ccm9Acc :=
  if a.sent + 1 < a.limit then
    { a with sent := a.sent + 1, total := a.total + 1 }
  else
    { epoch := a.epoch + 1, sent := 0, total := a.total + 1, limit := a.limit }

def PAes128Ccm9SendN : Nat → PAes128Ccm9Acc → PAes128Ccm9Acc
  | 0, a => a
  | n + 1, a => PAes128Ccm9SendN n (PAes128Ccm9Send a)

def Statement : Prop :=
  ∀ n : Nat, ∀ a : PAes128Ccm9Acc,
    a.total = a.epoch * a.limit + a.sent → 0 < a.limit → a.sent < a.limit →
    (PAes128Ccm9SendN n a).total = (PAes128Ccm9SendN n a).epoch * a.limit + (PAes128Ccm9SendN n a).sent

end Autoprize
