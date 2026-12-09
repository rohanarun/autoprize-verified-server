namespace Autoprize

def PH2PaddingLen3Step (tokens : Nat) (ev : Bool × Nat) : Nat :=
  if ev.1 then min (tokens + ev.2) 255
  else if ev.2 ≤ tokens then tokens - ev.2 else tokens

def PH2PaddingLen3Run (t : Nat) (evs : List (Bool × Nat)) : Nat :=
  evs.foldl PH2PaddingLen3Step t

def Statement : Prop :=
  ∀ evs : List (Bool × Nat), ∀ t : Nat, t ≤ 255 → PH2PaddingLen3Run t evs ≤ 255

end Autoprize
