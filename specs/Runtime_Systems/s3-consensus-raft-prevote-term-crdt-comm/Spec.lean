namespace Autoprize

def PRaftPrevoteTerm6Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b : Nat, PRaftPrevoteTerm6Join a b = PRaftPrevoteTerm6Join b a

end Autoprize
