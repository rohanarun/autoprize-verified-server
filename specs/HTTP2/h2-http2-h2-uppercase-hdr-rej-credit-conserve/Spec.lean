namespace Autoprize

structure PH2UppercaseHdrRej0Flow where
  sent : Nat
  rem : Nat

def PH2UppercaseHdrRej0Send (f : PH2UppercaseHdrRej0Flow) (n : Nat) : PH2UppercaseHdrRej0Flow :=
  let take := min f.rem n
  { sent := f.sent + take, rem := f.rem - take }

def Statement : Prop :=
  ∀ f : PH2UppercaseHdrRej0Flow, ∀ n : Nat,
    (PH2UppercaseHdrRej0Send f n).sent + (PH2UppercaseHdrRej0Send f n).rem = f.sent + f.rem

end Autoprize
