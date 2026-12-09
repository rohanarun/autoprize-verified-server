namespace Autoprize

def PHotstuffQcChain6Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b : Nat, PHotstuffQcChain6Join a b = PHotstuffQcChain6Join b a

end Autoprize
