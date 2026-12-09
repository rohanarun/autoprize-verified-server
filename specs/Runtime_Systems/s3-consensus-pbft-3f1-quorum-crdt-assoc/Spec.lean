namespace Autoprize

def PPbft3f1Quorum7Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b c : Nat,
    PPbft3f1Quorum7Join (PPbft3f1Quorum7Join a b) c = PPbft3f1Quorum7Join a (PPbft3f1Quorum7Join b c) ∧
    PPbft3f1Quorum7Join a a = a

end Autoprize
