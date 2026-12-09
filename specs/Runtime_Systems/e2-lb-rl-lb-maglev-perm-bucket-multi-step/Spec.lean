namespace Autoprize

def PLbMaglevPerm3Step (tokens : Nat) (ev : Bool × Nat) : Nat :=
  if ev.1 then min (tokens + ev.2) 65537
  else if ev.2 ≤ tokens then tokens - ev.2 else tokens

def PLbMaglevPerm3Run (t : Nat) (evs : List (Bool × Nat)) : Nat :=
  evs.foldl PLbMaglevPerm3Step t

def Statement : Prop :=
  ∀ evs : List (Bool × Nat), ∀ t : Nat, t ≤ 65537 → PLbMaglevPerm3Run t evs ≤ 65537

end Autoprize
