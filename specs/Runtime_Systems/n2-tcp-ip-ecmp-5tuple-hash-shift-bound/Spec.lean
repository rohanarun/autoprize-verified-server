namespace Autoprize

def PEcmp5tupleHash2Shift (highest seq : Nat) : Nat :=
  if seq > highest then seq - highest else 0

def Statement : Prop :=
  ∀ h s : Nat, h < s → h + PEcmp5tupleHash2Shift h s = s

end Autoprize
