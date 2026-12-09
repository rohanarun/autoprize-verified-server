namespace Autoprize

structure PLbRingHash0Flow where
  sent : Nat
  rem : Nat

def PLbRingHash0Send (f : PLbRingHash0Flow) (n : Nat) : PLbRingHash0Flow :=
  let take := min f.rem n
  { sent := f.sent + take, rem := f.rem - take }

def Statement : Prop :=
  ∀ f : PLbRingHash0Flow, ∀ n : Nat,
    (PLbRingHash0Send f n).sent + (PLbRingHash0Send f n).rem = f.sent + f.rem

end Autoprize
