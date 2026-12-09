namespace Autoprize

structure PQuicLossThresh30Flow where
  sent : Nat
  rem : Nat

def PQuicLossThresh30Send (f : PQuicLossThresh30Flow) (n : Nat) : PQuicLossThresh30Flow :=
  let take := min f.rem n
  { sent := f.sent + take, rem := f.rem - take }

def Statement : Prop :=
  ∀ f : PQuicLossThresh30Flow, ∀ n : Nat,
    (PQuicLossThresh30Send f n).sent + (PQuicLossThresh30Send f n).rem = f.sent + f.rem

end Autoprize
