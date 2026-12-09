namespace Autoprize

structure PLbLeastReq0Flow where
  sent : Nat
  rem : Nat

def PLbLeastReq0Send (f : PLbLeastReq0Flow) (n : Nat) : PLbLeastReq0Flow :=
  let take := min f.rem n
  { sent := f.sent + take, rem := f.rem - take }

def Statement : Prop :=
  ∀ f : PLbLeastReq0Flow, ∀ n : Nat,
    (PLbLeastReq0Send f n).sent + (PLbLeastReq0Send f n).rem = f.sent + f.rem

end Autoprize
