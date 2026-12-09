namespace Autoprize

structure PQuicNewrenoCwnd0Flow where
  sent : Nat
  rem : Nat

def PQuicNewrenoCwnd0Send (f : PQuicNewrenoCwnd0Flow) (n : Nat) : PQuicNewrenoCwnd0Flow :=
  let take := min f.rem n
  { sent := f.sent + take, rem := f.rem - take }

def Statement : Prop :=
  ∀ f : PQuicNewrenoCwnd0Flow, ∀ n : Nat,
    (PQuicNewrenoCwnd0Send f n).sent + (PQuicNewrenoCwnd0Send f n).rem = f.sent + f.rem

end Autoprize
