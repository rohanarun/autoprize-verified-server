namespace Autoprize

def PSagaCompOrder6Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b : Nat, PSagaCompOrder6Join a b = PSagaCompOrder6Join b a

end Autoprize
