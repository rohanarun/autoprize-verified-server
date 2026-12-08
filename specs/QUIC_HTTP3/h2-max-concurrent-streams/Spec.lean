namespace Autoprize

inductive StreamEvent where
  | openEv
  | closeEv
  deriving DecidableEq, Repr

def stepConc (cap active : Nat) (ev : StreamEvent) : Nat :=
  match ev with
  | StreamEvent.openEv => if active < cap then active + 1 else active
  | StreamEvent.closeEv => active - 1

def runConc (cap : Nat) (evs : List StreamEvent) : Nat :=
  evs.foldl (stepConc cap) 0

def Statement : Prop :=
  ∀ (cap : Nat) (evs : List StreamEvent), runConc cap evs <= cap

end Autoprize
