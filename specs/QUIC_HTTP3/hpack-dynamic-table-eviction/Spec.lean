namespace Autoprize

def entrySize (nameLen valLen : Nat) : Nat :=
  nameLen + valLen + 32

def tableSize : List Nat → Nat
  | [] => 0
  | s :: rest => s + tableSize rest

def evictToFit (limit : Nat) : List Nat → List Nat
  | [] => []
  | xs =>
    -- xs is stored newest-first; evict from oldest (dropLast) via reverse
    let rec dropOldest : List Nat → List Nat
      | [] => []
      | y :: ys => if tableSize (y :: ys) <= limit then y :: ys else dropOldest ys
    (dropOldest xs.reverse).reverse

def insertDyn (maxSize : Nat) (tbl : List Nat) (sz : Nat) : List Nat :=
  if maxSize < sz then []
  else sz :: evictToFit (maxSize - sz) tbl

def Statement : Prop :=
  ∀ (maxSize : Nat) (tbl : List Nat) (sz : Nat),
    tableSize (insertDyn maxSize tbl sz) <= maxSize

end Autoprize
