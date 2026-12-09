namespace Autoprize

def P2pcAtomicCommit7Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b c : Nat,
    P2pcAtomicCommit7Join (P2pcAtomicCommit7Join a b) c = P2pcAtomicCommit7Join a (P2pcAtomicCommit7Join b c) ∧
    P2pcAtomicCommit7Join a a = a

end Autoprize
