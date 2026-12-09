namespace Autoprize

def PCaaIssuewildTag7Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b c : Nat,
    PCaaIssuewildTag7Join (PCaaIssuewildTag7Join a b) c = PCaaIssuewildTag7Join a (PCaaIssuewildTag7Join b c) ∧
    PCaaIssuewildTag7Join a a = a

end Autoprize
