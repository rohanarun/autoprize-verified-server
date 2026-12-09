namespace Autoprize

def PRaftCommitMono6Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b : Nat, PRaftCommitMono6Join a b = PRaftCommitMono6Join b a

end Autoprize
