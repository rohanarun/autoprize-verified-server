namespace Autoprize

def PCaaCriticalFlag6Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b : Nat, PCaaCriticalFlag6Join a b = PCaaCriticalFlag6Join b a

end Autoprize
