namespace Autoprize

structure PQuicMaxStreamData0Flow where
  sent : Nat
  rem : Nat

def PQuicMaxStreamData0Send (f : PQuicMaxStreamData0Flow) (n : Nat) : PQuicMaxStreamData0Flow :=
  let take := min f.rem n
  { sent := f.sent + take, rem := f.rem - take }

def Statement : Prop :=
  ∀ f : PQuicMaxStreamData0Flow, ∀ n : Nat,
    (PQuicMaxStreamData0Send f n).sent + (PQuicMaxStreamData0Send f n).rem = f.sent + f.rem

end Autoprize
