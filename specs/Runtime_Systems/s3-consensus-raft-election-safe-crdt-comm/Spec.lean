namespace Autoprize

def PRaftElectionSafe6Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b : Nat, PRaftElectionSafe6Join a b = PRaftElectionSafe6Join b a

end Autoprize
