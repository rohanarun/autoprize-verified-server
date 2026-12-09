namespace Autoprize

def PQuicLossThresh33Step (tokens : Nat) (ev : Bool × Nat) : Nat :=
  if ev.1 then min (tokens + ev.2) 64
  else if ev.2 ≤ tokens then tokens - ev.2 else tokens

def PQuicLossThresh33Run (t : Nat) (evs : List (Bool × Nat)) : Nat :=
  evs.foldl PQuicLossThresh33Step t

def Statement : Prop :=
  ∀ evs : List (Bool × Nat), ∀ t : Nat, t ≤ 64 → PQuicLossThresh33Run t evs ≤ 64

end Autoprize
