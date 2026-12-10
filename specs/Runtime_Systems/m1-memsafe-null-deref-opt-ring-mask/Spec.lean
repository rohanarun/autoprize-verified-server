namespace Autoprize

def PM1MemsafeNullDerefOpt8Idx (ctr : Nat) : Nat := ctr % 256

def Statement : Prop :=
  ∀ ctr : Nat, PM1MemsafeNullDerefOpt8Idx ctr < 256

end Autoprize
