namespace Autoprize

def PH2PseudoHeaderOrd3Step (tokens : Nat) (ev : Bool × Nat) : Nat :=
  if ev.1 then min (tokens + ev.2) 16
  else if ev.2 ≤ tokens then tokens - ev.2 else tokens

def PH2PseudoHeaderOrd3Run (t : Nat) (evs : List (Bool × Nat)) : Nat :=
  evs.foldl PH2PseudoHeaderOrd3Step t

def Statement : Prop :=
  ∀ evs : List (Bool × Nat), ∀ t : Nat, t ≤ 16 → PH2PseudoHeaderOrd3Run t evs ≤ 16

end Autoprize
