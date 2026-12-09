namespace Autoprize

structure PQuicStatelessReset0Flow where
  sent : Nat
  rem : Nat

def PQuicStatelessReset0Send (f : PQuicStatelessReset0Flow) (n : Nat) : PQuicStatelessReset0Flow :=
  let take := min f.rem n
  { sent := f.sent + take, rem := f.rem - take }

def Statement : Prop :=
  ∀ f : PQuicStatelessReset0Flow, ∀ n : Nat,
    (PQuicStatelessReset0Send f n).sent + (PQuicStatelessReset0Send f n).rem = f.sent + f.rem

end Autoprize
