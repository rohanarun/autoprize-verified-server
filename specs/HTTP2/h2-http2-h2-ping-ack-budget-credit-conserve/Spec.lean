namespace Autoprize

structure PH2PingAckBudget0Flow where
  sent : Nat
  rem : Nat

def PH2PingAckBudget0Send (f : PH2PingAckBudget0Flow) (n : Nat) : PH2PingAckBudget0Flow :=
  let take := min f.rem n
  { sent := f.sent + take, rem := f.rem - take }

def Statement : Prop :=
  ∀ f : PH2PingAckBudget0Flow, ∀ n : Nat,
    (PH2PingAckBudget0Send f n).sent + (PH2PingAckBudget0Send f n).rem = f.sent + f.rem

end Autoprize
