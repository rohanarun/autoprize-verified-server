namespace Autoprize

def PPbft3f1Quorum1UpdateTerm (cur rpc : Nat) : Nat := max cur rpc

def Statement : Prop :=
  ∀ c r1 r2 : Nat,
    c ≤ PPbft3f1Quorum1UpdateTerm (PPbft3f1Quorum1UpdateTerm c r1) r2 ∧
    r1 ≤ PPbft3f1Quorum1UpdateTerm (PPbft3f1Quorum1UpdateTerm c r1) r2

end Autoprize
