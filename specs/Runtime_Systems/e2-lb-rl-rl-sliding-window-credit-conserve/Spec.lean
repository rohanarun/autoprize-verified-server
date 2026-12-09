namespace Autoprize

structure PRlSlidingWindow0Flow where
  sent : Nat
  rem : Nat

def PRlSlidingWindow0Send (f : PRlSlidingWindow0Flow) (n : Nat) : PRlSlidingWindow0Flow :=
  let take := min f.rem n
  { sent := f.sent + take, rem := f.rem - take }

def Statement : Prop :=
  ∀ f : PRlSlidingWindow0Flow, ∀ n : Nat,
    (PRlSlidingWindow0Send f n).sent + (PRlSlidingWindow0Send f n).rem = f.sent + f.rem

end Autoprize
