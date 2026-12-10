namespace Autoprize

def PM1MemsafeLinearOwnMove8Idx (ctr : Nat) : Nat := ctr % 1

def Statement : Prop :=
  ∀ ctr : Nat, PM1MemsafeLinearOwnMove8Idx ctr < 1

end Autoprize
