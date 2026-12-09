namespace Autoprize

structure PRlTokenBucket0Flow where
  sent : Nat
  rem : Nat

def PRlTokenBucket0Send (f : PRlTokenBucket0Flow) (n : Nat) : PRlTokenBucket0Flow :=
  let take := min f.rem n
  { sent := f.sent + take, rem := f.rem - take }

def Statement : Prop :=
  ∀ f : PRlTokenBucket0Flow, ∀ n : Nat,
    (PRlTokenBucket0Send f n).sent + (PRlTokenBucket0Send f n).rem = f.sent + f.rem

end Autoprize
