namespace Autoprize

def PCaaIssueTag7Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b c : Nat,
    PCaaIssueTag7Join (PCaaIssueTag7Join a b) c = PCaaIssueTag7Join a (PCaaIssueTag7Join b c) ∧
    PCaaIssueTag7Join a a = a

end Autoprize
