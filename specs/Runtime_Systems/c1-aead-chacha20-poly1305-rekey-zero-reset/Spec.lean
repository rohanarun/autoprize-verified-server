namespace Autoprize

structure PChacha20Poly13059Acc where
  epoch : Nat
  sent : Nat
  total : Nat
  limit : Nat

def PChacha20Poly13059Send (a : PChacha20Poly13059Acc) : PChacha20Poly13059Acc :=
  if a.sent + 1 < a.limit then
    { a with sent := a.sent + 1, total := a.total + 1 }
  else
    { epoch := a.epoch + 1, sent := 0, total := a.total + 1, limit := a.limit }

def PChacha20Poly13059SendN : Nat → PChacha20Poly13059Acc → PChacha20Poly13059Acc
  | 0, a => a
  | n + 1, a => PChacha20Poly13059SendN n (PChacha20Poly13059Send a)

def Statement : Prop :=
  ∀ n : Nat, ∀ a : PChacha20Poly13059Acc,
    a.total = a.epoch * a.limit + a.sent → 0 < a.limit → a.sent < a.limit →
    (PChacha20Poly13059SendN n a).total = (PChacha20Poly13059SendN n a).epoch * a.limit + (PChacha20Poly13059SendN n a).sent

end Autoprize
