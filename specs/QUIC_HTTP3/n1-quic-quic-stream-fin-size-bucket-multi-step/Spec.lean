namespace Autoprize

def PQuicStreamFinSize3Step (tokens : Nat) (ev : Bool × Nat) : Nat :=
  if ev.1 then min (tokens + ev.2) 65536
  else if ev.2 ≤ tokens then tokens - ev.2 else tokens

def PQuicStreamFinSize3Run (t : Nat) (evs : List (Bool × Nat)) : Nat :=
  evs.foldl PQuicStreamFinSize3Step t

def Statement : Prop :=
  ∀ evs : List (Bool × Nat), ∀ t : Nat, t ≤ 65536 → PQuicStreamFinSize3Run t evs ≤ 65536

end Autoprize
