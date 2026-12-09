namespace Autoprize

structure PH2PaddingLen0Flow where
  sent : Nat
  rem : Nat

def PH2PaddingLen0Send (f : PH2PaddingLen0Flow) (n : Nat) : PH2PaddingLen0Flow :=
  let take := min f.rem n
  { sent := f.sent + take, rem := f.rem - take }

def Statement : Prop :=
  ∀ f : PH2PaddingLen0Flow, ∀ n : Nat,
    (PH2PaddingLen0Send f n).sent + (PH2PaddingLen0Send f n).rem = f.sent + f.rem

end Autoprize
