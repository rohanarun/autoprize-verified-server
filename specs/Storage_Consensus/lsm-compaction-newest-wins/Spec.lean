namespace Autoprize

structure Entry where
  key : Nat
  val : Nat
  deriving DecidableEq

def StrictlySorted : List Entry → Prop
  | [] => True
  | [_] => True
  | a :: b :: rest => a.key < b.key ∧ StrictlySorted (b :: rest)

def lookupKey (k : Nat) : List Entry → Option Nat
  | [] => none
  | e :: rest => if e.key == k then some e.val else lookupKey k rest

def mergeNewer : List Entry → List Entry → List Entry
  | [], ys => ys
  | xs, [] => xs
  | x :: xs, y :: ys =>
      if x.key < y.key then
        x :: mergeNewer xs (y :: ys)
      else if y.key < x.key then
        y :: mergeNewer (x :: xs) ys
      else
        x :: mergeNewer xs ys

def Statement : Prop :=
  ∀ (newer older : List Entry) (k v : Nat),
    StrictlySorted newer →
    StrictlySorted older →
    lookupKey k newer = some v →
    lookupKey k (mergeNewer newer older) = some v

end Autoprize