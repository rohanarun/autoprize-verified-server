namespace Autoprize

def PM1MemsafeCheckedMulSz8Idx (ctr : Nat) : Nat := ctr % 65535

def Statement : Prop :=
  ∀ ctr : Nat, PM1MemsafeCheckedMulSz8Idx ctr < 65535

end Autoprize
