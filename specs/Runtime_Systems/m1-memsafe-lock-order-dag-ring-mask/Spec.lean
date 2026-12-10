namespace Autoprize

def PM1MemsafeLockOrderDag8Idx (ctr : Nat) : Nat := ctr % 64

def Statement : Prop :=
  ∀ ctr : Nat, PM1MemsafeLockOrderDag8Idx ctr < 64

end Autoprize
