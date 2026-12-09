namespace Autoprize

def PH2GoawayLastid3Step (tokens : Nat) (ev : Bool × Nat) : Nat :=
  if ev.1 then min (tokens + ev.2) 1024
  else if ev.2 ≤ tokens then tokens - ev.2 else tokens

def PH2GoawayLastid3Run (t : Nat) (evs : List (Bool × Nat)) : Nat :=
  evs.foldl PH2GoawayLastid3Step t

def Statement : Prop :=
  ∀ evs : List (Bool × Nat), ∀ t : Nat, t ≤ 1024 → PH2GoawayLastid3Run t evs ≤ 1024

end Autoprize
