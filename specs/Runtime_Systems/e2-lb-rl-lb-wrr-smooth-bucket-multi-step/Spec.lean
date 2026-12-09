namespace Autoprize

def PLbWrrSmooth3Step (tokens : Nat) (ev : Bool × Nat) : Nat :=
  if ev.1 then min (tokens + ev.2) 100
  else if ev.2 ≤ tokens then tokens - ev.2 else tokens

def PLbWrrSmooth3Run (t : Nat) (evs : List (Bool × Nat)) : Nat :=
  evs.foldl PLbWrrSmooth3Step t

def Statement : Prop :=
  ∀ evs : List (Bool × Nat), ∀ t : Nat, t ≤ 100 → PLbWrrSmooth3Run t evs ≤ 100

end Autoprize
