namespace Autoprize

structure PLbHrwRendezvous0Flow where
  sent : Nat
  rem : Nat

def PLbHrwRendezvous0Send (f : PLbHrwRendezvous0Flow) (n : Nat) : PLbHrwRendezvous0Flow :=
  let take := min f.rem n
  { sent := f.sent + take, rem := f.rem - take }

def Statement : Prop :=
  ∀ f : PLbHrwRendezvous0Flow, ∀ n : Nat,
    (PLbHrwRendezvous0Send f n).sent + (PLbHrwRendezvous0Send f n).rem = f.sent + f.rem

end Autoprize
