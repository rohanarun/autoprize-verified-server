namespace Autoprize

def PPaxosP2bValue7Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b c : Nat,
    PPaxosP2bValue7Join (PPaxosP2bValue7Join a b) c = PPaxosP2bValue7Join a (PPaxosP2bValue7Join b c) ∧
    PPaxosP2bValue7Join a a = a

end Autoprize
