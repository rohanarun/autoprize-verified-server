namespace Autoprize

def PLbLeastReq3Step (tokens : Nat) (ev : Bool × Nat) : Nat :=
  if ev.1 then min (tokens + ev.2) 512
  else if ev.2 ≤ tokens then tokens - ev.2 else tokens

def PLbLeastReq3Run (t : Nat) (evs : List (Bool × Nat)) : Nat :=
  evs.foldl PLbLeastReq3Step t

def Statement : Prop :=
  ∀ evs : List (Bool × Nat), ∀ t : Nat, t ≤ 512 → PLbLeastReq3Run t evs ≤ 512

end Autoprize
