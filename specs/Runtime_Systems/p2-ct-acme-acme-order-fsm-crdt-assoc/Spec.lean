namespace Autoprize

def PAcmeOrderFsm7Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b c : Nat,
    PAcmeOrderFsm7Join (PAcmeOrderFsm7Join a b) c = PAcmeOrderFsm7Join a (PAcmeOrderFsm7Join b c) ∧
    PAcmeOrderFsm7Join a a = a

end Autoprize
