namespace Autoprize

structure PQuicAntiAmp3x0Flow where
  sent : Nat
  rem : Nat

def PQuicAntiAmp3x0Send (f : PQuicAntiAmp3x0Flow) (n : Nat) : PQuicAntiAmp3x0Flow :=
  let take := min f.rem n
  { sent := f.sent + take, rem := f.rem - take }

def Statement : Prop :=
  ∀ f : PQuicAntiAmp3x0Flow, ∀ n : Nat,
    (PQuicAntiAmp3x0Send f n).sent + (PQuicAntiAmp3x0Send f n).rem = f.sent + f.rem

end Autoprize
