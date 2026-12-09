namespace Autoprize

def PCaaCriticalFlag7Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b c : Nat,
    PCaaCriticalFlag7Join (PCaaCriticalFlag7Join a b) c = PCaaCriticalFlag7Join a (PCaaCriticalFlag7Join b c) ∧
    PCaaCriticalFlag7Join a a = a

end Autoprize
