namespace Autoprize

def PRaftCurrTermCom6Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b : Nat, PRaftCurrTermCom6Join a b = PRaftCurrTermCom6Join b a

end Autoprize
