namespace Autoprize

def PIp6ExtHdrChain2Shift (highest seq : Nat) : Nat :=
  if seq > highest then seq - highest else 0

def Statement : Prop :=
  ∀ h s : Nat, h < s → h + PIp6ExtHdrChain2Shift h s = s

end Autoprize
