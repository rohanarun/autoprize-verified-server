namespace Autoprize

structure PWgTransportAead9Acc where
  epoch : Nat
  sent : Nat
  total : Nat
  limit : Nat

def PWgTransportAead9Send (a : PWgTransportAead9Acc) : PWgTransportAead9Acc :=
  if a.sent + 1 < a.limit then
    { a with sent := a.sent + 1, total := a.total + 1 }
  else
    { epoch := a.epoch + 1, sent := 0, total := a.total + 1, limit := a.limit }

def PWgTransportAead9SendN : Nat → PWgTransportAead9Acc → PWgTransportAead9Acc
  | 0, a => a
  | n + 1, a => PWgTransportAead9SendN n (PWgTransportAead9Send a)

def Statement : Prop :=
  ∀ n : Nat, ∀ a : PWgTransportAead9Acc,
    a.total = a.epoch * a.limit + a.sent → 0 < a.limit → a.sent < a.limit →
    (PWgTransportAead9SendN n a).total = (PWgTransportAead9SendN n a).epoch * a.limit + (PWgTransportAead9SendN n a).sent

end Autoprize
