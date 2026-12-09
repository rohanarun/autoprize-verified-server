namespace Autoprize

def PDtls13Replay1282Shift (highest seq : Nat) : Nat :=
  if seq > highest then seq - highest else 0

def Statement : Prop :=
  ∀ h s : Nat, h < s → h + PDtls13Replay1282Shift h s = s

end Autoprize
