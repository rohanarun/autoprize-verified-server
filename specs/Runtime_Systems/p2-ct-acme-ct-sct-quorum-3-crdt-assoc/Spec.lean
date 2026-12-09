namespace Autoprize

def PCtSctQuorum37Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b c : Nat,
    PCtSctQuorum37Join (PCtSctQuorum37Join a b) c = PCtSctQuorum37Join a (PCtSctQuorum37Join b c) ∧
    PCtSctQuorum37Join a a = a

end Autoprize
