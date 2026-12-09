namespace Autoprize

def PCtSthMonotonic6Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b : Nat, PCtSthMonotonic6Join a b = PCtSthMonotonic6Join b a

end Autoprize
