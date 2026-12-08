namespace Autoprize

def WoundWaitEdge (ts : Nat → Nat) (u v : Nat) : Prop :=
  ts v < ts u

inductive WWPath (ts : Nat → Nat) : Nat → Nat → Prop
  | single {u v : Nat} : WoundWaitEdge ts u v → WWPath ts u v
  | cons {u v w : Nat} : WoundWaitEdge ts u v → WWPath ts v w → WWPath ts u w

def Statement : Prop :=
  ∀ (ts : Nat → Nat) (u : Nat),
    ¬ WWPath ts u u

end Autoprize