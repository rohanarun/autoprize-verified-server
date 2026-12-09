namespace Autoprize

def PRaftJointQuorum6Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b : Nat, PRaftJointQuorum6Join a b = PRaftJointQuorum6Join b a

end Autoprize
