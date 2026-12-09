namespace Autoprize

def PLbP2cQueue3Step (tokens : Nat) (ev : Bool × Nat) : Nat :=
  if ev.1 then min (tokens + ev.2) 128
  else if ev.2 ≤ tokens then tokens - ev.2 else tokens

def PLbP2cQueue3Run (t : Nat) (evs : List (Bool × Nat)) : Nat :=
  evs.foldl PLbP2cQueue3Step t

def Statement : Prop :=
  ∀ evs : List (Bool × Nat), ∀ t : Nat, t ≤ 128 → PLbP2cQueue3Run t evs ≤ 128

end Autoprize
