namespace Autoprize

structure PQuicStreamFinSize0Flow where
  sent : Nat
  rem : Nat

def PQuicStreamFinSize0Send (f : PQuicStreamFinSize0Flow) (n : Nat) : PQuicStreamFinSize0Flow :=
  let take := min f.rem n
  { sent := f.sent + take, rem := f.rem - take }

def Statement : Prop :=
  ∀ f : PQuicStreamFinSize0Flow, ∀ n : Nat,
    (PQuicStreamFinSize0Send f n).sent + (PQuicStreamFinSize0Send f n).rem = f.sent + f.rem

end Autoprize
