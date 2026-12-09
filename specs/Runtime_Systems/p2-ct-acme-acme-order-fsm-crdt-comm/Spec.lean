namespace Autoprize

def PAcmeOrderFsm6Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b : Nat, PAcmeOrderFsm6Join a b = PAcmeOrderFsm6Join b a

end Autoprize
