namespace Autoprize

def PDtls13AntiAmp2Shift (highest seq : Nat) : Nat :=
  if seq > highest then seq - highest else 0

def Statement : Prop :=
  ∀ h s : Nat, h < s → h + PDtls13AntiAmp2Shift h s = s

end Autoprize
