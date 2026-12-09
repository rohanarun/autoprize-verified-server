namespace Autoprize

structure PH2HpackDynEvict0Flow where
  sent : Nat
  rem : Nat

def PH2HpackDynEvict0Send (f : PH2HpackDynEvict0Flow) (n : Nat) : PH2HpackDynEvict0Flow :=
  let take := min f.rem n
  { sent := f.sent + take, rem := f.rem - take }

def Statement : Prop :=
  ∀ f : PH2HpackDynEvict0Flow, ∀ n : Nat,
    (PH2HpackDynEvict0Send f n).sent + (PH2HpackDynEvict0Send f n).rem = f.sent + f.rem

end Autoprize
