namespace Autoprize

structure PQuicMaxStreams0Flow where
  sent : Nat
  rem : Nat

def PQuicMaxStreams0Send (f : PQuicMaxStreams0Flow) (n : Nat) : PQuicMaxStreams0Flow :=
  let take := min f.rem n
  { sent := f.sent + take, rem := f.rem - take }

def Statement : Prop :=
  ∀ f : PQuicMaxStreams0Flow, ∀ n : Nat,
    (PQuicMaxStreams0Send f n).sent + (PQuicMaxStreams0Send f n).rem = f.sent + f.rem

end Autoprize
