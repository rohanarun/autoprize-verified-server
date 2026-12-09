namespace Autoprize

def PCtSctQuorum27Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b c : Nat,
    PCtSctQuorum27Join (PCtSctQuorum27Join a b) c = PCtSctQuorum27Join a (PCtSctQuorum27Join b c) ∧
    PCtSctQuorum27Join a a = a

end Autoprize
