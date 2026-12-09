namespace Autoprize

structure PKmEnvelopeAead9Acc where
  epoch : Nat
  sent : Nat
  total : Nat
  limit : Nat

def PKmEnvelopeAead9Send (a : PKmEnvelopeAead9Acc) : PKmEnvelopeAead9Acc :=
  if a.sent + 1 < a.limit then
    { a with sent := a.sent + 1, total := a.total + 1 }
  else
    { epoch := a.epoch + 1, sent := 0, total := a.total + 1, limit := a.limit }

def PKmEnvelopeAead9SendN : Nat → PKmEnvelopeAead9Acc → PKmEnvelopeAead9Acc
  | 0, a => a
  | n + 1, a => PKmEnvelopeAead9SendN n (PKmEnvelopeAead9Send a)

def Statement : Prop :=
  ∀ n : Nat, ∀ a : PKmEnvelopeAead9Acc,
    a.total = a.epoch * a.limit + a.sent → 0 < a.limit → a.sent < a.limit →
    (PKmEnvelopeAead9SendN n a).total = (PKmEnvelopeAead9SendN n a).epoch * a.limit + (PKmEnvelopeAead9SendN n a).sent

end Autoprize
