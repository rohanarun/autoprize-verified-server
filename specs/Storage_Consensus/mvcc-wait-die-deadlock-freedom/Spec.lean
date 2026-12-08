namespace Autoprize

def WaitDieEdge (ts : Nat → Nat) (u v : Nat) : Prop :=
  ts u < ts v

inductive WaitPath (ts : Nat → Nat) : Nat → Nat → Prop
  | single {u v : Nat} : WaitDieEdge ts u v → WaitPath ts u v
  | cons {u v w : Nat} : WaitDieEdge ts u v → WaitPath ts v w → WaitPath ts u w

def Statement : Prop :=
  ∀ (ts : Nat → Nat) (u : Nat),
    ¬ WaitPath ts u u

end Autoprize