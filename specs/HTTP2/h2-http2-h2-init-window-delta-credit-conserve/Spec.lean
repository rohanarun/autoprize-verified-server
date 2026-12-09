namespace Autoprize

structure PH2InitWindowDelta0Flow where
  sent : Nat
  rem : Nat

def PH2InitWindowDelta0Send (f : PH2InitWindowDelta0Flow) (n : Nat) : PH2InitWindowDelta0Flow :=
  let take := min f.rem n
  { sent := f.sent + take, rem := f.rem - take }

def Statement : Prop :=
  ∀ f : PH2InitWindowDelta0Flow, ∀ n : Nat,
    (PH2InitWindowDelta0Send f n).sent + (PH2InitWindowDelta0Send f n).rem = f.sent + f.rem

end Autoprize
