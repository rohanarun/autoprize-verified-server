namespace Autoprize

def PD1CodecProtoVarint10b3Valid2Byte (cp : Nat) : Bool := decide (128 ≤ cp ∧ cp ≤ 2047)

def Statement : Prop :=
  ∀ cp : Nat, cp < 128 → PD1CodecProtoVarint10b3Valid2Byte cp = false

end Autoprize
