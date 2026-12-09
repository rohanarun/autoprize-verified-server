namespace Autoprize

structure PQuicCidRetire0Flow where
  sent : Nat
  rem : Nat

def PQuicCidRetire0Send (f : PQuicCidRetire0Flow) (n : Nat) : PQuicCidRetire0Flow :=
  let take := min f.rem n
  { sent := f.sent + take, rem := f.rem - take }

def Statement : Prop :=
  ∀ f : PQuicCidRetire0Flow, ∀ n : Nat,
    (PQuicCidRetire0Send f n).sent + (PQuicCidRetire0Send f n).rem = f.sent + f.rem

end Autoprize
