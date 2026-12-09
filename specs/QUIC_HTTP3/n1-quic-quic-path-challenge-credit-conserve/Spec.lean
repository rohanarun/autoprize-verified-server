namespace Autoprize

structure PQuicPathChallenge0Flow where
  sent : Nat
  rem : Nat

def PQuicPathChallenge0Send (f : PQuicPathChallenge0Flow) (n : Nat) : PQuicPathChallenge0Flow :=
  let take := min f.rem n
  { sent := f.sent + take, rem := f.rem - take }

def Statement : Prop :=
  ∀ f : PQuicPathChallenge0Flow, ∀ n : Nat,
    (PQuicPathChallenge0Send f n).sent + (PQuicPathChallenge0Send f n).rem = f.sent + f.rem

end Autoprize
