namespace Autoprize

def PCtOperatorDiversity6Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b : Nat, PCtOperatorDiversity6Join a b = PCtOperatorDiversity6Join b a

end Autoprize
