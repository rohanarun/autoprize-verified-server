namespace Autoprize

def PPaxosBallotMono7Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b c : Nat,
    PPaxosBallotMono7Join (PPaxosBallotMono7Join a b) c = PPaxosBallotMono7Join a (PPaxosBallotMono7Join b c) ∧
    PPaxosBallotMono7Join a a = a

end Autoprize
