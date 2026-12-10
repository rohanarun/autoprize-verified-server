namespace Autoprize

def PM1MemsafeHbAcqRel8Idx (ctr : Nat) : Nat := ctr % 1024

def Statement : Prop :=
  ∀ ctr : Nat, PM1MemsafeHbAcqRel8Idx ctr < 1024

end Autoprize
