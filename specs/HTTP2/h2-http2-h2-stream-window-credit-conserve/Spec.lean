namespace Autoprize

structure PH2StreamWindow0Flow where
  sent : Nat
  rem : Nat

def PH2StreamWindow0Send (f : PH2StreamWindow0Flow) (n : Nat) : PH2StreamWindow0Flow :=
  let take := min f.rem n
  { sent := f.sent + take, rem := f.rem - take }

def Statement : Prop :=
  ∀ f : PH2StreamWindow0Flow, ∀ n : Nat,
    (PH2StreamWindow0Send f n).sent + (PH2StreamWindow0Send f n).rem = f.sent + f.rem

end Autoprize
