namespace Autoprize

def PCrliteCascade7Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b c : Nat,
    PCrliteCascade7Join (PCrliteCascade7Join a b) c = PCrliteCascade7Join a (PCrliteCascade7Join b c) ∧
    PCrliteCascade7Join a a = a

end Autoprize
