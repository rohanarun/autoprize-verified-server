namespace Autoprize

def PCtSthMonotonic7Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b c : Nat,
    PCtSthMonotonic7Join (PCtSthMonotonic7Join a b) c = PCtSthMonotonic7Join a (PCtSthMonotonic7Join b c) ∧
    PCtSthMonotonic7Join a a = a

end Autoprize
