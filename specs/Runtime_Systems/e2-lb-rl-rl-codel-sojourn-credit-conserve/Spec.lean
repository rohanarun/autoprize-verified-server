namespace Autoprize

structure PRlCodelSojourn0Flow where
  sent : Nat
  rem : Nat

def PRlCodelSojourn0Send (f : PRlCodelSojourn0Flow) (n : Nat) : PRlCodelSojourn0Flow :=
  let take := min f.rem n
  { sent := f.sent + take, rem := f.rem - take }

def Statement : Prop :=
  ∀ f : PRlCodelSojourn0Flow, ∀ n : Nat,
    (PRlCodelSojourn0Send f n).sent + (PRlCodelSojourn0Send f n).rem = f.sent + f.rem

end Autoprize
