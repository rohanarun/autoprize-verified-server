namespace Autoprize

def PM1MemsafeDoubleFreeFsm8Idx (ctr : Nat) : Nat := ctr % 1024

def Statement : Prop :=
  ∀ ctr : Nat, PM1MemsafeDoubleFreeFsm8Idx ctr < 1024

end Autoprize
