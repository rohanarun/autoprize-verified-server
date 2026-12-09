namespace Autoprize

def PQuicMaxData3Step (tokens : Nat) (ev : Bool × Nat) : Nat :=
  if ev.1 then min (tokens + ev.2) 65536
  else if ev.2 ≤ tokens then tokens - ev.2 else tokens

def PQuicMaxData3Run (t : Nat) (evs : List (Bool × Nat)) : Nat :=
  evs.foldl PQuicMaxData3Step t

def Statement : Prop :=
  ∀ evs : List (Bool × Nat), ∀ t : Nat, t ≤ 65536 → PQuicMaxData3Run t evs ≤ 65536

end Autoprize
