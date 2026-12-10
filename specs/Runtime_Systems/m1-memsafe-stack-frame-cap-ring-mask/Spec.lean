namespace Autoprize

def PM1MemsafeStackFrameCap8Idx (ctr : Nat) : Nat := ctr % 65536

def Statement : Prop :=
  ∀ ctr : Nat, PM1MemsafeStackFrameCap8Idx ctr < 65536

end Autoprize
