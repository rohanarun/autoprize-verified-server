namespace Autoprize

def PHlcCausality6Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b : Nat, PHlcCausality6Join a b = PHlcCausality6Join b a

end Autoprize
