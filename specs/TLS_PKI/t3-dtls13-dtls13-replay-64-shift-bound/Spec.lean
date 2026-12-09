namespace Autoprize

def PDtls13Replay642Shift (highest seq : Nat) : Nat :=
  if seq > highest then seq - highest else 0

def Statement : Prop :=
  ∀ h s : Nat, h < s → h + PDtls13Replay642Shift h s = s

end Autoprize
