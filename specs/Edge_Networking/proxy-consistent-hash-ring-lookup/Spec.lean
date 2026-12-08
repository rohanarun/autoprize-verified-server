namespace Autoprize

structure RingPoint where
  pos : Nat
  backendId : Nat
  deriving DecidableEq, Repr

def ringSorted : List RingPoint → Prop
  | [] => True
  | [_] => True
  | a :: b :: rs => a.pos < b.pos ∧ ringSorted (b :: rs)

def findClockwise (key : Nat) : List RingPoint → Option RingPoint
  | [] => none
  | p :: ps => if key ≤ p.pos then some p else findClockwise key ps

def ringLookup (key : Nat) (ring : List RingPoint) : Option RingPoint :=
  match findClockwise key ring with
  | some p => some p
  | none => ring.head?

def Statement : Prop :=
  ∀ (ring : List RingPoint) (key : Nat),
    ringSorted ring →
    (∀ p : RingPoint, ringLookup key ring = some p → p ∈ ring) ∧
    (ring ≠ [] → ∃ p : RingPoint, ringLookup key ring = some p) ∧
    ((∃ q : RingPoint, q ∈ ring ∧ key ≤ q.pos) →
      ∃ p : RingPoint, ringLookup key ring = some p ∧ key ≤ p.pos)

end Autoprize