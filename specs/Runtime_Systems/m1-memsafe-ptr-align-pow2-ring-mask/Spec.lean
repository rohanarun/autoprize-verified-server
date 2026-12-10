namespace Autoprize

def PM1MemsafePtrAlignPow28Idx (ctr : Nat) : Nat := ctr % 64

def Statement : Prop :=
  ∀ ctr : Nat, PM1MemsafePtrAlignPow28Idx ctr < 64

end Autoprize
