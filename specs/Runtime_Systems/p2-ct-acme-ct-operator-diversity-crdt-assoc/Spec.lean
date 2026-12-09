namespace Autoprize

def PCtOperatorDiversity7Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b c : Nat,
    PCtOperatorDiversity7Join (PCtOperatorDiversity7Join a b) c = PCtOperatorDiversity7Join a (PCtOperatorDiversity7Join b c) ∧
    PCtOperatorDiversity7Join a a = a

end Autoprize
