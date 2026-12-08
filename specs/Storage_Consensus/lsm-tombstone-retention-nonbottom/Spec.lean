namespace Autoprize

inductive RecordVal where
  | put (v : Nat)
  | tombstone
  deriving DecidableEq

structure KVEntry where
  key : Nat
  rval : RecordVal
  deriving DecidableEq

def StrictlySorted : List KVEntry → Prop
  | [] => True
  | [_] => True
  | a :: b :: rest => a.key < b.key ∧ StrictlySorted (b :: rest)

def lookupLevel (k : Nat) : List KVEntry → Option RecordVal
  | [] => none
  | e :: rest => if e.key == k then some e.rval else lookupLevel k rest

def compactKeepTombstones : List KVEntry → List KVEntry → List KVEntry
  | [], ys => ys
  | xs, [] => xs
  | x :: xs, y :: ys =>
      if x.key < y.key then
        x :: compactKeepTombstones xs (y :: ys)
      else if y.key < x.key then
        y :: compactKeepTombstones (x :: xs) ys
      else
        x :: compactKeepTombstones xs ys

def readThree (k : Nat) (l0 l1 l2 : List KVEntry) : Option RecordVal :=
  match lookupLevel k l0 with
  | some r => some r
  | none =>
      match lookupLevel k l1 with
      | some r => some r
      | none => lookupLevel k l2

def readTwo (k : Nat) (l01 l2 : List KVEntry) : Option RecordVal :=
  match lookupLevel k l01 with
  | some r => some r
  | none => lookupLevel k l2

def Statement : Prop :=
  ∀ (l0 l1 l2 : List KVEntry) (k : Nat),
    StrictlySorted l0 →
    StrictlySorted l1 →
    readTwo k (compactKeepTombstones l0 l1) l2 = readThree k l0 l1 l2

end Autoprize