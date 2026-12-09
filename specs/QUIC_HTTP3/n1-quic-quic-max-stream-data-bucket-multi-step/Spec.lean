namespace Autoprize

def PQuicMaxStreamData3Step (tokens : Nat) (ev : Bool × Nat) : Nat :=
  if ev.1 then min (tokens + ev.2) 32768
  else if ev.2 ≤ tokens then tokens - ev.2 else tokens

def PQuicMaxStreamData3Run (t : Nat) (evs : List (Bool × Nat)) : Nat :=
  evs.foldl PQuicMaxStreamData3Step t

def Statement : Prop :=
  ∀ evs : List (Bool × Nat), ∀ t : Nat, t ≤ 32768 → PQuicMaxStreamData3Run t evs ≤ 32768

end Autoprize
