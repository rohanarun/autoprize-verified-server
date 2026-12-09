namespace Autoprize

structure PH2HpackSizeUpdate0Flow where
  sent : Nat
  rem : Nat

def PH2HpackSizeUpdate0Send (f : PH2HpackSizeUpdate0Flow) (n : Nat) : PH2HpackSizeUpdate0Flow :=
  let take := min f.rem n
  { sent := f.sent + take, rem := f.rem - take }

def Statement : Prop :=
  ∀ f : PH2HpackSizeUpdate0Flow, ∀ n : Nat,
    (PH2HpackSizeUpdate0Send f n).sent + (PH2HpackSizeUpdate0Send f n).rem = f.sent + f.rem

end Autoprize
