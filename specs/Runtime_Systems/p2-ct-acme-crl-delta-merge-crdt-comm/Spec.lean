namespace Autoprize

def PCrlDeltaMerge6Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b : Nat, PCrlDeltaMerge6Join a b = PCrlDeltaMerge6Join b a

end Autoprize
