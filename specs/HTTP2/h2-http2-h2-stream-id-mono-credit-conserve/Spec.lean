namespace Autoprize

structure PH2StreamIdMono0Flow where
  sent : Nat
  rem : Nat

def PH2StreamIdMono0Send (f : PH2StreamIdMono0Flow) (n : Nat) : PH2StreamIdMono0Flow :=
  let take := min f.rem n
  { sent := f.sent + take, rem := f.rem - take }

def Statement : Prop :=
  ∀ f : PH2StreamIdMono0Flow, ∀ n : Nat,
    (PH2StreamIdMono0Send f n).sent + (PH2StreamIdMono0Send f n).rem = f.sent + f.rem

end Autoprize
