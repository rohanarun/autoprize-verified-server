namespace Autoprize

def PH2ContinuationAtom3Step (tokens : Nat) (ev : Bool × Nat) : Nat :=
  if ev.1 then min (tokens + ev.2) 16384
  else if ev.2 ≤ tokens then tokens - ev.2 else tokens

def PH2ContinuationAtom3Run (t : Nat) (evs : List (Bool × Nat)) : Nat :=
  evs.foldl PH2ContinuationAtom3Step t

def Statement : Prop :=
  ∀ evs : List (Bool × Nat), ∀ t : Nat, t ≤ 16384 → PH2ContinuationAtom3Run t evs ≤ 16384

end Autoprize
