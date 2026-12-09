namespace Autoprize

def PRaftCommitMono7Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b c : Nat,
    PRaftCommitMono7Join (PRaftCommitMono7Join a b) c = PRaftCommitMono7Join a (PRaftCommitMono7Join b c) ∧
    PRaftCommitMono7Join a a = a

end Autoprize
