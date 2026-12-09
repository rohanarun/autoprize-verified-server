namespace Autoprize

def PRaftJointQuorum7Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b c : Nat,
    PRaftJointQuorum7Join (PRaftJointQuorum7Join a b) c = PRaftJointQuorum7Join a (PRaftJointQuorum7Join b c) ∧
    PRaftJointQuorum7Join a a = a

end Autoprize
