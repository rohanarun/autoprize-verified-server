namespace Autoprize

def PH2InitWindowDelta3Step (tokens : Nat) (ev : Bool × Nat) : Nat :=
  if ev.1 then min (tokens + ev.2) 65535
  else if ev.2 ≤ tokens then tokens - ev.2 else tokens

def PH2InitWindowDelta3Run (t : Nat) (evs : List (Bool × Nat)) : Nat :=
  evs.foldl PH2InitWindowDelta3Step t

def Statement : Prop :=
  ∀ evs : List (Bool × Nat), ∀ t : Nat, t ≤ 65535 → PH2InitWindowDelta3Run t evs ≤ 65535

end Autoprize
