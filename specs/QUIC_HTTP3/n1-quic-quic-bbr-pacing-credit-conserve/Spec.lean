namespace Autoprize

structure PQuicBbrPacing0Flow where
  sent : Nat
  rem : Nat

def PQuicBbrPacing0Send (f : PQuicBbrPacing0Flow) (n : Nat) : PQuicBbrPacing0Flow :=
  let take := min f.rem n
  { sent := f.sent + take, rem := f.rem - take }

def Statement : Prop :=
  ∀ f : PQuicBbrPacing0Flow, ∀ n : Nat,
    (PQuicBbrPacing0Send f n).sent + (PQuicBbrPacing0Send f n).rem = f.sent + f.rem

end Autoprize
