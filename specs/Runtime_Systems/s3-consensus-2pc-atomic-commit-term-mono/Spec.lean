namespace Autoprize

def P2pcAtomicCommit1UpdateTerm (cur rpc : Nat) : Nat := max cur rpc

def Statement : Prop :=
  ∀ c r1 r2 : Nat,
    c ≤ P2pcAtomicCommit1UpdateTerm (P2pcAtomicCommit1UpdateTerm c r1) r2 ∧
    r1 ≤ P2pcAtomicCommit1UpdateTerm (P2pcAtomicCommit1UpdateTerm c r1) r2

end Autoprize
