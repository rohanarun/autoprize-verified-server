namespace Autoprize

def PRaftReadindexLin7Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b c : Nat,
    PRaftReadindexLin7Join (PRaftReadindexLin7Join a b) c = PRaftReadindexLin7Join a (PRaftReadindexLin7Join b c) ∧
    PRaftReadindexLin7Join a a = a

end Autoprize
