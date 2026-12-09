namespace Autoprize

def PQuicCidRetire3Step (tokens : Nat) (ev : Bool × Nat) : Nat :=
  if ev.1 then min (tokens + ev.2) 8
  else if ev.2 ≤ tokens then tokens - ev.2 else tokens

def PQuicCidRetire3Run (t : Nat) (evs : List (Bool × Nat)) : Nat :=
  evs.foldl PQuicCidRetire3Step t

def Statement : Prop :=
  ∀ evs : List (Bool × Nat), ∀ t : Nat, t ≤ 8 → PQuicCidRetire3Run t evs ≤ 8

end Autoprize
