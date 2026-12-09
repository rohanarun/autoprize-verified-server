namespace Autoprize

def PQuicRttEwma3Step (tokens : Nat) (ev : Bool × Nat) : Nat :=
  if ev.1 then min (tokens + ev.2) 1000
  else if ev.2 ≤ tokens then tokens - ev.2 else tokens

def PQuicRttEwma3Run (t : Nat) (evs : List (Bool × Nat)) : Nat :=
  evs.foldl PQuicRttEwma3Step t

def Statement : Prop :=
  ∀ evs : List (Bool × Nat), ∀ t : Nat, t ≤ 1000 → PQuicRttEwma3Run t evs ≤ 1000

end Autoprize
