namespace Autoprize

abbrev Ring := List (Nat × Nat)   -- (tokenPos, backendId)

def sortedRing : Ring -> Prop
  | [] => True
  | [_] => True
  | (p1, _) :: (p2, id2) :: rest => p1 < p2 ∧ sortedRing ((p2, id2) :: rest)

def insertNode (p nid : Nat) : Ring -> Ring
  | [] => [(p, nid)]
  | (hp, hid) :: rest =>
      if p < hp then (p, nid) :: (hp, hid) :: rest
      else if hp < p then (hp, hid) :: insertNode p nid rest
      else (hp, hid) :: rest

def findGE (k : Nat) : Ring -> Option Nat
  | [] => none
  | (p, nid) :: rest => if k ≤ p then some nid else findGE k rest

def route (ring : Ring) (k : Nat) : Option Nat :=
  match ring with
  | [] => none
  | (_, firstId) :: _ =>
      match findGE k ring with
      | some nid => some nid
      | none => some firstId

/-- Consistent Hashing Minimal Disruption Theorem:
    (1) Inserting a node preserves strict token sorting;
    (2) Routing on any non-empty ring always returns a live backend in the ring;
    (3) Adding a fresh node (p, newId) only remaps keys that route to newId. -/
def Statement : Prop :=
  (∀ ring p nid, sortedRing ring -> sortedRing (insertNode p nid ring)) ∧
  (∀ ring k, ring ≠ [] -> ∃ p nid, (p, nid) ∈ ring ∧ route ring k = some nid) ∧
  (∀ ring p newId k,
    sortedRing ring ->
    ring ≠ [] ->
    (∀ q id, (q, id) ∈ ring -> q ≠ p ∧ id ≠ newId) ->
    route (insertNode p newId ring) k = some newId ∨
    route (insertNode p newId ring) k = route ring k)

end Autoprize
