namespace Autoprize

def PCtSctQuorum36Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b : Nat, PCtSctQuorum36Join a b = PCtSctQuorum36Join b a

end Autoprize
