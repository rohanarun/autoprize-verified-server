namespace Autoprize

def PPaxosBallotMono1UpdateTerm (cur rpc : Nat) : Nat := max cur rpc

def Statement : Prop :=
  ∀ c r1 r2 : Nat,
    c ≤ PPaxosBallotMono1UpdateTerm (PPaxosBallotMono1UpdateTerm c r1) r2 ∧
    r1 ≤ PPaxosBallotMono1UpdateTerm (PPaxosBallotMono1UpdateTerm c r1) r2

end Autoprize
