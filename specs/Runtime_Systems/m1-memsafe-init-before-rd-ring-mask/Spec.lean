namespace Autoprize

def PM1MemsafeInitBeforeRd8Idx (ctr : Nat) : Nat := ctr % 256

def Statement : Prop :=
  ∀ ctr : Nat, PM1MemsafeInitBeforeRd8Idx ctr < 256

end Autoprize
