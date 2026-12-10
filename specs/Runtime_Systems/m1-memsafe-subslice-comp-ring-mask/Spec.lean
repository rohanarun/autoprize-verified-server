namespace Autoprize

def PM1MemsafeSubsliceComp8Idx (ctr : Nat) : Nat := ctr % 4096

def Statement : Prop :=
  ∀ ctr : Nat, PM1MemsafeSubsliceComp8Idx ctr < 4096

end Autoprize
