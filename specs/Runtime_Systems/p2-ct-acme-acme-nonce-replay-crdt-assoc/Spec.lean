namespace Autoprize

def PAcmeNonceReplay7Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b c : Nat,
    PAcmeNonceReplay7Join (PAcmeNonceReplay7Join a b) c = PAcmeNonceReplay7Join a (PAcmeNonceReplay7Join b c) ∧
    PAcmeNonceReplay7Join a a = a

end Autoprize
