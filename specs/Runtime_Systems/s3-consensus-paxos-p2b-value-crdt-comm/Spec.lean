namespace Autoprize

def PPaxosP2bValue6Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b : Nat, PPaxosP2bValue6Join a b = PPaxosP2bValue6Join b a

end Autoprize
