namespace Autoprize

def PQuicDplpmtudProbe3Step (tokens : Nat) (ev : Bool × Nat) : Nat :=
  if ev.1 then min (tokens + ev.2) 1500
  else if ev.2 ≤ tokens then tokens - ev.2 else tokens

def PQuicDplpmtudProbe3Run (t : Nat) (evs : List (Bool × Nat)) : Nat :=
  evs.foldl PQuicDplpmtudProbe3Step t

def Statement : Prop :=
  ∀ evs : List (Bool × Nat), ∀ t : Nat, t ≤ 1500 → PQuicDplpmtudProbe3Run t evs ≤ 1500

end Autoprize
