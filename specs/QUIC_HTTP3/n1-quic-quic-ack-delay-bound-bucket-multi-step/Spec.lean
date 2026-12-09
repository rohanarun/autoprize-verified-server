namespace Autoprize

def PQuicAckDelayBound3Step (tokens : Nat) (ev : Bool × Nat) : Nat :=
  if ev.1 then min (tokens + ev.2) 1000
  else if ev.2 ≤ tokens then tokens - ev.2 else tokens

def PQuicAckDelayBound3Run (t : Nat) (evs : List (Bool × Nat)) : Nat :=
  evs.foldl PQuicAckDelayBound3Step t

def Statement : Prop :=
  ∀ evs : List (Bool × Nat), ∀ t : Nat, t ≤ 1000 → PQuicAckDelayBound3Run t evs ≤ 1000

end Autoprize
