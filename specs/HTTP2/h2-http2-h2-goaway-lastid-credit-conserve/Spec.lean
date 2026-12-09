namespace Autoprize

structure PH2GoawayLastid0Flow where
  sent : Nat
  rem : Nat

def PH2GoawayLastid0Send (f : PH2GoawayLastid0Flow) (n : Nat) : PH2GoawayLastid0Flow :=
  let take := min f.rem n
  { sent := f.sent + take, rem := f.rem - take }

def Statement : Prop :=
  ∀ f : PH2GoawayLastid0Flow, ∀ n : Nat,
    (PH2GoawayLastid0Send f n).sent + (PH2GoawayLastid0Send f n).rem = f.sent + f.rem

end Autoprize
