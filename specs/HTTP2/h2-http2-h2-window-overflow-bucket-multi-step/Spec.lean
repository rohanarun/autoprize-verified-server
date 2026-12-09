namespace Autoprize

def PH2WindowOverflow3Step (tokens : Nat) (ev : Bool × Nat) : Nat :=
  if ev.1 then min (tokens + ev.2) 2147483647
  else if ev.2 ≤ tokens then tokens - ev.2 else tokens

def PH2WindowOverflow3Run (t : Nat) (evs : List (Bool × Nat)) : Nat :=
  evs.foldl PH2WindowOverflow3Step t

def Statement : Prop :=
  ∀ evs : List (Bool × Nat), ∀ t : Nat, t ≤ 2147483647 → PH2WindowOverflow3Run t evs ≤ 2147483647

end Autoprize
