namespace Autoprize

structure PQuicCryptoOffset0Flow where
  sent : Nat
  rem : Nat

def PQuicCryptoOffset0Send (f : PQuicCryptoOffset0Flow) (n : Nat) : PQuicCryptoOffset0Flow :=
  let take := min f.rem n
  { sent := f.sent + take, rem := f.rem - take }

def Statement : Prop :=
  ∀ f : PQuicCryptoOffset0Flow, ∀ n : Nat,
    (PQuicCryptoOffset0Send f n).sent + (PQuicCryptoOffset0Send f n).rem = f.sent + f.rem

end Autoprize
