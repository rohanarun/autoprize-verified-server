namespace Autoprize

structure PLbEwmaLatency0Flow where
  sent : Nat
  rem : Nat

def PLbEwmaLatency0Send (f : PLbEwmaLatency0Flow) (n : Nat) : PLbEwmaLatency0Flow :=
  let take := min f.rem n
  { sent := f.sent + take, rem := f.rem - take }

def Statement : Prop :=
  ∀ f : PLbEwmaLatency0Flow, ∀ n : Nat,
    (PLbEwmaLatency0Send f n).sent + (PLbEwmaLatency0Send f n).rem = f.sent + f.rem

end Autoprize
