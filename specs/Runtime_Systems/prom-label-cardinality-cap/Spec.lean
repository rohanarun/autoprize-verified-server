namespace Autoprize

def registerSeries (maxSeries : Nat) (series : List Nat) (id : Nat) : List Nat :=
  if series.contains id then series
  else if series.length < maxSeries then id :: series
  else series

def runRegister (maxSeries : Nat) (ids : List Nat) : List Nat :=
  ids.foldl (registerSeries maxSeries) []

def noDups : List Nat -> Prop
  | [] => True
  | x :: xs => (x ∉ xs) ∧ noDups xs

def Statement : Prop :=
  ∀ (maxSeries : Nat) (ids : List Nat),
    let sf := runRegister maxSeries ids
    sf.length ≤ maxSeries ∧ noDups sf

end Autoprize
