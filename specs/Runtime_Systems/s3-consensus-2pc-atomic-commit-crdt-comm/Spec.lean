namespace Autoprize

def P2pcAtomicCommit6Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b : Nat, P2pcAtomicCommit6Join a b = P2pcAtomicCommit6Join b a

end Autoprize
