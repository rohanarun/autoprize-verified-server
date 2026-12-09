namespace Autoprize

structure PQuicMaxData0Flow where
  sent : Nat
  rem : Nat

def PQuicMaxData0Send (f : PQuicMaxData0Flow) (n : Nat) : PQuicMaxData0Flow :=
  let take := min f.rem n
  { sent := f.sent + take, rem := f.rem - take }

def Statement : Prop :=
  ∀ f : PQuicMaxData0Flow, ∀ n : Nat,
    (PQuicMaxData0Send f n).sent + (PQuicMaxData0Send f n).rem = f.sent + f.rem

end Autoprize
