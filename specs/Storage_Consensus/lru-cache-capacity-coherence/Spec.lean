namespace Autoprize

abbrev Cache := List (Nat × Nat)   -- head is most-recently-used

def removeKey (k : Nat) : Cache -> Cache
  | [] => []
  | (k', v') :: rest => if k' = k then removeKey k rest else (k', v') :: removeKey k rest

def lookup (k : Nat) : Cache -> Option Nat
  | [] => none
  | (k', v') :: rest => if k' = k then some v' else lookup k rest

def put (cap k v : Nat) (c : Cache) : Cache :=
  ((k, v) :: removeKey k c).take cap

def touch (k : Nat) (c : Cache) : Cache :=
  match lookup k c with
  | none => c
  | some v => (k, v) :: removeKey k c

def uniqueKeys : Cache -> Prop
  | [] => True
  | (k, _) :: rest => (∀ v, (k, v) ∉ rest) ∧ uniqueKeys rest

inductive Op where
  | put (k v : Nat)
  | get (k : Nat)

def applyOp (cap : Nat) (c : Cache) : Op -> Cache
  | .put k v => put cap k v c
  | .get k   => touch k c

def applyOps (cap : Nat) (ops : List Op) : Cache :=
  ops.foldl (applyOp cap) []

/-- Bounded LRU Cache Invariants for all cap >= 1 and arbitrary operation sequences. -/
def Statement : Prop :=
  ∀ (cap : Nat), cap ≥ 1 ->
    (∀ ops,
      let c := applyOps cap ops
      c.length ≤ cap ∧ uniqueKeys c) ∧
    (∀ c k v, lookup k (put cap k v c) = some v)

end Autoprize
