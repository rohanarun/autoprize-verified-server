namespace Autoprize

def PPbft3f1Quorum6Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b : Nat, PPbft3f1Quorum6Join a b = PPbft3f1Quorum6Join b a

end Autoprize
