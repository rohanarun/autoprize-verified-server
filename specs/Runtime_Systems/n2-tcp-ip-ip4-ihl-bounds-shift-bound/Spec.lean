namespace Autoprize

def PIp4IhlBounds2Shift (highest seq : Nat) : Nat :=
  if seq > highest then seq - highest else 0

def Statement : Prop :=
  ∀ h s : Nat, h < s → h + PIp4IhlBounds2Shift h s = s

end Autoprize
