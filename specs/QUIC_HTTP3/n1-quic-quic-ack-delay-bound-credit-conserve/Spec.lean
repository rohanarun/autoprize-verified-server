namespace Autoprize

structure PQuicAckDelayBound0Flow where
  sent : Nat
  rem : Nat

def PQuicAckDelayBound0Send (f : PQuicAckDelayBound0Flow) (n : Nat) : PQuicAckDelayBound0Flow :=
  let take := min f.rem n
  { sent := f.sent + take, rem := f.rem - take }

def Statement : Prop :=
  ∀ f : PQuicAckDelayBound0Flow, ∀ n : Nat,
    (PQuicAckDelayBound0Send f n).sent + (PQuicAckDelayBound0Send f n).rem = f.sent + f.rem

end Autoprize
