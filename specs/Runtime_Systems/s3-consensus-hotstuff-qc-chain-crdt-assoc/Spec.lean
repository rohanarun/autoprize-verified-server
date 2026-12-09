namespace Autoprize

def PHotstuffQcChain7Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b c : Nat,
    PHotstuffQcChain7Join (PHotstuffQcChain7Join a b) c = PHotstuffQcChain7Join a (PHotstuffQcChain7Join b c) ∧
    PHotstuffQcChain7Join a a = a

end Autoprize
