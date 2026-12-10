namespace Autoprize

def PM1MemsafeUafGenToken8Idx (ctr : Nat) : Nat := ctr % 1024

def Statement : Prop :=
  ∀ ctr : Nat, PM1MemsafeUafGenToken8Idx ctr < 1024

end Autoprize
