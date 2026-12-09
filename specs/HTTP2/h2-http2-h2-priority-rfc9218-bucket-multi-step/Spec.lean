namespace Autoprize

def PH2PriorityRfc92183Step (tokens : Nat) (ev : Bool × Nat) : Nat :=
  if ev.1 then min (tokens + ev.2) 8
  else if ev.2 ≤ tokens then tokens - ev.2 else tokens

def PH2PriorityRfc92183Run (t : Nat) (evs : List (Bool × Nat)) : Nat :=
  evs.foldl PH2PriorityRfc92183Step t

def Statement : Prop :=
  ∀ evs : List (Bool × Nat), ∀ t : Nat, t ≤ 8 → PH2PriorityRfc92183Run t evs ≤ 8

end Autoprize
