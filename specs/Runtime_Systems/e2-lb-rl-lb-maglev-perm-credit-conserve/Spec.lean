namespace Autoprize

structure PLbMaglevPerm0Flow where
  sent : Nat
  rem : Nat

def PLbMaglevPerm0Send (f : PLbMaglevPerm0Flow) (n : Nat) : PLbMaglevPerm0Flow :=
  let take := min f.rem n
  { sent := f.sent + take, rem := f.rem - take }

def Statement : Prop :=
  ∀ f : PLbMaglevPerm0Flow, ∀ n : Nat,
    (PLbMaglevPerm0Send f n).sent + (PLbMaglevPerm0Send f n).rem = f.sent + f.rem

end Autoprize
