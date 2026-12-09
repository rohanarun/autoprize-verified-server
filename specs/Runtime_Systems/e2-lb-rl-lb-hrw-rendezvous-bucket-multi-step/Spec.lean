namespace Autoprize

def PLbHrwRendezvous3Step (tokens : Nat) (ev : Bool × Nat) : Nat :=
  if ev.1 then min (tokens + ev.2) 256
  else if ev.2 ≤ tokens then tokens - ev.2 else tokens

def PLbHrwRendezvous3Run (t : Nat) (evs : List (Bool × Nat)) : Nat :=
  evs.foldl PLbHrwRendezvous3Step t

def Statement : Prop :=
  ∀ evs : List (Bool × Nat), ∀ t : Nat, t ≤ 256 → PLbHrwRendezvous3Run t evs ≤ 256

end Autoprize
