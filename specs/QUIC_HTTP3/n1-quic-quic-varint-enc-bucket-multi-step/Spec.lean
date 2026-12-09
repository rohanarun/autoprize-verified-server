namespace Autoprize

def PQuicVarintEnc3Step (tokens : Nat) (ev : Bool × Nat) : Nat :=
  if ev.1 then min (tokens + ev.2) 16384
  else if ev.2 ≤ tokens then tokens - ev.2 else tokens

def PQuicVarintEnc3Run (t : Nat) (evs : List (Bool × Nat)) : Nat :=
  evs.foldl PQuicVarintEnc3Step t

def Statement : Prop :=
  ∀ evs : List (Bool × Nat), ∀ t : Nat, t ≤ 16384 → PQuicVarintEnc3Run t evs ≤ 16384

end Autoprize
