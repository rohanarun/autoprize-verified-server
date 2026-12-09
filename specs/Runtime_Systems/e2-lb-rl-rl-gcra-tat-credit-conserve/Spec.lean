namespace Autoprize

structure PRlGcraTat0Flow where
  sent : Nat
  rem : Nat

def PRlGcraTat0Send (f : PRlGcraTat0Flow) (n : Nat) : PRlGcraTat0Flow :=
  let take := min f.rem n
  { sent := f.sent + take, rem := f.rem - take }

def Statement : Prop :=
  ∀ f : PRlGcraTat0Flow, ∀ n : Nat,
    (PRlGcraTat0Send f n).sent + (PRlGcraTat0Send f n).rem = f.sent + f.rem

end Autoprize
