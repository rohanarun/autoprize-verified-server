namespace Autoprize

def PRlConcurrencyAimd3Step (tokens : Nat) (ev : Bool × Nat) : Nat :=
  if ev.1 then min (tokens + ev.2) 512
  else if ev.2 ≤ tokens then tokens - ev.2 else tokens

def PRlConcurrencyAimd3Run (t : Nat) (evs : List (Bool × Nat)) : Nat :=
  evs.foldl PRlConcurrencyAimd3Step t

def Statement : Prop :=
  ∀ evs : List (Bool × Nat), ∀ t : Nat, t ≤ 512 → PRlConcurrencyAimd3Run t evs ≤ 512

end Autoprize
