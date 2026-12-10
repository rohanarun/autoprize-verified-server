namespace Autoprize

def PD1CodecJsonDupKey9FieldOk (off tblSz : Nat) : Bool := decide (off % 4 = 0 ∧ off + 4 ≤ tblSz)

def Statement : Prop :=
  ∀ off sz : Nat, PD1CodecJsonDupKey9FieldOk off sz = true → off + 4 ≤ sz ∧ off % 4 = 0

end Autoprize
