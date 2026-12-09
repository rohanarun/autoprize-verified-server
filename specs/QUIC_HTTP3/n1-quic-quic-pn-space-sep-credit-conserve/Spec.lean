namespace Autoprize

structure PQuicPnSpaceSep0Flow where
  sent : Nat
  rem : Nat

def PQuicPnSpaceSep0Send (f : PQuicPnSpaceSep0Flow) (n : Nat) : PQuicPnSpaceSep0Flow :=
  let take := min f.rem n
  { sent := f.sent + take, rem := f.rem - take }

def Statement : Prop :=
  ∀ f : PQuicPnSpaceSep0Flow, ∀ n : Nat,
    (PQuicPnSpaceSep0Send f n).sent + (PQuicPnSpaceSep0Send f n).rem = f.sent + f.rem

end Autoprize
