namespace Autoprize

def PRlWfqFinish3Step (tokens : Nat) (ev : Bool × Nat) : Nat :=
  if ev.1 then min (tokens + ev.2) 4096
  else if ev.2 ≤ tokens then tokens - ev.2 else tokens

def PRlWfqFinish3Run (t : Nat) (evs : List (Bool × Nat)) : Nat :=
  evs.foldl PRlWfqFinish3Step t

def Statement : Prop :=
  ∀ evs : List (Bool × Nat), ∀ t : Nat, t ≤ 4096 → PRlWfqFinish3Run t evs ≤ 4096

end Autoprize
