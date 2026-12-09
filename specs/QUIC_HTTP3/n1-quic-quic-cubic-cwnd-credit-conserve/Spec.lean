namespace Autoprize

structure PQuicCubicCwnd0Flow where
  sent : Nat
  rem : Nat

def PQuicCubicCwnd0Send (f : PQuicCubicCwnd0Flow) (n : Nat) : PQuicCubicCwnd0Flow :=
  let take := min f.rem n
  { sent := f.sent + take, rem := f.rem - take }

def Statement : Prop :=
  ∀ f : PQuicCubicCwnd0Flow, ∀ n : Nat,
    (PQuicCubicCwnd0Send f n).sent + (PQuicCubicCwnd0Send f n).rem = f.sent + f.rem

end Autoprize
