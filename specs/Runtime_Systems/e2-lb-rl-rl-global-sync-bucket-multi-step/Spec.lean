namespace Autoprize

def PRlGlobalSync3Step (tokens : Nat) (ev : Bool × Nat) : Nat :=
  if ev.1 then min (tokens + ev.2) 10000
  else if ev.2 ≤ tokens then tokens - ev.2 else tokens

def PRlGlobalSync3Run (t : Nat) (evs : List (Bool × Nat)) : Nat :=
  evs.foldl PRlGlobalSync3Step t

def Statement : Prop :=
  ∀ evs : List (Bool × Nat), ∀ t : Nat, t ≤ 10000 → PRlGlobalSync3Run t evs ≤ 10000

end Autoprize
