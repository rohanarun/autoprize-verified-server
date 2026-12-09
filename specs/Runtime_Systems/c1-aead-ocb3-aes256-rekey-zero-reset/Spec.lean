namespace Autoprize

structure POcb3Aes2569Acc where
  epoch : Nat
  sent : Nat
  total : Nat
  limit : Nat

def POcb3Aes2569Send (a : POcb3Aes2569Acc) : POcb3Aes2569Acc :=
  if a.sent + 1 < a.limit then
    { a with sent := a.sent + 1, total := a.total + 1 }
  else
    { epoch := a.epoch + 1, sent := 0, total := a.total + 1, limit := a.limit }

def POcb3Aes2569SendN : Nat → POcb3Aes2569Acc → POcb3Aes2569Acc
  | 0, a => a
  | n + 1, a => POcb3Aes2569SendN n (POcb3Aes2569Send a)

def Statement : Prop :=
  ∀ n : Nat, ∀ a : POcb3Aes2569Acc,
    a.total = a.epoch * a.limit + a.sent → 0 < a.limit → a.sent < a.limit →
    (POcb3Aes2569SendN n a).total = (POcb3Aes2569SendN n a).epoch * a.limit + (POcb3Aes2569SendN n a).sent

end Autoprize
