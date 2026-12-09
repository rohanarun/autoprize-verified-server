namespace Autoprize

def PQuicCryptoOffset3Step (tokens : Nat) (ev : Bool × Nat) : Nat :=
  if ev.1 then min (tokens + ev.2) 16384
  else if ev.2 ≤ tokens then tokens - ev.2 else tokens

def PQuicCryptoOffset3Run (t : Nat) (evs : List (Bool × Nat)) : Nat :=
  evs.foldl PQuicCryptoOffset3Step t

def Statement : Prop :=
  ∀ evs : List (Bool × Nat), ∀ t : Nat, t ≤ 16384 → PQuicCryptoOffset3Run t evs ≤ 16384

end Autoprize
