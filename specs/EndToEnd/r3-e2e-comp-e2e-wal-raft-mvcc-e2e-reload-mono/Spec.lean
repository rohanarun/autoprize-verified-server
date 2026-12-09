namespace Autoprize

def PE2eWalRaftMvcc5ServedGen (activeGen reqGen : Nat) : Nat := max activeGen reqGen

def Statement : Prop :=
  ∀ g r : Nat, g ≤ PE2eWalRaftMvcc5ServedGen g r ∧ r ≤ PE2eWalRaftMvcc5ServedGen g r

end Autoprize
