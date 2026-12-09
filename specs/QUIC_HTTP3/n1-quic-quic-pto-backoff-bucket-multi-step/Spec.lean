namespace Autoprize

def PQuicPtoBackoff3Step (tokens : Nat) (ev : Bool × Nat) : Nat :=
  if ev.1 then min (tokens + ev.2) 60000
  else if ev.2 ≤ tokens then tokens - ev.2 else tokens

def PQuicPtoBackoff3Run (t : Nat) (evs : List (Bool × Nat)) : Nat :=
  evs.foldl PQuicPtoBackoff3Step t

def Statement : Prop :=
  ∀ evs : List (Bool × Nat), ∀ t : Nat, t ≤ 60000 → PQuicPtoBackoff3Run t evs ≤ 60000

end Autoprize
