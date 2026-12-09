namespace Autoprize

def PQuicAntiAmp3x3Step (tokens : Nat) (ev : Bool × Nat) : Nat :=
  if ev.1 then min (tokens + ev.2) 3600
  else if ev.2 ≤ tokens then tokens - ev.2 else tokens

def PQuicAntiAmp3x3Run (t : Nat) (evs : List (Bool × Nat)) : Nat :=
  evs.foldl PQuicAntiAmp3x3Step t

def Statement : Prop :=
  ∀ evs : List (Bool × Nat), ∀ t : Nat, t ≤ 3600 → PQuicAntiAmp3x3Run t evs ≤ 3600

end Autoprize
