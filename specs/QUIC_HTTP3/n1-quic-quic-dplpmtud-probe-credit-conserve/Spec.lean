namespace Autoprize

structure PQuicDplpmtudProbe0Flow where
  sent : Nat
  rem : Nat

def PQuicDplpmtudProbe0Send (f : PQuicDplpmtudProbe0Flow) (n : Nat) : PQuicDplpmtudProbe0Flow :=
  let take := min f.rem n
  { sent := f.sent + take, rem := f.rem - take }

def Statement : Prop :=
  ∀ f : PQuicDplpmtudProbe0Flow, ∀ n : Nat,
    (PQuicDplpmtudProbe0Send f n).sent + (PQuicDplpmtudProbe0Send f n).rem = f.sent + f.rem

end Autoprize
