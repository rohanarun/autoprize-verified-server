namespace Autoprize

def findGoverningCAA : List (List Nat) → List Nat
  | [] => []
  | rr :: parents => if rr.isEmpty then findGoverningCAA parents else rr

def Statement : Prop :=
  (∀ (child : List Nat) (p1 p2 : List (List Nat)),
    child.isEmpty = false →
    findGoverningCAA (child :: p1) = child ∧
    findGoverningCAA (child :: p1) = findGoverningCAA (child :: p2)) ∧
  (∀ (ancestors : List (List Nat)),
    (∀ rr, rr ∈ ancestors → rr = []) → findGoverningCAA ancestors = [])

end Autoprize
