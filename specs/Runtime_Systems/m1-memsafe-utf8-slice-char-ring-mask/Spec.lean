namespace Autoprize

def PM1MemsafeUtf8SliceChar8Idx (ctr : Nat) : Nat := ctr % 4096

def Statement : Prop :=
  ∀ ctr : Nat, PM1MemsafeUtf8SliceChar8Idx ctr < 4096

end Autoprize
