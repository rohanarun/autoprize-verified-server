namespace Autoprize

structure PLbP2cQueue0Flow where
  sent : Nat
  rem : Nat

def PLbP2cQueue0Send (f : PLbP2cQueue0Flow) (n : Nat) : PLbP2cQueue0Flow :=
  let take := min f.rem n
  { sent := f.sent + take, rem := f.rem - take }

def Statement : Prop :=
  ∀ f : PLbP2cQueue0Flow, ∀ n : Nat,
    (PLbP2cQueue0Send f n).sent + (PLbP2cQueue0Send f n).rem = f.sent + f.rem

end Autoprize
