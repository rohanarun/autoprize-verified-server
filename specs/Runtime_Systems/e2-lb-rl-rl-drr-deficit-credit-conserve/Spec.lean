namespace Autoprize

structure PRlDrrDeficit0Flow where
  sent : Nat
  rem : Nat

def PRlDrrDeficit0Send (f : PRlDrrDeficit0Flow) (n : Nat) : PRlDrrDeficit0Flow :=
  let take := min f.rem n
  { sent := f.sent + take, rem := f.rem - take }

def Statement : Prop :=
  ∀ f : PRlDrrDeficit0Flow, ∀ n : Nat,
    (PRlDrrDeficit0Send f n).sent + (PRlDrrDeficit0Send f n).rem = f.sent + f.rem

end Autoprize
