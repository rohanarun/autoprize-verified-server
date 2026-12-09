namespace Autoprize

def PRaftLogMatching7Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b c : Nat,
    PRaftLogMatching7Join (PRaftLogMatching7Join a b) c = PRaftLogMatching7Join a (PRaftLogMatching7Join b c) ∧
    PRaftLogMatching7Join a a = a

end Autoprize
