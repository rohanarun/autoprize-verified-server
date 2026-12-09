namespace Autoprize

def PRaftLeaseRead6Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b : Nat, PRaftLeaseRead6Join a b = PRaftLeaseRead6Join b a

end Autoprize
