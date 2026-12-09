namespace Autoprize

structure PRlPriorityShed0Flow where
  sent : Nat
  rem : Nat

def PRlPriorityShed0Send (f : PRlPriorityShed0Flow) (n : Nat) : PRlPriorityShed0Flow :=
  let take := min f.rem n
  { sent := f.sent + take, rem := f.rem - take }

def Statement : Prop :=
  ∀ f : PRlPriorityShed0Flow, ∀ n : Nat,
    (PRlPriorityShed0Send f n).sent + (PRlPriorityShed0Send f n).rem = f.sent + f.rem

end Autoprize
