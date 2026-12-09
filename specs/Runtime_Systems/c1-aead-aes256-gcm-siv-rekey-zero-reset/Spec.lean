namespace Autoprize

structure PAes256GcmSiv9Acc where
  epoch : Nat
  sent : Nat
  total : Nat
  limit : Nat

def PAes256GcmSiv9Send (a : PAes256GcmSiv9Acc) : PAes256GcmSiv9Acc :=
  if a.sent + 1 < a.limit then
    { a with sent := a.sent + 1, total := a.total + 1 }
  else
    { epoch := a.epoch + 1, sent := 0, total := a.total + 1, limit := a.limit }

def PAes256GcmSiv9SendN : Nat → PAes256GcmSiv9Acc → PAes256GcmSiv9Acc
  | 0, a => a
  | n + 1, a => PAes256GcmSiv9SendN n (PAes256GcmSiv9Send a)

def Statement : Prop :=
  ∀ n : Nat, ∀ a : PAes256GcmSiv9Acc,
    a.total = a.epoch * a.limit + a.sent → 0 < a.limit → a.sent < a.limit →
    (PAes256GcmSiv9SendN n a).total = (PAes256GcmSiv9SendN n a).epoch * a.limit + (PAes256GcmSiv9SendN n a).sent

end Autoprize
