namespace Autoprize

structure Version where
  xmin : Nat
  xmax : Option Nat
  committed : Bool

def visible (snap : Nat) (v : Version) : Prop :=
  v.committed = true ∧
  v.xmin ≤ snap ∧
  match v.xmax with
  | none => True
  | some d => snap < d

def Statement : Prop :=
  ∀ (v : Version) (snap : Nat),
    (snap < v.xmin → ¬ visible snap v) ∧
    (∀ d, v.xmax = some d → d ≤ snap → ¬ visible snap v) ∧
    (v.xmax = none → ∀ snap2, snap ≤ snap2 → visible snap v → visible snap2 v)

end Autoprize