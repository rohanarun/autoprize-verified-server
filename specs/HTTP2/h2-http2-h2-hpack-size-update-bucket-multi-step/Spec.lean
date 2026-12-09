namespace Autoprize

def PH2HpackSizeUpdate3Step (tokens : Nat) (ev : Bool × Nat) : Nat :=
  if ev.1 then min (tokens + ev.2) 4096
  else if ev.2 ≤ tokens then tokens - ev.2 else tokens

def PH2HpackSizeUpdate3Run (t : Nat) (evs : List (Bool × Nat)) : Nat :=
  evs.foldl PH2HpackSizeUpdate3Step t

def Statement : Prop :=
  ∀ evs : List (Bool × Nat), ∀ t : Nat, t ≤ 4096 → PH2HpackSizeUpdate3Run t evs ≤ 4096

end Autoprize
