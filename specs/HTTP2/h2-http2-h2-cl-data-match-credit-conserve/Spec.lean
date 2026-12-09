namespace Autoprize

structure PH2ClDataMatch0Flow where
  sent : Nat
  rem : Nat

def PH2ClDataMatch0Send (f : PH2ClDataMatch0Flow) (n : Nat) : PH2ClDataMatch0Flow :=
  let take := min f.rem n
  { sent := f.sent + take, rem := f.rem - take }

def Statement : Prop :=
  ∀ f : PH2ClDataMatch0Flow, ∀ n : Nat,
    (PH2ClDataMatch0Send f n).sent + (PH2ClDataMatch0Send f n).rem = f.sent + f.rem

end Autoprize
