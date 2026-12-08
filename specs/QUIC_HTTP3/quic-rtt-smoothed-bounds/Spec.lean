namespace Autoprize

def updateMinRtt (cur : Option Nat) (sample : Nat) : Option Nat :=
  match cur with
  | none => some sample
  | some m => some (min m sample)

def foldMinRtt (samples : List Nat) : Option Nat :=
  samples.foldl updateMinRtt none

def Statement : Prop :=
  (∀ samples, foldMinRtt samples = none ↔ samples = []) ∧
  (∀ samples m, foldMinRtt samples = some m ->
    m ∈ samples ∧ ∀ s ∈ samples, m ≤ s)

end Autoprize
