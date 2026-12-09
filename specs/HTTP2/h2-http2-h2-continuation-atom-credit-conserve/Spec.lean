namespace Autoprize

structure PH2ContinuationAtom0Flow where
  sent : Nat
  rem : Nat

def PH2ContinuationAtom0Send (f : PH2ContinuationAtom0Flow) (n : Nat) : PH2ContinuationAtom0Flow :=
  let take := min f.rem n
  { sent := f.sent + take, rem := f.rem - take }

def Statement : Prop :=
  ∀ f : PH2ContinuationAtom0Flow, ∀ n : Nat,
    (PH2ContinuationAtom0Send f n).sent + (PH2ContinuationAtom0Send f n).rem = f.sent + f.rem

end Autoprize
