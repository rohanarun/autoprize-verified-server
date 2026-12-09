namespace Autoprize

def PRaftLeaderComp7Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b c : Nat,
    PRaftLeaderComp7Join (PRaftLeaderComp7Join a b) c = PRaftLeaderComp7Join a (PRaftLeaderComp7Join b c) ∧
    PRaftLeaderComp7Join a a = a

end Autoprize
