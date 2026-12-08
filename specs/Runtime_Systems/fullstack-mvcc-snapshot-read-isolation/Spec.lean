namespace Autoprize

structure RowVersion where
  committed : Bool
  commitTs  : Nat
  val       : Nat
  deriving DecidableEq

def visibleAt (snapTs : Nat) (v : RowVersion) : Bool :=
  v.committed && decide (v.commitTs ≤ snapTs)

def readSnapshot (snapTs : Nat) : List RowVersion -> Option RowVersion
  | [] => none
  | v :: rest => if visibleAt snapTs v then some v else readSnapshot snapTs rest

def Statement : Prop :=
  ∀ (snapTs : Nat) (vs : List RowVersion),
    (∀ v, readSnapshot snapTs vs = some v ->
      v ∈ vs ∧ v.committed = true ∧ v.commitTs ≤ snapTs) ∧
    (readSnapshot snapTs vs = none ->
      ∀ v, v ∈ vs -> v.committed = false ∨ snapTs < v.commitTs)

end Autoprize
