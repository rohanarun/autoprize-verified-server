namespace Autoprize

def PM1MemsafeSatSubU648Idx (ctr : Nat) : Nat := ctr % 65535

def Statement : Prop :=
  ∀ ctr : Nat, PM1MemsafeSatSubU648Idx ctr < 65535

end Autoprize
