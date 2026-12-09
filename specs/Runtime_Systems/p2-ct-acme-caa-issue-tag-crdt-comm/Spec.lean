namespace Autoprize

def PCaaIssueTag6Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b : Nat, PCaaIssueTag6Join a b = PCaaIssueTag6Join b a

end Autoprize
