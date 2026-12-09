namespace Autoprize

structure PQuicRttEwma0Flow where
  sent : Nat
  rem : Nat

def PQuicRttEwma0Send (f : PQuicRttEwma0Flow) (n : Nat) : PQuicRttEwma0Flow :=
  let take := min f.rem n
  { sent := f.sent + take, rem := f.rem - take }

def Statement : Prop :=
  ∀ f : PQuicRttEwma0Flow, ∀ n : Nat,
    (PQuicRttEwma0Send f n).sent + (PQuicRttEwma0Send f n).rem = f.sent + f.rem

end Autoprize
