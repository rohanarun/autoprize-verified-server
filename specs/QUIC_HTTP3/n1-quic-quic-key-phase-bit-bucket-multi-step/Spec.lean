namespace Autoprize

def PQuicKeyPhaseBit3Step (tokens : Nat) (ev : Bool × Nat) : Nat :=
  if ev.1 then min (tokens + ev.2) 32
  else if ev.2 ≤ tokens then tokens - ev.2 else tokens

def PQuicKeyPhaseBit3Run (t : Nat) (evs : List (Bool × Nat)) : Nat :=
  evs.foldl PQuicKeyPhaseBit3Step t

def Statement : Prop :=
  ∀ evs : List (Bool × Nat), ∀ t : Nat, t ≤ 32 → PQuicKeyPhaseBit3Run t evs ≤ 32

end Autoprize
