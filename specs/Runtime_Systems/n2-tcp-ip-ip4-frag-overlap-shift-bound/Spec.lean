namespace Autoprize

def PIp4FragOverlap2Shift (highest seq : Nat) : Nat :=
  if seq > highest then seq - highest else 0

def Statement : Prop :=
  ∀ h s : Nat, h < s → h + PIp4FragOverlap2Shift h s = s

end Autoprize
