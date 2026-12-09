namespace Autoprize

def PPaxosBallotMono6Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b : Nat, PPaxosBallotMono6Join a b = PPaxosBallotMono6Join b a

end Autoprize
