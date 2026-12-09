namespace Autoprize

def PCrliteCascade6Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b : Nat, PCrliteCascade6Join a b = PCrliteCascade6Join b a

end Autoprize
