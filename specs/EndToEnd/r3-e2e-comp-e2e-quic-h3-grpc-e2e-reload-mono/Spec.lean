namespace Autoprize

def PE2eQuicH3Grpc5ServedGen (activeGen reqGen : Nat) : Nat := max activeGen reqGen

def Statement : Prop :=
  ∀ g r : Nat, g ≤ PE2eQuicH3Grpc5ServedGen g r ∧ r ≤ PE2eQuicH3Grpc5ServedGen g r

end Autoprize
