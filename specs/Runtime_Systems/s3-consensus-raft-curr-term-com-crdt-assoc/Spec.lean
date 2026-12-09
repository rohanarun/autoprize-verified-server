namespace Autoprize

def PRaftCurrTermCom7Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b c : Nat,
    PRaftCurrTermCom7Join (PRaftCurrTermCom7Join a b) c = PRaftCurrTermCom7Join a (PRaftCurrTermCom7Join b c) ∧
    PRaftCurrTermCom7Join a a = a

end Autoprize
