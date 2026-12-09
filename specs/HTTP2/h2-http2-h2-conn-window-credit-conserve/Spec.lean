namespace Autoprize

structure PH2ConnWindow0Flow where
  sent : Nat
  rem : Nat

def PH2ConnWindow0Send (f : PH2ConnWindow0Flow) (n : Nat) : PH2ConnWindow0Flow :=
  let take := min f.rem n
  { sent := f.sent + take, rem := f.rem - take }

def Statement : Prop :=
  ∀ f : PH2ConnWindow0Flow, ∀ n : Nat,
    (PH2ConnWindow0Send f n).sent + (PH2ConnWindow0Send f n).rem = f.sent + f.rem

end Autoprize
