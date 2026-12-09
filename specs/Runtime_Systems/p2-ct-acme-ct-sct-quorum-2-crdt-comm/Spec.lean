namespace Autoprize

def PCtSctQuorum26Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b : Nat, PCtSctQuorum26Join a b = PCtSctQuorum26Join b a

end Autoprize
