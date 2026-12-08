namespace Autoprize

structure Interval where
  lo : Nat
  hi : Nat
  deriving DecidableEq, Repr

def inInterval (x : Nat) (iv : Interval) : Prop :=
  iv.lo <= x ∧ x <= iv.hi

def inAny (x : Nat) : List Interval → Prop
  | [] => False
  | iv :: rest => inInterval x iv ∨ inAny x rest

def validSorted : List Interval → Prop
  | [] => True
  | [a] => a.lo <= a.hi
  | a :: b :: rest => a.lo <= a.hi ∧ a.lo <= b.lo ∧ validSorted (b :: rest)

def coalesceAux (cur : Interval) : List Interval → List Interval
  | [] => [cur]
  | nxt :: rest =>
    if nxt.lo <= cur.hi + 1 then
      coalesceAux { lo := cur.lo, hi := Nat.max cur.hi nxt.hi } rest
    else
      cur :: coalesceAux nxt rest

def coalesceSorted : List Interval → List Interval
  | [] => []
  | a :: rest => coalesceAux a rest

def Statement : Prop :=
  ∀ (rs : List Interval) (x : Nat),
    validSorted rs → (inAny x (coalesceSorted rs) ↔ inAny x rs)

end Autoprize
