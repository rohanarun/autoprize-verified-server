namespace Autoprize

structure PQuicPtoBackoff0Flow where
  sent : Nat
  rem : Nat

def PQuicPtoBackoff0Send (f : PQuicPtoBackoff0Flow) (n : Nat) : PQuicPtoBackoff0Flow :=
  let take := min f.rem n
  { sent := f.sent + take, rem := f.rem - take }

def Statement : Prop :=
  ∀ f : PQuicPtoBackoff0Flow, ∀ n : Nat,
    (PQuicPtoBackoff0Send f n).sent + (PQuicPtoBackoff0Send f n).rem = f.sent + f.rem

end Autoprize
