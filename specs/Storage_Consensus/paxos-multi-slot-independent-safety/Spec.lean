namespace Autoprize

def LogMap := Nat → Option Nat

def setSlot (m : LogMap) (s v : Nat) : LogMap :=
  fun k => if k == s then some v else m k

def applyUpdates (m : LogMap) : List (Nat × Nat) → LogMap
  | [] => m
  | (s, v) :: rest => applyUpdates (setSlot m s v) rest

def Statement : Prop :=
  ∀ (m : LogMap) (updates : List (Nat × Nat)) (t : Nat),
    (∀ sv, sv ∈ updates → sv.1 ≠ t) →
    applyUpdates m updates t = m t

end Autoprize