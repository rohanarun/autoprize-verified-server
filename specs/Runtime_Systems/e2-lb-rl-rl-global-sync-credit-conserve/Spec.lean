namespace Autoprize

structure PRlGlobalSync0Flow where
  sent : Nat
  rem : Nat

def PRlGlobalSync0Send (f : PRlGlobalSync0Flow) (n : Nat) : PRlGlobalSync0Flow :=
  let take := min f.rem n
  { sent := f.sent + take, rem := f.rem - take }

def Statement : Prop :=
  ∀ f : PRlGlobalSync0Flow, ∀ n : Nat,
    (PRlGlobalSync0Send f n).sent + (PRlGlobalSync0Send f n).rem = f.sent + f.rem

end Autoprize
