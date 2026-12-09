namespace Autoprize

structure PRlWfqFinish0Flow where
  sent : Nat
  rem : Nat

def PRlWfqFinish0Send (f : PRlWfqFinish0Flow) (n : Nat) : PRlWfqFinish0Flow :=
  let take := min f.rem n
  { sent := f.sent + take, rem := f.rem - take }

def Statement : Prop :=
  ∀ f : PRlWfqFinish0Flow, ∀ n : Nat,
    (PRlWfqFinish0Send f n).sent + (PRlWfqFinish0Send f n).rem = f.sent + f.rem

end Autoprize
