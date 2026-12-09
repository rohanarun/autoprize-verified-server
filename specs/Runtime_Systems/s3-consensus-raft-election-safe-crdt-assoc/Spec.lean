namespace Autoprize

def PRaftElectionSafe7Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b c : Nat,
    PRaftElectionSafe7Join (PRaftElectionSafe7Join a b) c = PRaftElectionSafe7Join a (PRaftElectionSafe7Join b c) ∧
    PRaftElectionSafe7Join a a = a

end Autoprize
