namespace Autoprize

structure PRlLeakyBucket0Flow where
  sent : Nat
  rem : Nat

def PRlLeakyBucket0Send (f : PRlLeakyBucket0Flow) (n : Nat) : PRlLeakyBucket0Flow :=
  let take := min f.rem n
  { sent := f.sent + take, rem := f.rem - take }

def Statement : Prop :=
  ∀ f : PRlLeakyBucket0Flow, ∀ n : Nat,
    (PRlLeakyBucket0Send f n).sent + (PRlLeakyBucket0Send f n).rem = f.sent + f.rem

end Autoprize
