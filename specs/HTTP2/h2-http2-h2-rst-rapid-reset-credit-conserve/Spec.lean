namespace Autoprize

structure PH2RstRapidReset0Flow where
  sent : Nat
  rem : Nat

def PH2RstRapidReset0Send (f : PH2RstRapidReset0Flow) (n : Nat) : PH2RstRapidReset0Flow :=
  let take := min f.rem n
  { sent := f.sent + take, rem := f.rem - take }

def Statement : Prop :=
  ∀ f : PH2RstRapidReset0Flow, ∀ n : Nat,
    (PH2RstRapidReset0Send f n).sent + (PH2RstRapidReset0Send f n).rem = f.sent + f.rem

end Autoprize
