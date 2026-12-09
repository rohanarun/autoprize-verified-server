namespace Autoprize

structure PRlFixedWindow0Flow where
  sent : Nat
  rem : Nat

def PRlFixedWindow0Send (f : PRlFixedWindow0Flow) (n : Nat) : PRlFixedWindow0Flow :=
  let take := min f.rem n
  { sent := f.sent + take, rem := f.rem - take }

def Statement : Prop :=
  ∀ f : PRlFixedWindow0Flow, ∀ n : Nat,
    (PRlFixedWindow0Send f n).sent + (PRlFixedWindow0Send f n).rem = f.sent + f.rem

end Autoprize
