namespace Autoprize

structure PLbLocalityZone0Flow where
  sent : Nat
  rem : Nat

def PLbLocalityZone0Send (f : PLbLocalityZone0Flow) (n : Nat) : PLbLocalityZone0Flow :=
  let take := min f.rem n
  { sent := f.sent + take, rem := f.rem - take }

def Statement : Prop :=
  ∀ f : PLbLocalityZone0Flow, ∀ n : Nat,
    (PLbLocalityZone0Send f n).sent + (PLbLocalityZone0Send f n).rem = f.sent + f.rem

end Autoprize
