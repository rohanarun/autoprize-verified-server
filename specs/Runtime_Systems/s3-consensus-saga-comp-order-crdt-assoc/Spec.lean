namespace Autoprize

def PSagaCompOrder7Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b c : Nat,
    PSagaCompOrder7Join (PSagaCompOrder7Join a b) c = PSagaCompOrder7Join a (PSagaCompOrder7Join b c) ∧
    PSagaCompOrder7Join a a = a

end Autoprize
