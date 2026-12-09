namespace Autoprize

def PAcmeNonceReplay6Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b : Nat, PAcmeNonceReplay6Join a b = PAcmeNonceReplay6Join b a

end Autoprize
