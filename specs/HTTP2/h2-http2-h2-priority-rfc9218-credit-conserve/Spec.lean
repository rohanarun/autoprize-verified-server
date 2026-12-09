namespace Autoprize

structure PH2PriorityRfc92180Flow where
  sent : Nat
  rem : Nat

def PH2PriorityRfc92180Send (f : PH2PriorityRfc92180Flow) (n : Nat) : PH2PriorityRfc92180Flow :=
  let take := min f.rem n
  { sent := f.sent + take, rem := f.rem - take }

def Statement : Prop :=
  ∀ f : PH2PriorityRfc92180Flow, ∀ n : Nat,
    (PH2PriorityRfc92180Send f n).sent + (PH2PriorityRfc92180Send f n).rem = f.sent + f.rem

end Autoprize
