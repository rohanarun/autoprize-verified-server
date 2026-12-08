namespace Autoprize

def NoDangerousStructure (rw : Nat → Nat → Prop) : Prop :=
  ∀ u v w, rw u v → rw v w → False

inductive RwPath (rw : Nat → Nat → Prop) : Nat → Nat → Prop
  | one {u v : Nat} : rw u v → RwPath rw u v
  | step {u v w : Nat} : rw u v → RwPath rw v w → RwPath rw u w

def Statement : Prop :=
  ∀ (rw : Nat → Nat → Prop) (u : Nat),
    NoDangerousStructure rw →
    ¬ RwPath rw u u

end Autoprize