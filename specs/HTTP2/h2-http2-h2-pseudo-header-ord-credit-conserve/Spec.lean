namespace Autoprize

structure PH2PseudoHeaderOrd0Flow where
  sent : Nat
  rem : Nat

def PH2PseudoHeaderOrd0Send (f : PH2PseudoHeaderOrd0Flow) (n : Nat) : PH2PseudoHeaderOrd0Flow :=
  let take := min f.rem n
  { sent := f.sent + take, rem := f.rem - take }

def Statement : Prop :=
  ∀ f : PH2PseudoHeaderOrd0Flow, ∀ n : Nat,
    (PH2PseudoHeaderOrd0Send f n).sent + (PH2PseudoHeaderOrd0Send f n).rem = f.sent + f.rem

end Autoprize
