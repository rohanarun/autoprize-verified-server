namespace Autoprize

structure PAes128Ccm89Acc where
  epoch : Nat
  sent : Nat
  total : Nat
  limit : Nat

def PAes128Ccm89Send (a : PAes128Ccm89Acc) : PAes128Ccm89Acc :=
  if a.sent + 1 < a.limit then
    { a with sent := a.sent + 1, total := a.total + 1 }
  else
    { epoch := a.epoch + 1, sent := 0, total := a.total + 1, limit := a.limit }

def PAes128Ccm89SendN : Nat → PAes128Ccm89Acc → PAes128Ccm89Acc
  | 0, a => a
  | n + 1, a => PAes128Ccm89SendN n (PAes128Ccm89Send a)

def Statement : Prop :=
  ∀ n : Nat, ∀ a : PAes128Ccm89Acc,
    a.total = a.epoch * a.limit + a.sent → 0 < a.limit → a.sent < a.limit →
    (PAes128Ccm89SendN n a).total = (PAes128Ccm89SendN n a).epoch * a.limit + (PAes128Ccm89SendN n a).sent

end Autoprize
