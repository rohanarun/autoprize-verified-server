namespace Autoprize

structure HpackEntry where
  nameLen : Nat
  valLen  : Nat
  deriving DecidableEq

def entrySize (e : HpackEntry) : Nat := e.nameLen + e.valLen + 32

def tableSize (t : List HpackEntry) : Nat :=
  (t.map entrySize).sum

def evictToFit (limit : Nat) : List HpackEntry -> List HpackEntry
  | [] => []
  | x :: xs =>
      if tableSize (x :: xs) ≤ limit then x :: xs
      else evictToFit limit (x :: xs).dropLast
termination_by l => l.length

def hpackInsert (maxSize : Nat) (t : List HpackEntry) (e : HpackEntry) : List HpackEntry :=
  if entrySize e > maxSize then []
  else e :: evictToFit (maxSize - entrySize e) t

def Statement : Prop :=
  (∀ limit t, tableSize (evictToFit limit t) ≤ limit) ∧
  (∀ maxSize t e, tableSize (hpackInsert maxSize t e) ≤ maxSize) ∧
  (∀ maxSize t e, entrySize e > maxSize -> hpackInsert maxSize t e = [])

end Autoprize
