namespace Autoprize

structure PH2WindowOverflow0Flow where
  sent : Nat
  rem : Nat

def PH2WindowOverflow0Send (f : PH2WindowOverflow0Flow) (n : Nat) : PH2WindowOverflow0Flow :=
  let take := min f.rem n
  { sent := f.sent + take, rem := f.rem - take }

def Statement : Prop :=
  ∀ f : PH2WindowOverflow0Flow, ∀ n : Nat,
    (PH2WindowOverflow0Send f n).sent + (PH2WindowOverflow0Send f n).rem = f.sent + f.rem

end Autoprize
