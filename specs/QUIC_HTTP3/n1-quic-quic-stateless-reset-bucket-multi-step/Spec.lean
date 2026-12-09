namespace Autoprize

def PQuicStatelessReset3Step (tokens : Nat) (ev : Bool × Nat) : Nat :=
  if ev.1 then min (tokens + ev.2) 64
  else if ev.2 ≤ tokens then tokens - ev.2 else tokens

def PQuicStatelessReset3Run (t : Nat) (evs : List (Bool × Nat)) : Nat :=
  evs.foldl PQuicStatelessReset3Step t

def Statement : Prop :=
  ∀ evs : List (Bool × Nat), ∀ t : Nat, t ≤ 64 → PQuicStatelessReset3Run t evs ≤ 64

end Autoprize
