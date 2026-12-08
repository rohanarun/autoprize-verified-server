namespace Autoprize

structure Entry where
  key : Nat
  val : Nat
  deriving DecidableEq

def StrictlySorted : List Entry → Prop
  | [] => True
  | [_] => True
  | a :: b :: rest => a.key < b.key ∧ StrictlySorted (b :: rest)

def mergeRuns : List Entry → List Entry → List Entry
  | [], ys => ys
  | xs, [] => xs
  | x :: xs, y :: ys =>
      if x.key < y.key then
        x :: mergeRuns xs (y :: ys)
      else if y.key < x.key then
        y :: mergeRuns (x :: xs) ys
      else
        x :: mergeRuns xs ys

def Statement : Prop :=
  ∀ xs ys : List Entry,
    StrictlySorted xs →
    StrictlySorted ys →
    StrictlySorted (mergeRuns xs ys)

end Autoprize