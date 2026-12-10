namespace Autoprize

def PD1CodecProtoVarint10b9FieldOk (off tblSz : Nat) : Bool := decide (off % 4 = 0 ∧ off + 4 ≤ tblSz)

def Statement : Prop :=
  ∀ off sz : Nat, PD1CodecProtoVarint10b9FieldOk off sz = true → off + 4 ≤ sz ∧ off % 4 = 0

end Autoprize
