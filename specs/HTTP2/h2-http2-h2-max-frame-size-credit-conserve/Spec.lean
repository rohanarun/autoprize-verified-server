namespace Autoprize

structure PH2MaxFrameSize0Flow where
  sent : Nat
  rem : Nat

def PH2MaxFrameSize0Send (f : PH2MaxFrameSize0Flow) (n : Nat) : PH2MaxFrameSize0Flow :=
  let take := min f.rem n
  { sent := f.sent + take, rem := f.rem - take }

def Statement : Prop :=
  ∀ f : PH2MaxFrameSize0Flow, ∀ n : Nat,
    (PH2MaxFrameSize0Send f n).sent + (PH2MaxFrameSize0Send f n).rem = f.sent + f.rem

end Autoprize
