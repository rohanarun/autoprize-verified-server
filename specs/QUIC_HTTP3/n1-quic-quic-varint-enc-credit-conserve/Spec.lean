namespace Autoprize

structure PQuicVarintEnc0Flow where
  sent : Nat
  rem : Nat

def PQuicVarintEnc0Send (f : PQuicVarintEnc0Flow) (n : Nat) : PQuicVarintEnc0Flow :=
  let take := min f.rem n
  { sent := f.sent + take, rem := f.rem - take }

def Statement : Prop :=
  ∀ f : PQuicVarintEnc0Flow, ∀ n : Nat,
    (PQuicVarintEnc0Send f n).sent + (PQuicVarintEnc0Send f n).rem = f.sent + f.rem

end Autoprize
