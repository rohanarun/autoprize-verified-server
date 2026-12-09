namespace Autoprize

def PQuicCubicCwnd3Step (tokens : Nat) (ev : Bool × Nat) : Nat :=
  if ev.1 then min (tokens + ev.2) 131072
  else if ev.2 ≤ tokens then tokens - ev.2 else tokens

def PQuicCubicCwnd3Run (t : Nat) (evs : List (Bool × Nat)) : Nat :=
  evs.foldl PQuicCubicCwnd3Step t

def Statement : Prop :=
  ∀ evs : List (Bool × Nat), ∀ t : Nat, t ≤ 131072 → PQuicCubicCwnd3Run t evs ≤ 131072

end Autoprize
