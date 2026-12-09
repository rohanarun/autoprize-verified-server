namespace Autoprize

def PRaftLogMatching6Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b : Nat, PRaftLogMatching6Join a b = PRaftLogMatching6Join b a

end Autoprize
