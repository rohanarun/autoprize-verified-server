namespace Autoprize

def PCaaIssuewildTag6Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b : Nat, PCaaIssuewildTag6Join a b = PCaaIssuewildTag6Join b a

end Autoprize
