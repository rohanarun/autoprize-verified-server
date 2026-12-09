namespace Autoprize

structure PH2MaxConcStreams0Flow where
  sent : Nat
  rem : Nat

def PH2MaxConcStreams0Send (f : PH2MaxConcStreams0Flow) (n : Nat) : PH2MaxConcStreams0Flow :=
  let take := min f.rem n
  { sent := f.sent + take, rem := f.rem - take }

def Statement : Prop :=
  ∀ f : PH2MaxConcStreams0Flow, ∀ n : Nat,
    (PH2MaxConcStreams0Send f n).sent + (PH2MaxConcStreams0Send f n).rem = f.sent + f.rem

end Autoprize
