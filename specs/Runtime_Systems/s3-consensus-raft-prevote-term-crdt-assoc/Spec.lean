namespace Autoprize

def PRaftPrevoteTerm7Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b c : Nat,
    PRaftPrevoteTerm7Join (PRaftPrevoteTerm7Join a b) c = PRaftPrevoteTerm7Join a (PRaftPrevoteTerm7Join b c) ∧
    PRaftPrevoteTerm7Join a a = a

end Autoprize
