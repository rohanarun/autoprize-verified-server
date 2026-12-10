namespace Autoprize

def PM1MemsafeCheckedAddU648Idx (ctr : Nat) : Nat := ctr % 65535

def Statement : Prop :=
  ∀ ctr : Nat, PM1MemsafeCheckedAddU648Idx ctr < 65535

end Autoprize
