namespace Autoprize

structure PQuicKeyPhaseBit0Flow where
  sent : Nat
  rem : Nat

def PQuicKeyPhaseBit0Send (f : PQuicKeyPhaseBit0Flow) (n : Nat) : PQuicKeyPhaseBit0Flow :=
  let take := min f.rem n
  { sent := f.sent + take, rem := f.rem - take }

def Statement : Prop :=
  ∀ f : PQuicKeyPhaseBit0Flow, ∀ n : Nat,
    (PQuicKeyPhaseBit0Send f n).sent + (PQuicKeyPhaseBit0Send f n).rem = f.sent + f.rem

end Autoprize
